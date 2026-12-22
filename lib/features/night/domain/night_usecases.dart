import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:forge_sun/sun.dart';

import '../../onboarding/domain/onboarding_repository.dart';
import '../../profile/domain/profile.dart';
import '../../sun/domain/sun_usecases.dart';
import 'night.dart';
import 'night_events.dart';
import 'night_repository.dart';
import 'night_tag.dart';
import 'scoring_targets_reader.dart';
import 'sleep_targets_repository.dart';
import 'sleep_targets.dart';

/// Bed and wake as the device's local times (not UTC), so their UTC
/// offsets, daylight saving included, come from the device's time zone.
typedef ManualNightTimes = ({DateTime bed, DateTime wake});

/// New times for the night of [day] ([Night.day]).
typedef ManualNightEdit = ({DateTime day, DateTime bed, DateTime wake});

/// Why a manual night was refused, carried as a [ValidationFailure]'s
/// message.
enum NightInvalid {
  wakeNotAfterBed,
  tooLong,
  inFuture,
  dayTaken,
  notManual;

  /// The reason behind [failure], or null for any other failure.
  static NightInvalid? of(Failure failure) =>
      failure is ValidationFailure ? values.asNameMap()[failure.message] : null;

  ValidationFailure get failure => ValidationFailure(name);
}

/// The bed and wake of a night that ends on [wakeDay] (its year, month and
/// day), from clock times in minutes after midnight. A bed time from noon
/// on is the evening before; an earlier one is the same day, so a bed after
/// the wake that morning is [NightInvalid.wakeNotAfterBed].
ManualNightTimes manualNightTimes(
  DateTime wakeDay, {
  required int bedMinute,
  required int wakeMinute,
}) {
  DateTime at(int dayShift, int minute) => DateTime(
    wakeDay.year,
    wakeDay.month,
    wakeDay.day + dayShift,
    minute ~/ 60,
    minute % 60,
  );
  return (
    bed: at(bedMinute >= 12 * 60 ? -1 : 0, bedMinute),
    wake: at(0, wakeMinute),
  );
}

/// The longest night that can be added by hand.
const longestManualNight = Duration(hours: 16);

/// What is wrong with [times] on their own, at [now]; null when nothing.
/// Whether the day is free needs the store, so [AddManualNight] and
/// [EditManualNight] check that.
NightInvalid? checkManualNight(ManualNightTimes times, DateTime now) {
  final length = times.wake.toUtc().difference(times.bed.toUtc());
  if (length <= Duration.zero) return NightInvalid.wakeNotAfterBed;
  if (length > longestManualNight) return NightInvalid.tooLong;
  if (times.wake.toUtc().isAfter(now.toUtc())) return NightInvalid.inFuture;
  return null;
}

abstract class _ManualNightUseCase {
  _ManualNightUseCase(this._nights, this._targets, this._sun, this._now);

  final NightRepository _nights;
  final ScoringTargetsReader _targets;
  final SunOfDay _sun;
  final DateTime Function() _now;

  /// The night of [times], with its day's sun: [existing]'s when the wake
  /// stays on its day, else the place kept now.
  Future<Result<Night>> _build(
    ManualNightTimes times, {
    required bool edited,
    Night? existing,
  }) async {
    if (checkManualNight(times, _now()) case final invalid?) {
      return Err(invalid.failure);
    }
    final start = times.bed.toUtc();
    final end = times.wake.toUtc();
    final length = end.difference(start);
    final targets = await _targets.read();
    if (targets case Err(:final failure)) return Err(failure);
    final day = DateTime.utc(times.wake.year, times.wake.month, times.wake.day);
    return Ok(
      Night(
        day: day,
        start: start,
        startOffset: times.bed.timeZoneOffset,
        end: end,
        endOffset: times.wake.timeZoneOffset,
        source: NightSource.manual,
        minutesAsleep: length.inMinutes,
        score: scoreManualNight(times.bed, times.wake, targets.valueOrNull!),
        scoreVersion: SleepConstants.scoreVersion,
        edited: edited,
        tags: existing?.tags ?? const {},
        updatedAt: _now().toUtc(),
      ).withSun(
        existing != null && existing.day == day
            ? SunDay(
                sunrise: existing.sunrise,
                sunset: existing.sunset,
                civilDawn: existing.civilDawn,
                civilDusk: existing.civilDusk,
              )
            : await sunOfNight(_sun, day),
      ),
    );
  }

