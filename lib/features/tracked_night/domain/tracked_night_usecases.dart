import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../capture/domain/capture_entities.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'charging_repository.dart';
import 'ended_night.dart';

/// Starts the night's capture, asking for the microphone first if it was
/// never asked; [CaptureFailureReason.microphoneDenied] when refused.
class StartNight implements UseCase<void, NoParams> {
  const StartNight(this._capture);
  final NightCaptureRepository _capture;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final granted = await _capture.requestMicrophone();
    if (granted case Err(:final failure)) return Err(failure);
    if (granted.valueOrNull != true) {
      return const Err(CaptureFailure(CaptureFailureReason.microphoneDenied));
    }
    return _capture.start();
  }
}

/// When the running session started, or null when none runs.
class GetNightStart implements UseCase<DateTime?, NoParams> {
  const GetNightStart(this._capture);
  final NightCaptureRepository _capture;

  @override
  Future<Result<DateTime?>> call([NoParams params = const NoParams()]) async =>
      (await _capture.session()).map((s) => s.running ? s.startedAt : null);
}

/// Saves a tracked night unless its day holds a tracked or wearable night
/// already; it replaces a manual one.
Future<Result<EndedNight>> _keep(NightRepository nights, Night night) async {
  switch (await nights.get(night.day)) {
    case Ok(value: final existing) when existing.source != NightSource.manual:
      return Ok(EndedNight(night, saved: false));
    case Err(:final failure) when failure is! NotFoundFailure:
      return Err(failure);
    default:
      return (await nights.save(night))
          .map((_) => EndedNight(night, saved: true));
  }
}

/// The tracked night the log at [path] gives.
Future<Result<Night>> _analyse(
  String path, {
  required NightCaptureRepository capture,
  required SleepTargetsRepository targets,
  required DateTime now,
}) async {
  final log = await capture.readLog(path);
  if (log case Err(:final failure)) return Err(failure);
  final goals = await targets.get();
  if (goals case Err(:final failure)) return Err(failure);
  final night = log.valueOrNull!;
  return Ok(trackedNight(night, analyseNight(night, goals.valueOrNull!), now));
}

/// Ends the night: stops capture (which waits for the night's sounds to be
/// classified), analyses its log and keeps the night.
class EndNight implements UseCase<EndedNight, NoParams> {
  EndNight(
    this._capture,
    this._nights,
    this._targets, {
    this._now = DateTime.now,
  });

  final NightCaptureRepository _capture;
  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  @override
  Future<Result<EndedNight>> call([NoParams params = const NoParams()]) async {
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    final path = session.valueOrNull!.logPath;
    if (path == null) return const Err(NotFoundFailure('No night to end'));
    final stopped = await _capture.stop();
    if (stopped case Err(:final failure)) return Err(failure);
    final night = await _analyse(
      path,
      capture: _capture,
      targets: _targets,
      now: _now(),
    );
    return switch (night) {
      Ok(:final value) => _keep(_nights, value),
      Err(:final failure) => Err(failure),
    };
  }
}

/// Stops the night and deletes its log and sounds.
class DiscardNight implements UseCase<void, NoParams> {
  const DiscardNight(this._capture);
  final NightCaptureRepository _capture;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    final stopped = await _capture.stop();
    if (stopped case Err(:final failure)) return Err(failure);
    final path = session.valueOrNull!.logPath;
    return path == null ? const Ok(null) : _capture.deleteLog(path);
  }
}

/// Keeps the nights whose logs have no kept night: the logs a killed app
/// left open, which it ends first, and the ended logs of the last
/// [recent] whose night was never kept (the app died between stopping and
/// saving, or saving failed). Each is kept by the same rule as a night
/// ended in the app; the nights saved are returned. A log that cannot be
/// read is skipped.
class RecordRecoveredNights implements UseCase<List<EndedNight>, NoParams> {
  RecordRecoveredNights(
    this._capture,
    this._nights,
    this._targets, {
    this._now = DateTime.now,
  });

  static const recent = Duration(days: 3);

  final NightCaptureRepository _capture;
  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  @override
  Future<Result<List<EndedNight>>> call([
    NoParams params = const NoParams(),
  ]) async {
    final recovered = await _capture.recover();
    if (recovered case Err(:final failure)) return Err(failure);
    final logs = await _capture.logs();
    if (logs case Err(:final failure)) return Err(failure);
    final since = _now().subtract(recent);
    final paths = {
      ...recovered.valueOrNull!,
      for (final log in logs.valueOrNull!)
        if (log.end != NightLogEnd.open &&
            (log.startedAt?.isAfter(since) ?? false))
          log.path,
    };
    final kept = <EndedNight>[];
    for (final path in paths) {
      final night = await _record(path);
      switch (night) {
        case Ok(value: final ended?) when ended.saved:
          kept.add(ended);
        case Ok():
          break;
        case Err(:final failure):
          Log.d('tracked night', 'Skipped $path: ${failure.message}');
      }
    }
    return Ok(kept);
  }

  /// Null when the log's night is kept already.
  Future<Result<EndedNight?>> _record(String path) async {
    final analysed = await _analyse(
      path,
      capture: _capture,
      targets: _targets,
      now: _now(),
    );
    if (analysed case Err(:final failure)) return Err(failure);
    final night = analysed.valueOrNull!;
    if (await _nights.get(night.day) case Ok(:final value)
        when value.source == NightSource.phone && value.start == night.start) {
      return const Ok(null);
    }
    return _keep(_nights, night);
  }
}

typedef CheckIn = ({DateTime day, int mood, String? note});

/// Keeps the morning check-in on the night of a day.
class CheckInNight implements UseCase<Night, CheckIn> {
  CheckInNight(this._nights, {this._now = DateTime.now});

  final NightRepository _nights;
  final DateTime Function() _now;

  @override
  Future<Result<Night>> call(CheckIn params) async {
    final night = await _nights.get(params.day);
    if (night case Err(:final failure)) return Err(failure);
    final checkedIn = night.valueOrNull!.withCheckIn(
      mood: params.mood,
      note: params.note,
      updatedAt: _now().toUtc(),
    );
    return (await _nights.save(checkedIn)).map((_) => checkedIn);
  }
}

/// Notes that the report of a day's night has replayed it once.
class MarkReportSeen implements UseCase<void, DateTime> {
  const MarkReportSeen(this._nights);
  final NightRepository _nights;

  @override
  Future<Result<void>> call(DateTime params) async {
    final night = await _nights.get(params);
    if (night case Err(:final failure)) return Err(failure);
    return _nights.save(night.valueOrNull!.withReportSeen());
  }
}

/// The nights from a day on, newest first.
class WatchNightsSince {
  const WatchNightsSince(this._nights);
  final NightRepository _nights;

  Stream<List<Night>> call(DateTime day) => _nights.watchSince(day);
}

class WatchCharging {
  const WatchCharging(this._charging);
  final ChargingRepository _charging;

  Stream<bool> call() => _charging.watch();
}
