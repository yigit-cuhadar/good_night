import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_health/domain.dart';

import '../../analytics/domain/analytics.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/scoring_targets_reader.dart';
import '../../sun/domain/sun_usecases.dart';
import '../../tracked_night/domain/replaced_night.dart';
import 'day_activity.dart';
import 'health_averages.dart';
import 'health_import_state.dart';
import 'wearable_night.dart';

/// Where the health import stands, for Settings.
enum HealthLink {
  /// No health store on this device: Settings shows no Health row.
  unsupported,

  /// Android: Health Connect is missing or needs an update.
  notInstalled,

  /// Not connected, or (Android) read access refused.
  off,

  /// Connected, and no night has come yet.
  noData,

  /// Connected, and nights come in.
  reading,
}

class HealthStatus extends Equatable {
  const HealthStatus(this.link, {this.state = const HealthImportState()});

  final HealthLink link;
  final HealthImportState state;

  @override
  List<Object?> get props => [link, state];
}

/// What the import writes over the night [existing] its day holds: an edited
/// night is never touched (the owner's edit wins), nor a wearable night the
/// store gives unchanged; a manual night of the same sleep is replaced,
/// keeping its tags; a phone night of the same sleep is merged, unless the
/// store gives only a piece of it ([Night.pieceOf]), as is a wearable night
/// read again. Of two of other sleep the [longerNight] stays, whole. Over a
/// day without a night, its [deletion] keeps a night deleted after it ended
/// away: a wearable's or merged night, or a phone night of the same sleep.
/// Null when nothing is written.
Night? importOver(
  Night wearable,
  Night? existing,
  NightDeletion? deletion,
  DateTime now,
) {
  if (existing == null) {
    return switch (deletion) {
      (:final source, :final at, :final start, :final end)
          when !wearable.end.isAfter(at) &&
              (source == NightSource.health ||
                  source == NightSource.merged ||
                  source == NightSource.phone &&
                      sameSleep(
                        (start, end),
                        (wearable.start, wearable.end),
                      )) =>
        null,
      _ => wearable,
    };
  }
  if (existing.edited) return null;
  final fromStore =
      existing.source == NightSource.health ||
      existing.source == NightSource.merged;
  if (fromStore && existing.sameMeasurement(wearable)) return null;
  if (!existing.overlapsMostly(wearable)) {
    if (!identical(longerNight(existing, wearable), wearable)) return null;
    if (!fromStore || !_mayBeOf(existing, wearable)) return wearable;
  }
  if (existing.source == NightSource.phone && wearable.pieceOf(existing)) {
    return null;
  }
  return existing.source == NightSource.manual
      ? wearable.withTags(existing.tags, updatedAt: wearable.updatedAt)
      : wearable.keeping(existing, updatedAt: now.toUtc());
}

/// Whether what the phone heard and the user said of the store's night
/// [existing] may be of [wearable], the longer one it gives now: the first
/// was then a piece of the night, given while the rest was still on the
/// watch. Not when [wearable] ended before the phone's session began, nor
/// when it began after [existing] was last written, which the session's
/// end and the check-in come before.
bool _mayBeOf(Night existing, Night wearable) =>
    wearable.end.isAfter(existing.session ?? existing.start) &&
    wearable.start.isBefore(existing.updatedAt);

/// Imports the health store's nights of the last [days] wake days, each with
/// its vitals and its day's sun, by [importOver], but one a day beside its own
/// holds already; what the phone holds of a night one takes the day of goes
/// ([DropReplacedNight]). Nothing runs before the user connected the store;
/// without read access (Android) nothing is read. How many nights were saved;
/// each is logged by [RecordNightKept].
///
/// One import runs at a time: a call during a run gets one run after it,
/// shared by every call made meanwhile. [finished] tells each run's end.
class ImportHealthNights implements UseCase<int, NoParams> {
  ImportHealthNights(
    this._availability,
    this._nightsFromHealth,
    this._vitals,
    this._state,
    this._nights,
    this._targets,
    this._sun,
    this._dropReplaced,
    this._recordKept, {
    this._now = DateTime.now,
  });

  static const days = 30;

