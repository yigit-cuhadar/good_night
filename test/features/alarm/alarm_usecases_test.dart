import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart' show SleepTargets;
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/alarm/domain/alarm_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockAlarm extends Mock implements AlarmRepository {}

class _MockSettings extends Mock implements AlarmSettingsRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

void main() {
  setUpAll(
    () => registerFallbackValue(
      AlarmRequest(at: DateTime(2026), snooze: Duration.zero),
    ),
  );

  group('targetBedTime', () {
    // Wake 07:00, goal 8 h.
    const targets = defaultTargets;

    test('is the wake target less the window and the goal', () {
      expect(targetBedTime(targets, const Duration(minutes: 30)), 22 * 60 + 30);
      expect(targetBedTime(targets, const Duration(minutes: 10)), 22 * 60 + 50);
    });

    test('with the window Off is the wake less the goal', () {
      expect(targetBedTime(targets, AlarmSettings.off), 23 * 60);
    });

    test('wraps past midnight', () {
      const late = UserTargets(goalMinutes: 7 * 60, wakeTime: 8 * 60);
      expect(targetBedTime(late, const Duration(minutes: 30)), 30);
      expect(targetBedTime(late, const Duration(minutes: 45)), 15);
    });

    test('of the defaults is 22:30, not wake less the goal (23:00)', () {
      expect(defaultTargetBedTime, 22 * 60 + 30);
    });
  });

  group('the target bed time use cases', () {
    late _MockTargets targets;
    late _MockSettings settings;
    const failure = UnknownFailure('x');
    const own = UserTargets(goalMinutes: 7 * 60, wakeTime: 390);

    setUp(() {
      targets = _MockTargets();
      settings = _MockSettings();
      when(() => targets.get()).thenAnswer((_) async => const Ok(own));
    });

    test('GetTargetBedTime counts from the default window', () async {
      when(() => settings.get()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: Duration(minutes: 45))),
      );
      // 06:30 less 45 minutes and 7 h.
      expect(
        (await GetTargetBedTime(targets, settings)()).valueOrNull,
        22 * 60 + 45,
      );
    });

    test(
      'GetTargetBedTime takes unreadable settings as the defaults',
      () async {
        when(() => settings.get()).thenAnswer((_) async => const Err(failure));
        expect(
          (await GetTargetBedTime(targets, settings)()).valueOrNull,
          23 * 60,
        );
      },
    );

    test('GetTargetBedTime fails with the targets', () async {
      when(() => targets.get()).thenAnswer((_) async => const Err(failure));
      when(() => settings.get())
          .thenAnswer((_) async => const Ok(AlarmSettings()));
      expect(
        (await GetTargetBedTime(targets, settings)()).failureOrNull,
        failure,
      );
    });

    test('GetScoringTargets scores against the target bed', () async {
      when(() => settings.get()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: Duration(minutes: 45))),
      );
      expect(
        (await GetScoringTargets(targets, settings).read()).valueOrNull,
        const SleepTargets(
          goalMinutes: 7 * 60,
          bedTime: 22 * 60 + 45,
          wakeTime: 390,
        ),
      );
      when(() => targets.get()).thenAnswer((_) async => const Err(failure));
      expect(
        (await GetScoringTargets(targets, settings).read()).failureOrNull,
        failure,
      );
    });

    test('WatchTargetBedTime follows the window and the targets', () async {
      final windows = StreamController<AlarmSettings>();
      final goals = StreamController<UserTargets>();
      when(() => settings.watch()).thenAnswer((_) => windows.stream);
      when(() => targets.watch()).thenAnswer((_) => goals.stream);
      final seen = <int>[];
      final subscription = WatchTargetBedTime(
        targets,
        settings,
      )().listen(seen.add);
      // Nothing until both are known.
      windows.add(const AlarmSettings());
      await pumpEventQueue();
      expect(seen, isEmpty);
      goals.add(defaultTargets);
      await pumpEventQueue();
      windows.add(const AlarmSettings(window: Duration(minutes: 45)));
      await pumpEventQueue();
      // Wake 05:00, goal 10 h: 18:15 with the 45-minute window.
      goals.add(const UserTargets(goalMinutes: 10 * 60, wakeTime: 5 * 60));
      await pumpEventQueue();
      // The same bed again is not a change.
      goals.add(const UserTargets(goalMinutes: 10 * 60, wakeTime: 5 * 60));
      await pumpEventQueue();
      await subscription.cancel();
      expect(seen, [22 * 60 + 30, 22 * 60 + 15, 18 * 60 + 15]);
      expect(goals.hasListener, isFalse);
      expect(windows.hasListener, isFalse);
    });
  });

  group('AlarmPlan.at', () {
    const plan = AlarmPlan(wake: 7 * 60);

    test('is tomorrow when the wake time has passed today', () {
      expect(plan.at(DateTime(2026, 12, 5, 23, 36)), DateTime(2026, 12, 6, 7));
    });

    test('is today when the wake time is still ahead', () {
      expect(plan.at(DateTime(2026, 12, 6, 2, 10)), DateTime(2026, 12, 6, 7));
    });

    test('is never now', () {
      expect(plan.at(DateTime(2026, 12, 6, 7)), DateTime(2026, 12, 7, 7));
    });
  });

  group('ringsInNight', () {
    final start = DateTime(2026, 12, 6, 21, 30);

    test('rings at 14 hours, not a minute later', () {
      expect(ringsInNight(DateTime(2026, 12, 7, 11, 30), start), isTrue);
      expect(ringsInNight(DateTime(2026, 12, 7, 11, 31), start), isFalse);
    });

    test("takes a wake time's next occurrence, after midnight", () {
      bool rings(int wake) =>
          ringsInNight(AlarmPlan(wake: wake).at(start), start);
      expect(rings(7 * 60), isTrue);
      expect(rings(11 * 60 + 30), isTrue);
      expect(rings(12 * 60), isFalse);
      // Earlier on the clock than the start: tomorrow evening.
      expect(rings(21 * 60), isFalse);
    });

    test('a snooze ending past the 14 hours does not ring', () {
      final ringing = DateTime(2026, 12, 7, 11, 22);
      expect(
        ringsInNight(ringing.add(const Duration(minutes: 5)), start),
        isTrue,
      );
      expect(
        ringsInNight(ringing.add(const Duration(minutes: 10)), start),
        isFalse,
      );
    });
  });

  group('wakeInReach', () {
    test('keeps a wake that rings', () {
      expect(wakeInReach(7 * 60, DateTime(2026, 12, 6, 21, 30), 5), 7 * 60);
    });

    test("settles a later one on the step before the 14 hours' end", () {
      final start = DateTime(2026, 12, 6, 21, 33, 40);
      expect(wakeInReach(12 * 60, start, 5), 11 * 60 + 30);
      expect(
        ringsInNight(const AlarmPlan(wake: 11 * 60 + 30).at(start), start),
        isTrue,
      );
    });
  });

  group('SetNightAlarm', () {
    late _MockAlarm alarm;
    late _MockSettings settings;
    final now = DateTime(2026, 12, 5, 23, 36);
    const plan = AlarmPlan(wake: 7 * 60, window: Duration(minutes: 20));

    setUp(() {
      alarm = _MockAlarm();
      settings = _MockSettings();
      when(() => alarm.access())
          .thenAnswer((_) async => const Ok(AlarmAccess.authorized));
      when(() => alarm.schedule(any())).thenAnswer((_) async => const Ok(null));
      when(() => alarm.cancel()).thenAnswer((_) async => const Ok(null));
      when(() => settings.get()).thenAnswer(
        (_) async => const Ok(
          AlarmSettings(snooze: Duration(minutes: 10), snoozeLimit: 2),
        ),
      );
    });

    SetNightAlarm setAlarm() => SetNightAlarm(alarm, settings, now: () => now);

    test('schedules the next wake with the window, the snooze and its 14-hour deadline', () async {
      expect((await setAlarm()(plan)).isOk, isTrue);
      verify(
        () => alarm.schedule(
          AlarmRequest(
            at: DateTime(2026, 12, 6, 7),
            window: const Duration(minutes: 20),
            snooze: const Duration(minutes: 10),
            snoozeLimit: 2,
            snoozeUntil: DateTime(2026, 12, 6, 13, 36),
          ),
        ),
      ).called(1);
      verifyNever(() => alarm.requestAccess());
    });

    test('off for the night clears any alarm set before', () async {
      expect((await setAlarm()(plan.copyWith(on: false))).isOk, isTrue);
      verify(() => alarm.cancel()).called(1);
      verifyNever(() => alarm.schedule(any()));
      verifyNever(() => alarm.access());
    });

    test('asks for notifications once when never asked', () async {
      when(() => alarm.access())
          .thenAnswer((_) async => const Ok(AlarmAccess.notDetermined));
      when(() => alarm.requestAccess())
          .thenAnswer((_) async => const Ok(AlarmAccess.authorized));
      expect((await setAlarm()(plan)).isOk, isTrue);
      verify(() => alarm.requestAccess()).called(1);
      verify(() => alarm.schedule(any())).called(1);
    });

    for (final access in [AlarmAccess.denied, AlarmAccess.notDetermined]) {
      test('${access.name} after asking still sets the alarm', () async {
        when(() => alarm.access()).thenAnswer((_) async => Ok(access));
        when(() => alarm.requestAccess()).thenAnswer((_) async => Ok(access));
        expect((await setAlarm()(plan)).isOk, isTrue);
        verify(() => alarm.schedule(any())).called(1);
      });
    }

    test('a permission that cannot be read still sets the alarm', () async {
      when(() => alarm.access())
          .thenAnswer((_) async => const Err(UnknownFailure('lost')));
      expect((await setAlarm()(plan)).isOk, isTrue);
      verify(() => alarm.schedule(any())).called(1);
    });

    test('an alarm that cannot be set fails', () async {
      when(() => alarm.schedule(any())).thenAnswer(
        (_) async => const Err(AlarmFailure(AlarmFailureReason.failed)),
      );
      expect((await setAlarm()(plan)).failureOrNull, isA<AlarmFailure>());
    });

    test('an unsupported phone fails as unsupported', () async {
      when(() => alarm.access())
          .thenAnswer((_) async => const Ok(AlarmAccess.unsupported));
      expect(
        (await setAlarm()(plan)).failureOrNull,
        isA<AlarmFailure>().having(
          (f) => f.reason,
          'reason',
          AlarmFailureReason.unsupported,
        ),
      );
      verifyNever(() => alarm.schedule(any()));
    });

    test('settings that cannot be read are the defaults', () async {
      when(() => settings.get())
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      expect((await setAlarm()(plan)).isOk, isTrue);
      verify(
        () => alarm.schedule(
          AlarmRequest(
            at: DateTime(2026, 12, 6, 7),
            window: const Duration(minutes: 20),
            snooze: const Duration(minutes: 5),
            snoozeUntil: DateTime(2026, 12, 6, 13, 36),
          ),
        ),
      ).called(1);
    });
  });
}
