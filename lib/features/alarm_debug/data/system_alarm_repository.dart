import 'dart:async';

import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/alarm_entities.dart';
import '../domain/alarm_repository.dart';

/// `forge_alarm`'s [SystemAlarm], with every alarm in [_look].
class SystemAlarmRepository implements AlarmRepository {
  const SystemAlarmRepository(this._alarm, this._look);

  final SystemAlarm _alarm;
  final AlarmLook _look;

  static Failure? _mapError(Object error) => error is AlarmException
      ? AlarmFailure(switch (error.code) {
          AlarmError.unsupported => AlarmFailureReason.unsupported,
          AlarmError.notAuthorized => AlarmFailureReason.notAuthorized,
          AlarmError.noAlarm => AlarmFailureReason.noAlarm,
          AlarmError.failed => AlarmFailureReason.failed,
        }, error.message ?? error.code.name)
      : null;

  Future<Result<T>> _guard<T>(Future<T> Function() body) =>
      guard(body, mapper: _mapError);

  static AlarmAccess _access(AlarmAuthorization authorization) =>
      AlarmAccess.values.byName(authorization.name);

  @override
  Future<Result<AlarmAccess>> access() =>
      _guard(() async => _access(await _alarm.authorization()));

  @override
  Future<Result<AlarmAccess>> requestAccess() =>
      _guard(() async => _access(await _alarm.requestAuthorization()));

  @override
  Future<Result<void>> schedule(AlarmRequest request) => _guard(
    () => _alarm.schedule(
      at: request.at,
      window: request.window,
      snooze: request.snooze,
      snoozeLimit: request.snoozeLimit,
      look: _look,
    ),
  );

  @override
  Future<Result<void>> ringNow() => _guard(_alarm.ringNow);

  @override
  Future<Result<void>> cancel() => _guard(_alarm.cancel);

  @override
  Stream<AlarmInfo> watch() => _alarm.changes
      .map(
        (status) => AlarmInfo(
          phase: AlarmPhase.values.byName(status.state.name),
          at: status.at,
          window: status.window,
          rangAt: status.rangAt,
          snoozes: status.snoozes,
        ),
      )
      .handleError(
        (Object error) => throw _mapError(error) ?? UnknownFailure('$error'),
      );
}