  final GetHealthAvailability _availability;
  final GetSleepNights _nightsFromHealth;
  final GetSleepVitals _vitals;
  final HealthImportStateRepository _state;
  final NightRepository _nights;
  final ScoringTargetsReader _targets;
  final SunOfDay _sun;
  final DropReplacedNight _dropReplaced;
  final RecordNightKept _recordKept;
  final DateTime Function() _now;
  final _finished = StreamController<void>.broadcast(sync: true);
  Future<Result<int>>? _running;
  Future<Result<int>>? _next;

  /// An event at the end of each run, whatever it gave.
  Stream<void> get finished => _finished.stream;

  @override
  Future<Result<int>> call([NoParams params = const NoParams()]) {
    final running = _running;
    if (running != null) {
      return _next ??= running.then((_) {
        _next = null;
        return call();
      });
    }
    return _running = _run().whenComplete(() {
      _running = null;
      _finished.add(null);
    });
  }

  Future<Result<int>> _run() async {
    final available = await _availability();
    if (available case Err(:final failure)) return Err(failure);
    if (available.valueOrNull != HealthAvailability.available) {
      return const Ok(0);
    }
    final state = await _state.get();
    if (state case Err(:final failure)) return Err(failure);
    if (!state.valueOrNull!.connected) return const Ok(0);
    final targets = await _targets.read();
    if (targets case Err(:final failure)) return Err(failure);
    final now = _now();
    final found = await _nightsFromHealth((
      first: now.subtract(const Duration(days: days - 1)),
      last: now,
    ));
    final List<SleepNight> sleepNights;
    switch (found) {
      case Ok(:final value):
        sleepNights = value;
      case Err(failure: PermissionFailure()):
        sleepNights = const [];
      case Err(:final failure):
        return Err(failure);
    }
    var saved = 0;
    for (final sleepNight in sleepNights) {
      final measured = wearableNight(sleepNight, targets.valueOrNull!, now);
      final night = measured.withSun(await sunOfNight(_sun, measured.day));
      // Skips reading the vitals of a night that will not be written; the
      // write decides again.
      final Night? existing;
      switch (await _nights.get(night.day)) {
        case Ok(:final value):
          existing = value;
        case Err(:final failure) when failure is! NotFoundFailure:
          return Err(failure);
        case Err():
          existing = null;
      }
      if (existing == null || !existing.overlapsMostly(night)) {
        final beside = await _heldBeside(night, now);
        if (beside case Err(:final failure)) return Err(failure);
        if (beside.valueOrNull!) continue;
      }
      final NightDeletion? deletion;
      if (existing != null) {
        deletion = null;
      } else {
        final read = await _nights.deletion(night.day);
        if (read case Err(:final failure)) return Err(failure);
        deletion = read.valueOrNull;
      }
      final changes = importOver(night, existing, deletion, now) != null;
      if (!changes) {
        // A night held already is read again only for vitals that could
        // not be read yet.
        if (existing == null ||
            existing.source == NightSource.phone ||
            existing.source == NightSource.manual ||
            !existing.sameMeasurement(night)) {
          continue;
        }
        final stored = await _nights.vitals(night.day);
        if (stored case Err(:final failure)) return Err(failure);
        if (stored.valueOrNull != null) continue;
      }
      // Without read access a night has no vitals. A failed read writes
      // the night without any, so the next run reads them again.
      final SleepVitals? vitals;
      switch (await _vitals((start: sleepNight.start, end: sleepNight.end))) {
        case Ok(:final value):
          vitals = value;
        case Err(failure: PermissionFailure()):
          vitals = const SleepVitals();
        case Err(:final failure):
          Log.d('health', 'Vitals not read: ${failure.message}');
          vitals = null;
      }
      if (!changes) {
        if (vitals == null) continue;
        final added = await _nights.upsert(
          night.day,
          (held, _) =>
              held != null && held.sameMeasurement(night) ? held : null,
          vitals: vitals,
        );
        if (added case Err(:final failure)) return Err(failure);
        continue;
      }
      Night? before;
      final kept = await _nights.upsert(
        night.day,
        (existing, deletion) {
          before = existing;
          return importOver(night, existing, deletion, now);
        },
        vitals: vitals,
        dropVitals: vitals == null,
      );
      switch (kept) {
        case Ok(value: final written?):
          saved++;
          if (before case final held? when held.session != written.session) {
            await _dropReplaced(held);
          }
          await _recordKept((
            before: sourceBefore(written, before),
            night: written,
            heard: null,
          ));
        case Ok():
          break;
        case Err(:final failure):
          return Err(failure);
      }
    }
    if (sleepNights.lastOrNull case final last?) {
      final kept = await _state.save(
        HealthImportState(
          connected: true,
          lastSource: last.source.name,
          lastReadAt: now.toUtc(),
        ),
      );
      if (kept case Err(:final failure)) return Err(failure);
    }
    return Ok(saved);
  }

