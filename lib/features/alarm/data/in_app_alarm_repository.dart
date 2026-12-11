import 'dart:async';

import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../domain/alarm_entities.dart';
import '../domain/alarm_repository.dart';

/// `forge_alarm`'s [InAppAlarm], every alarm with [_look], made as it is
/// scheduled, and [_tone].
/// Each request for notifications is noted in [_asked], as the bedtime
/// reminder's are, so either knows the device was asked.
class InAppAlarmRepository implements AlarmRepository {
  const InAppAlarmRepository(this._alarm, this._look, this._tone, this._asked);

  final InAppAlarm _alarm;
  final AlarmLook Function() _look;
  final AlarmTone _tone;
  final NotificationsAskedMarker _asked;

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
  Future<Result<AlarmAccess>> requestAccess() async {
    final access = await _guard(
      () async => _access(await _alarm.requestNotifications()),
    );
    // Asking again is harmless, so a failure only logs.
    if (access.valueOrNull case final value?
        when value != AlarmAccess.unsupported) {
      if ((await _asked.set()).failureOrNull case final failure?) {
        Log.e('alarm', 'not remembered as asked: ${failure.message}');
      }
    }
    return access;
  }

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
      look: _look(),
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
