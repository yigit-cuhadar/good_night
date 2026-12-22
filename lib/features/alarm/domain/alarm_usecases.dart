import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/scoring_targets_reader.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'alarm_entities.dart';
import 'alarm_plan.dart';
import 'alarm_repository.dart';
import 'alarm_settings.dart';
import 'alarm_settings_repository.dart';
import '../../night/domain/sleep_targets.dart';

class GetAlarmAccess implements UseCase<AlarmAccess, NoParams> {
  const GetAlarmAccess(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<AlarmAccess>> call([NoParams params = const NoParams()]) =>
      _repository.access();
}

class RequestAlarmAccess implements UseCase<AlarmAccess, NoParams> {
  const RequestAlarmAccess(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<AlarmAccess>> call([NoParams params = const NoParams()]) =>
      _repository.requestAccess();
}

class OpenAlarmSettings implements UseCase<void, NoParams> {
  const OpenAlarmSettings(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.openSettings();
}

class ScheduleAlarm implements UseCase<void, AlarmRequest> {
  const ScheduleAlarm(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<void>> call(AlarmRequest params) =>
      _repository.schedule(params);
}

class RingAlarmNow implements UseCase<void, NoParams> {
  const RingAlarmNow(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.ringNow();
}

class SnoozeAlarm implements UseCase<void, NoParams> {
  const SnoozeAlarm(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.snooze();
}

class CancelAlarm implements UseCase<void, NoParams> {
  const CancelAlarm(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _repository.cancel();
}

class WatchAlarm {
  const WatchAlarm(this._repository);
  final AlarmRepository _repository;

  Stream<AlarmInfo> call() => _repository.watch();
}

class GetAlarmSettings implements UseCase<AlarmSettings, NoParams> {
  const GetAlarmSettings(this._settings);
  final AlarmSettingsRepository _settings;

  @override
  Future<Result<AlarmSettings>> call([NoParams params = const NoParams()]) =>
      _settings.get();
}

class WatchAlarmSettings {
  const WatchAlarmSettings(this._settings);
  final AlarmSettingsRepository _settings;

  Stream<AlarmSettings> call() => _settings.watch();
}

class SaveAlarmSettings implements UseCase<void, AlarmSettings> {
  const SaveAlarmSettings(this._settings);
  final AlarmSettingsRepository _settings;

  @override
  Future<Result<void>> call(AlarmSettings params) => _settings.save(params);
}

/// The targets nights are scored against ([scoringTargets]): the sleep
/// targets with Settings' smart window; unreadable alarm settings are the
/// defaults.
class GetScoringTargets implements ScoringTargetsReader {
  const GetScoringTargets(this._targets, this._settings);
  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _settings;

  @override
  Future<Result<SleepTargets>> read() async {
    final targets = await _targets.get();
    final window =
        ((await _settings.get()).valueOrNull ?? const AlarmSettings()).window;
    return targets.map((targets) => scoringTargets(targets, window));
  }
}

/// The target bed time ([targetBedTime]) from the sleep targets and
/// Settings' smart window; unreadable alarm settings are the defaults.
class GetTargetBedTime implements UseCase<int, NoParams> {
  const GetTargetBedTime(this._targets, this._settings);
  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _settings;

  @override
  Future<Result<int>> call([NoParams params = const NoParams()]) async {
    final targets = await _targets.get();
    final window =
        ((await _settings.get()).valueOrNull ?? const AlarmSettings()).window;
    return targets.map((targets) => targetBedTime(targets, window));
  }
}

/// Tonight's Wake pick (TT): saves [wake] (minutes after midnight) with
/// the stored sleep goal, read from the store, not from what a screen
/// shows; nothing is saved when it is the stored wake.
class SaveWakeTarget implements UseCase<void, int> {
  const SaveWakeTarget(this._targets);
  final SleepTargetsRepository _targets;

  static const outOfRange = ValidationFailure('wakeOutOfRange');

