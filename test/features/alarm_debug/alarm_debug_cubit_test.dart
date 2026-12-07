import 'dart:io';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/features/alarm/alarm_module.dart';
import 'package:good_night/features/alarm/data/in_app_alarm_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/alarm_debug/presentation/alarm_debug_cubit.dart';

import '../alarm/fake_in_app_alarm.dart';

void main() {
  late FakeInAppAlarm alarm;
  final now = DateTime(2026, 12, 6, 6, 30);
  const delay = Duration(milliseconds: 10);

  late Directory folder;

  setUp(() {
    alarm = FakeInAppAlarm();
    folder = Directory.systemTemp.createTempSync('alarm_debug');
  });

  tearDown(() => folder.deleteSync(recursive: true));

  AlarmDebugCubit build() {
    final repository = InAppAlarmRepository(
      alarm,
      AlarmModule.look,
      AlarmModule.tone,
      NotificationsAskedMarker(() async => folder),
    );
    return AlarmDebugCubit(
      getAlarmAccess: GetAlarmAccess(repository),
      requestAlarmAccess: RequestAlarmAccess(repository),
      scheduleAlarm: ScheduleAlarm(repository),
      ringAlarmNow: RingAlarmNow(repository),
      cancelAlarm: CancelAlarm(repository),
      watchAlarm: WatchAlarm(repository),
      now: () => now,
      ringNowAfter: delay,
    );
  }

  AlarmInfo scheduledIn(Duration after, {Duration? window}) => AlarmInfo(
    phase: AlarmPhase.scheduled,
    at: now.add(after),
    window: window,
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'load reads the access and follows the status',
    build: build,
    act: (cubit) async {
      await cubit.load();
      alarm.emit(AlarmStatus(state: AlarmState.alerting, at: now, rangAt: now));
    },
    expect: () => [
      const AlarmDebugState(access: AlarmAccess.notDetermined),
      AlarmDebugState(
        access: AlarmAccess.notDetermined,
        alarm: AlarmInfo(phase: AlarmPhase.alerting, at: now, rangAt: now),
      ),
    ],
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'requestAccess asks',
    build: build,
    act: (cubit) => cubit.requestAccess(),
    expect: () => [const AlarmDebugState(access: AlarmAccess.authorized)],
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'ringIn sets a plain alarm with the chosen snooze and limit',
    build: build,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..setSnooze(const Duration(minutes: 10))
        ..setSnoozeLimit(2);
      await cubit.ringIn(const Duration(minutes: 1));
    },
    skip: 3,
    expect: () => [
      const AlarmDebugState(
        access: AlarmAccess.notDetermined,
        snooze: Duration(minutes: 10),
        snoozeLimit: 2,
        busy: true,
      ),
      AlarmDebugState(
        access: AlarmAccess.notDetermined,
        alarm: scheduledIn(const Duration(minutes: 1)),
        snooze: const Duration(minutes: 10),
        snoozeLimit: 2,
        busy: true,
      ),
      AlarmDebugState(
        access: AlarmAccess.notDetermined,
        alarm: scheduledIn(const Duration(minutes: 1)),
        snooze: const Duration(minutes: 10),
        snoozeLimit: 2,
      ),
    ],
    verify: (_) {
      expect(alarm.scheduled.single, (
        at: now.add(const Duration(minutes: 1)),
        window: null,
        snooze: const Duration(minutes: 10),
      ));
      expect(alarm.snoozeLimits.single, 2);
    },
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'setSnoozeLimit clears the limit with null',
    build: build,
    seed: () => const AlarmDebugState(snoozeLimit: 1),
    act: (cubit) => cubit.setSnoozeLimit(null),
    expect: () => [const AlarmDebugState()],
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'scheduleThenRingNow sets a smart alarm and rings it from the timer',
    build: build,
    act: (cubit) => cubit.scheduleThenRingNow(),
    wait: delay * 5,
    expect: () => [
      const AlarmDebugState(busy: true),
      AlarmDebugState(busy: true, ringNowDue: now.add(delay)),
      AlarmDebugState(ringNowDue: now.add(delay)),
      AlarmDebugState(ringNowCalled: now),
    ],
    verify: (_) {
      expect(alarm.scheduled.single, (
        at: now.add(AlarmDebugCubit.smartWakeIn),
        window: AlarmDebugCubit.smartWakeIn,
        snooze: const Duration(minutes: 5),
      ));
      expect(alarm.ringNows, 1);
    },
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'cancel stops a waiting ring now',
    build: build,
    act: (cubit) async {
      await cubit.scheduleThenRingNow();
      await cubit.cancel();
    },
    wait: delay * 5,
    skip: 3,
    expect: () => [
      const AlarmDebugState(),
      const AlarmDebugState(busy: true),
      const AlarmDebugState(),
    ],
    verify: (_) {
      expect(alarm.cancels, 1);
      expect(alarm.ringNows, 0);
    },
  );

  blocTest<AlarmDebugCubit, AlarmDebugState>(
    'a failed ring now is a failure',
    setUp: () =>
        alarm.error = const AlarmException(AlarmError.noAlarm, 'No alarm'),
    build: build,
    act: (cubit) => cubit.ringNow(),
    expect: () => [
      const AlarmDebugState(busy: true),
      isA<AlarmDebugState>()
          .having((s) => s.busy, 'busy', false)
          .having(
            (s) => s.failure,
            'failure',
            isA<AlarmFailure>().having(
              (f) => f.reason,
              'reason',
              AlarmFailureReason.noAlarm,
            ),
          ),
    ],
  );
}