  /// Ok(null) when [day] is free, [NightInvalid.dayTaken] when it holds a
  /// night.
  Future<Result<void>> _checkFree(DateTime day) async =>
      switch (await _nights.get(day)) {
        Ok() => Err(NightInvalid.dayTaken.failure),
        Err(failure: NotFoundFailure()) => const Ok(null),
        Err(:final failure) => Err(failure),
      };
}

/// Adds a night known only by its bed and wake times, on the day of the
/// wake.
class AddManualNight extends _ManualNightUseCase
    implements UseCase<Night, ManualNightTimes> {
  AddManualNight(
    NightRepository nights,
    ScoringTargetsReader targets,
    SunOfDay sun,
    this._kept, {
    DateTime Function() now = DateTime.now,
  }) : super(nights, targets, sun, now);

  final RecordNightKept _kept;

  @override
  Future<Result<Night>> call(ManualNightTimes params) async {
    final built = await _build(params, edited: false);
    if (built case Err(:final failure)) return Err(failure);
    final night = built.valueOrNull!;
    if (await _checkFree(night.day) case Err(:final failure)) {
      return Err(failure);
    }
    final saved = await _nights.save(night);
    if (saved case Err(:final failure)) return Err(failure);
    await _kept((before: null, night: night, heard: null));
    return Ok(night);
  }
}

/// Gives a manual night new times. A wake on another, free day moves the
/// night there and leaves a tombstone on the old day.
class EditManualNight extends _ManualNightUseCase
    implements UseCase<Night, ManualNightEdit> {
  EditManualNight(
    NightRepository nights,
    ScoringTargetsReader targets,
    SunOfDay sun, {
    DateTime Function() now = DateTime.now,
  }) : super(nights, targets, sun, now);

  @override
  Future<Result<Night>> call(ManualNightEdit params) async {
    final existing = await _nights.get(params.day);
    if (existing case Err(:final failure)) return Err(failure);
    final before = existing.valueOrNull!;
    if (before.source != NightSource.manual) {
      return Err(NightInvalid.notManual.failure);
    }
    final built = await _build(
      (bed: params.bed, wake: params.wake),
      edited: true,
      existing: before,
    );
    if (built case Err(:final failure)) return Err(failure);
    final night = built.valueOrNull!;
    if (night.day == params.day) {
      return (await _nights.save(night)).map((_) => night);
    }
    if (await _checkFree(night.day) case Err(:final failure)) {
      return Err(failure);
    }
    return (await _nights.replace(params.day, night)).map((_) => night);
  }
}

/// A write that stored [night]: the source its day's night had before
/// ([before], [sourceBefore]), and for a tracked night what its report
/// counts of its sounds ([heard]).
typedef KeptNight = ({NightSource? before, Night night, NightHeard? heard});

/// The source [night] is written over: [existing]'s when it is the same
/// sleep; null without one, or when [night] takes the day of another.
NightSource? sourceBefore(Night night, Night? existing) =>
    existing != null && existing.overlapsMostly(night) ? existing.source : null;

/// Logs `night_kept` when a write stores a night with a source its day did
/// not hold: a new night, a manual night replaced, a night merged. A night
/// written again with its source (an edit, a re-import) logs nothing, and
/// restores never call it. The first night the phone measured also logs
/// `first_night`, once per install: a phone night, or a tracked night
/// merged into a Health night of its day. A Health import never does, nor
/// a manual night, though an import merges into a phone night. One for the
/// app, so two keeps at once never both log `first_night`.
class RecordNightKept {
  RecordNightKept(this._events, this._firstNight);

  final NightEvents _events;
  final FirstNightRepository _firstNight;
  Future<void> _tail = Future.value();