  /// Whether the day before or after [night]'s holds the same sleep, or its
  /// deletion keeps it away: the store's nights are filed by the clock of
  /// now, so one from before a flight may fall on a neighbour's day.
  Future<Result<bool>> _heldBeside(Night night, DateTime now) async {
    for (final by in const [-1, 1]) {
      final day = DateTime.utc(
        night.day.year,
        night.day.month,
        night.day.day + by,
      );
      switch (await _nights.get(day)) {
        case Ok(:final value):
          if (value.overlapsMostly(night)) return const Ok(true);
          continue;
        case Err(:final failure) when failure is! NotFoundFailure:
          return Err(failure);
        case Err():
          break;
      }
      final read = await _nights.deletion(day);
      if (read case Err(:final failure)) return Err(failure);
      if (read.valueOrNull case final deletion?
          when sameSleep(
                (deletion.start, deletion.end),
                (night.start, night.end),
              ) &&
              importOver(night, null, deletion, now) == null) {
        return const Ok(true);
      }
    }
    return const Ok(false);
  }
}

/// The end of each health import, for screens that show its outcome.
class WatchHealthImports {
  const WatchHealthImports(this._import);
  final ImportHealthNights _import;

  Stream<void> call() => _import.finished;
}

/// Where the health import stands.
class GetHealthStatus implements UseCase<HealthStatus, NoParams> {
  const GetHealthStatus(this._availability, this._permission, this._state);

  final GetHealthAvailability _availability;
  final GetSleepPermission _permission;
  final HealthImportStateRepository _state;

  @override
  Future<Result<HealthStatus>> call([
    NoParams params = const NoParams(),
  ]) async {
    final available = await _availability();
    if (available case Err(:final failure)) return Err(failure);
    switch (available.valueOrNull!) {
      case HealthAvailability.unsupported:
        return const Ok(HealthStatus(HealthLink.unsupported));
      case HealthAvailability.notInstalled:
        return const Ok(HealthStatus(HealthLink.notInstalled));
      case HealthAvailability.available:
        break;
    }
    final read = await _state.get();
    if (read case Err(:final failure)) return Err(failure);
    final state = read.valueOrNull!;
    if (!state.connected) return Ok(HealthStatus(HealthLink.off, state: state));
    final permission = await _permission();
    if (permission case Err(:final failure)) return Err(failure);
    if (permission.valueOrNull == HealthPermission.denied) {
      return Ok(HealthStatus(HealthLink.off, state: state));
    }
    return Ok(
      HealthStatus(
        state.lastSource == null ? HealthLink.noData : HealthLink.reading,
        state: state,
      ),
    );
  }
}

/// Asks the health store for access (once on iOS, which never says the
/// answer), logs its answer as asked [PermissionWhere], notes that the
/// user connected it, imports what it gives (through the one import at a
/// time) and says where the import stands.
class ConnectHealth implements UseCase<HealthStatus, PermissionWhere> {
  const ConnectHealth(
    this._request,
    this._state,
    this._import,
    this._status,
    this._analytics,
  );

  final RequestHealthPermission _request;
  final HealthImportStateRepository _state;
  final ImportHealthNights _import;
  final GetHealthStatus _status;
  final Analytics _analytics;

