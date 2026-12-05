import 'dart:async';

import 'package:forge_alarm/forge_alarm.dart';

/// A [SystemAlarm] that keeps its alarm in memory and records the calls.
class FakeSystemAlarm implements SystemAlarm {
  AlarmAuthorization authorizationState = AlarmAuthorization.notDetermined;

  /// Thrown by the next call that can fail.
  AlarmException? error;
  final scheduled = <({DateTime at, Duration? window, Duration snooze})>[];
  final looks = <AlarmLook>[];
  final snoozeLimits = <int?>[];
  int ringNows = 0;
  int snoozes = 0;
  int cancels = 0;

  /// What [status] answers: the last status emitted.
  AlarmStatus current = AlarmStatus.none;
  final _changes = StreamController<AlarmStatus>.broadcast();

  void emit(AlarmStatus status) {
    current = status;
    _changes.add(status);
  }

  void emitError(Object error) => _changes.addError(error);

  void _fail() {
    final error = this.error;
    if (error != null) throw error;
  }

  @override
  Future<AlarmAuthorization> authorization() async => authorizationState;

  @override
  Future<AlarmAuthorization> requestAuthorization() async {
    if (authorizationState == AlarmAuthorization.notDetermined) {
      authorizationState = AlarmAuthorization.authorized;
    }
    return authorizationState;
  }

  @override
  Future<void> schedule({
    required DateTime at,
    Duration? window,
    required Duration snooze,
    int? snoozeLimit,
    required AlarmLook look,
  }) async {
    _fail();
    scheduled.add((at: at, window: window, snooze: snooze));
    snoozeLimits.add(snoozeLimit);
    looks.add(look);
    emit(AlarmStatus(state: AlarmState.scheduled, at: at, window: window));
  }

  @override
  Future<void> ringNow() async {
    _fail();
    ringNows++;
  }

  @override
  Future<void> snooze() async {
    _fail();
    snoozes++;
  }

  @override
  Future<void> cancel() async {
    cancels++;
    emit(AlarmStatus.none);
  }

  @override
  Future<AlarmStatus> status() async {
    _fail();
    return current;
  }

  @override
  Stream<AlarmStatus> get changes => _changes.stream;
}
