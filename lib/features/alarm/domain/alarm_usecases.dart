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

/// Sets tonight's system alarm at the plan's next wake, with the snooze of
/// [AlarmSettings], asking for alarms if never asked; an alarm turned off
/// for the night clears any alarm set before. Refused alarms fail with
/// [AlarmFailureReason.notAuthorized].
class SetNightAlarm implements UseCase<void, AlarmPlan> {
  SetNightAlarm(this._alarm, this._settings, {this._now = DateTime.now});

  final AlarmRepository _alarm;
  final AlarmSettingsRepository _settings;
  final DateTime Function() _now;

  @override
  Future<Result<void>> call(AlarmPlan params) async {
    if (!params.on) return _alarm.cancel();
    var access = await _alarm.access();
    if (access case Ok(value: AlarmAccess.notDetermined)) {
      access = await _alarm.requestAccess();
    }
    switch (access) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: AlarmAccess.unsupported):
        return const Err(AlarmFailure(AlarmFailureReason.unsupported));
      case Ok(value: AlarmAccess.notDetermined || AlarmAccess.denied):
        return const Err(AlarmFailure(AlarmFailureReason.notAuthorized));
      case Ok(value: AlarmAccess.authorized):
    }
    final settings = await _settings.get();
    if (settings case Err(:final failure)) return Err(failure);
    final snooze = settings.valueOrNull!;
    return _alarm.schedule(
      AlarmRequest(
        at: params.at(_now()),
        window: params.window,
        snooze: snooze.snooze,
        snoozeLimit: snooze.snoozeLimit,
      ),
    );
  }
}