  @override
  Future<Result<HealthStatus>> call(PermissionWhere params) async {
    final asked = await _request();
    if (asked case Err(:final failure)) return Err(failure);
    unawaited(
      _analytics.permissionResult(
        PermissionKind.health,
        switch (asked.valueOrNull!) {
          HealthPermission.granted => PermissionResult.allowed,
          HealthPermission.denied => PermissionResult.refused,
          HealthPermission.undetermined => PermissionResult.unknown,
        },
        params,
      ),
    );
    final read = await _state.get();
    if (read case Err(:final failure)) return Err(failure);
    final state = read.valueOrNull!;
    if (!state.connected) {
      final kept = await _state.save(
        HealthImportState(
          connected: true,
          lastSource: state.lastSource,
          lastReadAt: state.lastReadAt,
        ),
      );
      if (kept case Err(:final failure)) return Err(failure);
    }
    if (await _import() case Err(:final failure)) {
      Log.d('health', 'Import after connecting failed: ${failure.message}');
    }
    return _status();
  }
}

/// The usual night of the health store's nights already imported
/// ([healthAverages]); null with too few of them.
class GetHealthAverages implements UseCase<HealthAverages?, NoParams> {
  const GetHealthAverages(this._nights, {this._now = DateTime.now});

  final NightRepository _nights;
  final DateTime Function() _now;

  @override
  Future<Result<HealthAverages?>> call([
    NoParams params = const NoParams(),
  ]) async {
    final now = _now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final read = await guard(
      () => _nights
          .watchSince(
            DateTime.utc(
              today.year,
              today.month,
              today.day - HealthAverages.days + 1,
            ),
          )
          .first,
    );
    return read.map((nights) => healthAverages(nights, today));
  }
}

/// Opens the health store's app (Apple Health), or Health Connect's
/// settings on Android.
class OpenHealthApp implements UseCase<void, NoParams> {
  const OpenHealthApp(this._app);
  final HealthAppRepository _app;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _app.open();
}

/// The vitals the health store gave the night of a day; empty for none.
class GetNightVitals implements UseCase<SleepVitals, DateTime> {
  const GetNightVitals(this._nights);
  final NightRepository _nights;

  @override
  Future<Result<SleepVitals>> call(DateTime params) async =>
      (await _nights.vitals(params)).map((v) => v ?? const SleepVitals());
}

/// The steps and workouts of the local days from `first` to `last` (UTC
/// midnights), for the days the health store has any; none before the
/// user connected the store, or without access. A day with no steps and
/// no workouts is left out: iOS reads a refusal as zero steps.
class ReadDayActivity
    implements UseCase<List<DayActivity>, ({DateTime first, DateTime last})> {
  const ReadDayActivity(
    this._availability,
    this._state,
    this._steps,
    this._workouts,
  );

  final GetHealthAvailability _availability;
  final HealthImportStateRepository _state;
  final GetDailySteps _steps;
  final GetHealthWorkouts _workouts;

  @override
  Future<Result<List<DayActivity>>> call(
    ({DateTime first, DateTime last}) params,
  ) async {
    final available = await _availability();
    if (available case Err(:final failure)) return Err(failure);
    if (available.valueOrNull != HealthAvailability.available) {
      return const Ok([]);
    }
    final state = await _state.get();
    if (state case Err(:final failure)) return Err(failure);
    if (!state.valueOrNull!.connected) return const Ok([]);
    // Read as local dates: the store takes local calendar days.
    final range = (
      first: DateTime(params.first.year, params.first.month, params.first.day),
      last: DateTime(params.last.year, params.last.month, params.last.day),
    );
    final steps = await _steps(range);
    final workouts = await _workouts(range);
    for (final read in [steps, workouts]) {
      switch (read) {
        case Err(failure: PermissionFailure()):
          return const Ok([]);
        case Err(:final failure):
          return Err(failure);
        case Ok():
      }
    }
    DateTime dayOf(DateTime local) =>
        DateTime.utc(local.year, local.month, local.day);
    final byDay = <DateTime, List<Workout>>{};
    for (final w in workouts.valueOrNull!) {
      final start = w.start.toLocal();
      byDay
          .putIfAbsent(dayOf(start), () => [])
          .add(Workout(start: w.start, end: w.start.add(w.duration)));
    }
    return Ok([
      for (final s in steps.valueOrNull!)
        if (s.count > 0 || byDay.containsKey(dayOf(s.day)))
          DayActivity(
            day: dayOf(s.day),
            steps: s.count,
            workouts: byDay[dayOf(s.day)] ?? const [],
          ),
    ]);
  }
}
