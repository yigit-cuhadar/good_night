import 'dart:async';

import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/alarm_entities.dart';
import '../domain/alarm_repository.dart';

/// `forge_alarm`'s [InAppAlarm], every alarm with [_look] and [_tone].
class InAppAlarmRepository implements AlarmRepository {
  const InAppAlarmRepository(this._alarm, this._look, this._tone);

  final InAppAlarm _alarm;
  final AlarmLook _look;
  final AlarmTone _tone;

  static Failure? _mapError(Object error) => error is AlarmException
      ? AlarmFailure(switch (error.code) {
          AlarmError.unsupported => AlarmFailureReason.unsupported,
          AlarmError.noAlarm => AlarmFailureReason.noAlarm,
          AlarmError.failed => AlarmFailureReason.failed,
        }, error.message ?? error.code.name)
      : null;

  Future<Result<T>> _guard<T>(Future<T> Function() body) =>
      guard(body, mapper: _mapError);

  static AlarmAccess _access(AlarmNotifications notifications) =>
      AlarmAccess.values.byName(notifications.name);

  @override
  Future<Result<AlarmAccess>> access() =>
      _guard(() async => _access(await _alarm.notifications()));

  @override
  Future<Result<AlarmAccess>> requestAccess() =>
      _guard(() async => _access(await _alarm.requestNotifications()));

  @override
  Future<Result<void>> openSettings() => _guard(_alarm.openSettings);

  @override
  Future<Result<void>> schedule(AlarmRequest request) => _guard(
    () => _alarm.schedule(
      at: request.at,
      window: request.window,
      snooze: request.snooze,
      snoozeLimit: request.snoozeLimit,
      snoozeUntil: request.snoozeUntil,
      look: _look,
      tone: _tone,
    ),
  );

  @override
  Future<Result<void>> ringNow() => _guard(_alarm.ringNow);

  @override
  Future<Result<void>> snooze() => _guard(_alarm.snooze);

  @override
  Future<Result<void>> cancel() => _guard(_alarm.cancel);

  @override
  Future<Result<AlarmInfo>> status() =>
      _guard(() async => _info(await _alarm.status()));

  @override
  Stream<AlarmInfo> watch() => _alarm.changes
      .map(_info)
      .handleError(
        (Object error) => throw _mapError(error) ?? UnknownFailure('$error'),
      );

  static AlarmInfo _info(AlarmStatus status) => AlarmInfo(
    phase: AlarmPhase.values.byName(status.state.name),
    at: status.at,
    window: status.window,
    rangAt: status.rangAt,
    snoozes: status.snoozes,
    canSnooze: status.canSnooze,
    ringsAgainAt: status.ringsAgainAt,
    snooze: status.snooze,
  );
}
