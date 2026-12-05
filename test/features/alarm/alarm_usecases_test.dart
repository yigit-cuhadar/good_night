import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/alarm/domain/alarm_entities.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/alarm/domain/alarm_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockAlarm extends Mock implements AlarmRepository {}

class _MockSettings extends Mock implements AlarmSettingsRepository {}

void main() {
  setUpAll(
    () => registerFallbackValue(
      AlarmRequest(at: DateTime(2026), snooze: Duration.zero),
    ),
  );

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

    test('schedules the next wake with the window and the snooze', () async {
      expect((await setAlarm()(plan)).isOk, isTrue);
      verify(
        () => alarm.schedule(
          AlarmRequest(
            at: DateTime(2026, 12, 6, 7),
            window: const Duration(minutes: 20),
            snooze: const Duration(minutes: 10),
            snoozeLimit: 2,
          ),
        ),
      ).called(1);
    });

    test('off for the night clears any alarm set before', () async {
      expect((await setAlarm()(plan.copyWith(on: false))).isOk, isTrue);
      verify(() => alarm.cancel()).called(1);
      verifyNever(() => alarm.schedule(any()));
      verifyNever(() => alarm.access());
    });

    test('asks for alarms once when never asked', () async {
      when(() => alarm.access())
          .thenAnswer((_) async => const Ok(AlarmAccess.notDetermined));
      when(() => alarm.requestAccess())
          .thenAnswer((_) async => const Ok(AlarmAccess.authorized));
      expect((await setAlarm()(plan)).isOk, isTrue);
      verify(() => alarm.requestAccess()).called(1);
      verify(() => alarm.schedule(any())).called(1);
    });

    for (final access in [AlarmAccess.denied, AlarmAccess.notDetermined]) {
      test('${access.name} after asking is not authorized', () async {
        when(() => alarm.access()).thenAnswer((_) async => Ok(access));
        when(() => alarm.requestAccess()).thenAnswer((_) async => Ok(access));
        final failure = (await setAlarm()(plan)).failureOrNull;
        expect(
          failure,
          isA<AlarmFailure>().having(
            (f) => f.reason,
            'reason',
            AlarmFailureReason.notAuthorized,
          ),
        );
        verifyNever(() => alarm.schedule(any()));
      });
    }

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
          ),
        ),
      ).called(1);
    });
  });
}
