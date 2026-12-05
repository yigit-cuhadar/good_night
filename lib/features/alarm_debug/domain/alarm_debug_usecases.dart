import 'package:forge_core/forge_core.dart';

import 'alarm_entities.dart';
import 'alarm_repository.dart';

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
