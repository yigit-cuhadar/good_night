import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/presentation/smart_wake_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockGetTargets extends Mock implements GetSleepTargets {}

class _MockSaveTargets extends Mock implements SaveSleepTargets {}

class _MockGetAlarm extends Mock implements GetAlarmSettings {}

class _MockSaveAlarm extends Mock implements SaveAlarmSettings {}

class _MockAccess extends Mock implements GetNotificationAccess {}

class _MockAsked extends Mock implements GetNotificationsAsked {}

class _MockRequest extends Mock implements RequestNotificationAccess {}

final telemetry = RecordingTelemetry();

void main() {
  late _MockGetTargets getTargets;
  late _MockSaveTargets saveTargets;
  late _MockGetAlarm getAlarm;
  late _MockSaveAlarm saveAlarm;
  late _MockAccess access;
  late _MockAsked asked;
  late _MockRequest request;
  const failure = UnknownFailure('disk');
  const snoozy = AlarmSettings(
    snooze: Duration(minutes: 10),
    snoozeLimit: 2,
    window: Duration(minutes: 30),
  );
  const loaded = SmartWakeState(
    targets: defaultTargets,
    window: Duration(minutes: 30),
    systemAsks: true,
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(defaultTargets);
    registerFallbackValue(const AlarmSettings());
  });

  setUp(() {
    getTargets = _MockGetTargets();
    saveTargets = _MockSaveTargets();
    getAlarm = _MockGetAlarm();
    saveAlarm = _MockSaveAlarm();
    access = _MockAccess();
    asked = _MockAsked();
    request = _MockRequest();
    when(() => getTargets()).thenAnswer((_) async => const Ok(defaultTargets));
    when(() => saveTargets(any())).thenAnswer((_) async => const Ok(null));
    when(() => getAlarm()).thenAnswer((_) async => const Ok(snoozy));
    when(() => saveAlarm(any())).thenAnswer((_) async => const Ok(null));
    when(() => access(any())).thenAnswer((_) async => const Ok(false));
    when(() => asked(any())).thenAnswer((_) async => const Ok(false));
    when(() => request(any())).thenAnswer((_) async => const Ok(true));
  });

  SmartWakeCubit build() => SmartWakeCubit(
    getTargets,
    saveTargets,
    getAlarm,
    saveAlarm,
    access,
    asked,
    request,
    Analytics(telemetry),
  );

  group('load', () {
    blocTest<SmartWakeCubit, SmartWakeState>(
      'starts from the stored targets and Settings\' window; the system '
      'asks when never asked',
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [loaded],
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'unreadable targets and settings start from the defaults',
      setUp: () {
        when(() => getTargets()).thenAnswer((_) async => const Err(failure));
        when(() => getAlarm()).thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [loaded],
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'no ask once notifications are allowed',
      setUp: () =>
          when(() => access(any())).thenAnswer((_) async => const Ok(true)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [loaded.copyWith(systemAsks: false)],
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'no ask once asked and refused: iOS asks only once',
      setUp: () =>
          when(() => asked(any())).thenAnswer((_) async => const Ok(true)),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [loaded.copyWith(systemAsks: false)],
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'a stored wake the wheel does not offer is pulled into 04:00 to 12:00',
      setUp: () => when(() => getTargets()).thenAnswer(
        (_) async =>
            const Ok(UserTargets(goalMinutes: 7 * 60, wakeTime: 3 * 60 + 30)),
      ),
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [
        loaded.copyWith(
          targets: const UserTargets(goalMinutes: 7 * 60, wakeTime: 4 * 60),
        ),
      ],
    );
  });

  group('wake up by', () {
    test('a new wake keeps the goal and moves the computed bed', () async {
      final cubit = build();
      await cubit.load();
      expect(cubit.state.bed, 22 * 60 + 30);
      cubit.setWake(7 * 60 + 30);
      expect(
        cubit.state.targets,
        const UserTargets(goalMinutes: 8 * 60, wakeTime: 7 * 60 + 30),
      );
      expect(cubit.state.bed, 23 * 60);
      await cubit.close();
    });

    blocTest<SmartWakeCubit, SmartWakeState>(
      'is held to the D2b A wakes, 04:00 to 12:00, ends included',
      build: build,
      seed: () => loaded,
      act: (cubit) => cubit
        ..setWake(3 * 60 + 55)
        ..setWake(4 * 60)
        ..setWake(12 * 60 + 5)
        ..setWake(12 * 60),
      expect: () => [
        loaded.copyWith(
          targets: const UserTargets(goalMinutes: 8 * 60, wakeTime: 4 * 60),
        ),
        loaded.copyWith(
          targets: const UserTargets(goalMinutes: 8 * 60, wakeTime: 12 * 60),
        ),
      ],
    );
  });

  group('window', () {
    test('moves the bed: 22:40 with 20 minutes, 23:00 with Off', () async {
      final cubit = build();
      await cubit.load();
      cubit.setWindow(const Duration(minutes: 20));
      expect(cubit.state.bed, 22 * 60 + 40);
      cubit.setWindow(Duration.zero);
      expect(cubit.state.bed, 23 * 60);
      await cubit.close();
    });
  });

  group('set alarm', () {
    blocTest<SmartWakeCubit, SmartWakeState>(
      'saves the targets and the window as Settings\' default, keeping its '
      'snooze; sets no alarm',
      build: build,
      seed: () => loaded,
      act: (cubit) => cubit
        ..setWake(6 * 60 + 45)
        ..setWindow(const Duration(minutes: 20))
        ..setAlarm(),
      verify: (_) {
        verify(
          () => saveTargets(
            const UserTargets(goalMinutes: 8 * 60, wakeTime: 6 * 60 + 45),
          ),
        ).called(1);
        verify(
          () => saveAlarm(snoozy.copyWith(window: const Duration(minutes: 20))),
        ).called(1);
      },
    );

    final picked = loaded.copyWith(window: const Duration(minutes: 30));

    blocTest<SmartWakeCubit, SmartWakeState>(
      'allowed at the ask: moves on',
      build: build,
      seed: () => picked,
      act: (cubit) => cubit.setAlarm(),
      expect: () => [
        picked.copyWith(saving: true),
        picked.copyWith(done: true),
      ],
      verify: (_) => verify(() => request(any())).called(1),
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'refused at the ask: moves on all the same, the refusal kept by the '
      'notifications\' asked marker',
      setUp: () =>
          when(() => request(any())).thenAnswer((_) async => const Ok(false)),
      build: build,
      seed: () => picked,
      act: (cubit) => cubit.setAlarm(),
      expect: () => [
        picked.copyWith(saving: true),
        picked.copyWith(done: true),
      ],
      verify: (_) => verify(() => request(any())).called(1),
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'already allowed: nothing is asked',
      setUp: () =>
          when(() => access(any())).thenAnswer((_) async => const Ok(true)),
      build: build,
      seed: () => picked,
      act: (cubit) => cubit.setAlarm(),
      expect: () => [
        picked.copyWith(saving: true),
        picked.copyWith(done: true),
      ],
      verify: (_) => verifyNever(() => request(any())),
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'an ask that fails still moves on',
      setUp: () =>
          when(() => request(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      seed: () => picked,
      act: (cubit) => cubit.setAlarm(),
      expect: () => [
        picked.copyWith(saving: true),
        picked.copyWith(done: true),
      ],
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'targets not saved: stays, says so, and asks nothing',
      setUp: () =>
          when(() => saveTargets(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      seed: () => picked,
      act: (cubit) => cubit.setAlarm(),
      expect: () => [
        picked.copyWith(saving: true),
        picked.copyWith(failure: () => failure),
      ],
      verify: (_) {
        verifyNever(() => saveAlarm(any()));
        verifyNever(() => request(any()));
      },
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'window not saved: stays and says so; a retry clears it',
      setUp: () =>
          when(() => saveAlarm(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      seed: () => picked,
      act: (cubit) async {
        await cubit.setAlarm();
        when(() => saveAlarm(any())).thenAnswer((_) async => const Ok(null));
        await cubit.setAlarm();
      },
      expect: () => [
        picked.copyWith(saving: true),
        picked.copyWith(failure: () => failure),
        picked.copyWith(saving: true),
        picked.copyWith(done: true),
      ],
    );

    blocTest<SmartWakeCubit, SmartWakeState>(
      'unreadable alarm settings save the window over the defaults',
      setUp: () =>
          when(() => getAlarm()).thenAnswer((_) async => const Err(failure)),
      build: build,
      seed: () => picked.copyWith(window: const Duration(minutes: 45)),
      act: (cubit) => cubit.setAlarm(),
      verify: (_) => verify(
        () => saveAlarm(const AlarmSettings(window: Duration(minutes: 45))),
      ).called(1),
    );
  });
}