  @override
  Future<Result<void>> call(int wake) async {
    if (wake < UserTargets.earliestWake || wake > UserTargets.latestWake) {
      return const Err(outOfRange);
    }
    final UserTargets targets;
    switch (await _targets.get()) {
      case Ok(:final value):
        targets = value;
      case Err(:final failure):
        return Err(failure);
    }
    if (wake == targets.wakeTime) return const Ok(null);
    return _targets.save(
      UserTargets(goalMinutes: targets.goalMinutes, wakeTime: wake),
    );
  }
}

/// Tonight's Bed pick (TT): saves the sleep goal that gives [bed] (minutes
/// after midnight) as the target bed time with the stored wake and smart
/// window, the wake staying ([goalForBed]); refused when that goal is not
/// offered.
class SaveTargetBedTime implements UseCase<void, int> {
  const SaveTargetBedTime(this._targets, this._settings);
  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _settings;

  static const outOfRange = ValidationFailure('bedOutOfRange');

  @override
  Future<Result<void>> call(int bed) async {
    if (bed < 0 || bed >= 24 * 60) return const Err(outOfRange);
    final UserTargets targets;
    switch (await _targets.get()) {
      case Ok(:final value):
        targets = value;
      case Err(:final failure):
        return Err(failure);
    }
    final window =
        ((await _settings.get()).valueOrNull ?? const AlarmSettings()).window;
    final goal = goalForBed(bed, wake: targets.wakeTime, window: window);
    if (!UserTargets.offersGoal(goal)) return const Err(outOfRange);
    if (goal == targets.goalMinutes) return const Ok(null);
    return _targets.save(
      UserTargets(goalMinutes: goal, wakeTime: targets.wakeTime),
    );
  }
}

/// [targetBedTime] once both the sleep targets and Settings' smart window
/// are known, and again whenever either changes to a new bed.
class WatchTargetBedTime {
  const WatchTargetBedTime(this._targets, this._settings);
  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _settings;

  Stream<int> call() {
    UserTargets? targets;
    AlarmSettings? settings;
    final subscriptions = <StreamSubscription<void>>[];
    late final StreamController<int> beds;
    void update() {
      if ((targets, settings) case (final t?, final s?)) {
        beds.add(targetBedTime(t, s.window));
      }
    }

    beds = StreamController<int>(
      onListen: () => subscriptions.addAll([
        _targets.watch().listen((t) {
          targets = t;
          update();
        }, onError: beds.addError),
        _settings.watch().listen((s) {
          settings = s;
          update();
        }, onError: beds.addError),
      ]),
      onCancel: () => Future.wait([for (final s in subscriptions) s.cancel()]),
    );
    return beds.stream.distinct();
  }
}

/// Sets tonight's alarm at the plan's next wake, with the snooze of
/// [AlarmSettings] and no snooze ending after the night started now ends
/// itself ([longestNight]), asking for notifications if never asked; an alarm
/// turned off for the night clears any alarm set before. With notifications
/// refused (or unknown) the alarm is set all the same and rings without
/// its notification.
class SetNightAlarm implements UseCase<void, AlarmPlan> {
  SetNightAlarm(this._alarm, this._settings, {this._now = DateTime.now});

  final AlarmRepository _alarm;
  final AlarmSettingsRepository _settings;
  final DateTime Function() _now;

  @override
  Future<Result<void>> call(AlarmPlan params) async {
    if (!params.on) return _alarm.cancel();
    var access = (await _alarm.access()).valueOrNull;
    if (access == AlarmAccess.notDetermined) {
      access = (await _alarm.requestAccess()).valueOrNull;
    }
    if (access == AlarmAccess.unsupported) {
      return const Err(AlarmFailure(AlarmFailureReason.unsupported));
    }
    // Unreadable settings are the defaults: the alarm still rings.
    final snooze = (await _settings.get()).valueOrNull ?? const AlarmSettings();
    // Set before capture starts, so the night's own end is a little later.
    final now = _now();
    return _alarm.schedule(
      AlarmRequest(
        at: params.at(now),
        window: params.window,
        snooze: snooze.snooze,
        snoozeLimit: snooze.snoozeLimit,
        snoozeUntil: now.add(longestNight),
      ),
    );
  }
}
