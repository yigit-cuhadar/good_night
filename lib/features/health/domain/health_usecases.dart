import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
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

/// Imports the health store's nights of the last [days] wake days. A night
/// of a day whose night was edited by the owner is left out, and so is one
/// the store holds already as it was. Otherwise it is saved with its vitals,
/// keeping what the day's night held beyond its measurement (a phone
/// night's sounds, its alarm and check-in; a manual night is replaced).
/// Nothing runs before the user connected the store; without read access
/// (Android) nothing is read. How many nights were saved.
class ImportHealthNights implements UseCase<int, NoParams> {
  ImportHealthNights(
    this._availability,
    this._nightsFromHealth,
    this._vitals,
    this._state,
    this._nights,
    this._targets, {
    this._now = DateTime.now,
  });

  static const days = 30;

  final GetHealthAvailability _availability;
  final GetSleepNights _nightsFromHealth;
  final GetSleepVitals _vitals;
  final HealthImportStateRepository _state;
  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  @override
  Future<Result<int>> call([NoParams params = const NoParams()]) async {
    final available = await _availability();
    if (available case Err(:final failure)) return Err(failure);
    if (available.valueOrNull != HealthAvailability.available) {
      return const Ok(0);
    }
    final state = await _state.get();
    if (state case Err(:final failure)) return Err(failure);
    if (!state.valueOrNull!.connected) return const Ok(0);
    final targets = await _targets.get();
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
      var night = wearableNight(sleepNight, targets.valueOrNull!, now);
      switch (await _nights.get(night.day)) {
        case Ok(value: final existing):
          if (existing.edited) continue;
          final wearable =
              existing.source == NightSource.health ||
              existing.source == NightSource.merged;
          if (wearable && existing.sameMeasurement(night)) continue;
          if (existing.source != NightSource.manual) {
            night = night.keeping(existing, updatedAt: now.toUtc());
          }
        case Err(failure: NotFoundFailure()):
          break;
        case Err(:final failure):
          return Err(failure);
      }
      final vitals = await _vitals((
        start: sleepNight.start,
        end: sleepNight.end,
      ));
      final kept = await _nights.saveWithVitals(
        night,
        vitals.valueOrNull ?? const SleepVitals(),
      );
      if (kept case Err(:final failure)) return Err(failure);
      saved++;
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
/// answer), notes that the user connected it, imports what it gives and
/// says where the import stands.
class ConnectHealth implements UseCase<HealthStatus, NoParams> {
  const ConnectHealth(this._request, this._state, this._import, this._status);

  final RequestHealthPermission _request;
  final HealthImportStateRepository _state;
  final ImportHealthNights _import;
  final GetHealthStatus _status;

  @override
  Future<Result<HealthStatus>> call([
    NoParams params = const NoParams(),
  ]) async {
    final asked = await _request();
    if (asked case Err(:final failure)) return Err(failure);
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
  Future<Result<SleepVitals>> call(DateTime params) => _nights.vitals(params);
}