  Future<void> call(KeptNight params) {
    if (params.before == params.night.source) return Future.value();
    return _tail = _tail.then((_) => _record(params));
  }

  Future<void> _record(KeptNight params) async {
    final kept = params.night.source;
    await _events.nightKept(params.night, heard: params.heard);
    final measured =
        kept == NightSource.phone ||
        kept == NightSource.merged && params.before == NightSource.health;
    if (!measured) return;
    if ((await _firstNight.logged()).valueOrNull != false) return;
    if (await _firstNight.markLogged() case Err()) return;
    await _events.firstNight();
  }
}

/// Deletes the night of a day ([Night.day]), leaving a tombstone.
class DeleteNight implements UseCase<void, DateTime> {
  const DeleteNight(this._nights);
  final NightRepository _nights;

  @override
  Future<Result<void>> call(DateTime params) => _nights.delete(params);
}

/// The night of a day ([Night.day]); [NotFoundFailure] when it has none.
class GetNight implements UseCase<Night, DateTime> {
  const GetNight(this._nights);
  final NightRepository _nights;

  @override
  Future<Result<Night>> call(DateTime params) => _nights.get(params);
}

class GetSleepTargets implements UseCase<UserTargets, NoParams> {
  const GetSleepTargets(this._targets);
  final SleepTargetsRepository _targets;

  @override
  Future<Result<UserTargets>> call([NoParams params = const NoParams()]) =>
      _targets.get();
}

/// Saves the sleep goal and wake time; a goal or wake the wheels do not
/// offer ([UserTargets.shortestGoal] to [UserTargets.longestGoal],
/// [UserTargets.earliestWake] to [UserTargets.latestWake]) is a
/// [ValidationFailure].
class SaveSleepTargets implements UseCase<void, UserTargets> {
  const SaveSleepTargets(this._targets);
  final SleepTargetsRepository _targets;

  static const outOfRange = ValidationFailure('targetsOutOfRange');

  @override
  Future<Result<void>> call(UserTargets params) async {
    if (!UserTargets.offersGoal(params.goalMinutes) ||
        !UserTargets.offersWake(params.wakeTime)) {
      return const Err(outOfRange);
    }
    return _targets.save(params);
  }
}

class WatchSleepTargets {
  const WatchSleepTargets(this._targets);
  final SleepTargetsRepository _targets;

  Stream<UserTargets> call() => _targets.watch();
}

class WatchMonth {
  const WatchMonth(this._nights);
  final NightRepository _nights;

  Stream<List<Night>> call(int year, int month) =>
      _nights.watchMonth(year, month);
}

class WatchMonths {
  const WatchMonths(this._nights);
  final NightRepository _nights;

  Stream<List<NightMonth>> call() => _nights.watchMonthsWithNights();
}

typedef NightTags = ({DateTime day, Set<NightTag> tags});

/// Sets the tags of the night of a day ([Night.day]), as the report's Tags
/// card corrects them the morning after.
class SetNightTags implements UseCase<Night, NightTags> {
  SetNightTags(this._nights, {this._now = DateTime.now});

  final NightRepository _nights;
  final DateTime Function() _now;

  @override
  Future<Result<Night>> call(NightTags params) async {
    final set = await _nights.upsert(
      params.day,
      (night, _) => night?.withTags(params.tags, updatedAt: _now().toUtc()),
    );
    return switch (set) {
      Ok(value: final night?) => Ok(night),
      Ok() => const Err(NotFoundFailure('No night on this day')),
      Err(:final failure) => Err(failure),
    };
  }
}

/// The tags of the answers to onboarding's "What affects your sleep"
/// ([tagOf]), which come first wherever tags are listed. Answers that
/// cannot be read pick none.
class GetPickedTags implements UseCase<Set<NightTag>, NoParams> {
  const GetPickedTags(this._onboarding);
  final OnboardingRepository _onboarding;

  @override
  Future<Result<Set<NightTag>>> call([
    NoParams params = const NoParams(),
  ]) async => Ok({
    for (final f
        in (await _onboarding.get()).valueOrNull?.answers.factors ??
            const <SleepFactor>{})
      ?tagOf(f),
  });
}
