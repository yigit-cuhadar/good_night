import 'package:forge_core/forge_core.dart';

import 'alarm_entities.dart';
import 'alarm_plan.dart';
import 'alarm_repository.dart';
import 'alarm_settings.dart';
import 'alarm_settings_repository.dart';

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

/// Asks for alarms, and opens the app's page in the system settings when
/// that does not allow them (the system asks only once); whether they are
/// allowed now.
class AllowAlarms implements UseCase<bool, NoParams> {
  const AllowAlarms(this._repository);
  final AlarmRepository _repository;

  @override
  Future<Result<bool>> call([NoParams params = const NoParams()]) async {
    final access = await _repository.requestAccess();
    if (access case Err(:final failure)) return Err(failure);
    if (access.valueOrNull == AlarmAccess.authorized) return const Ok(true);
    return (await _repository.openSettings()).map((_) => false);
  }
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

class SaveAlarmSettings implements UseCase<void, AlarmSettings> {
  const SaveAlarmSettings(this._settings);
  final AlarmSettingsRepository _settings;

  @override
  Future<Result<void>> call(AlarmSettings params) => _settings.save(params);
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
