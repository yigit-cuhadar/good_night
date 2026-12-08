import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/alarm/domain/alarm_settings_repository.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_moments.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/domain/sleep_plan.dart';
import 'package:good_night/features/onboarding/presentation/plan_rows.dart';
import 'package:good_night/features/onboarding/presentation/sleep_plan_cubit.dart';
import 'package:good_night/features/reminder/domain/reminder_repositories.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';
import 'package:mocktail/mocktail.dart';

class _MockTargets extends Mock implements SleepTargetsRepository {}

class _MockAlarm extends Mock implements AlarmSettingsRepository {}

class _MockReminder extends Mock implements ReminderSettingsRepository {}

class _MockAccess extends Mock implements NotificationAccessRepository {}

class _MockOnboarding extends Mock implements OnboardingRepository {}

class _MockCapture extends Mock implements NightCaptureRepository {}

class _MockMoments extends Mock implements OnboardingMoments {}

class _MockGetPlan extends Mock implements GetSleepPlan {}

void main() {
  const failure = UnknownFailure('disk');
  // Goal 7 h 30 min, wake 06:45.
  const targets = UserTargets(goalMinutes: 450, wakeTime: 405);

  SleepPlan plan({
    Duration window = const Duration(minutes: 20),
    Duration lead = const Duration(minutes: 30),
    bool reminderOn = true,
    PlanWatch watch = PlanWatch.none,
    bool microphoneRefused = false,
  }) => SleepPlan(
    targets: targets,
    window: window,
    lead: lead,
    reminderOn: reminderOn,
    watch: watch,
    microphoneRefused: microphoneRefused,
  );

  group('SleepPlan', () {
    test('bed is wake − window − goal; the window opens wake − window', () {
      final p = plan();
      expect(p.smart, isTrue);
      expect(p.bedTime, 22 * 60 + 55);
      expect(p.smartFrom, 6 * 60 + 25);
      expect(p.reminderAt, 22 * 60 + 25);
    });

    test('Off: no smart window, bed is wake − goal', () {
      final p = plan(window: AlarmSettings.off);
      expect(p.smart, isFalse);
      expect(p.bedTime, 23 * 60 + 15);
      expect(p.reminderAt, 22 * 60 + 45);
    });

    test('the reminder follows its lead', () {
      expect(plan(lead: const Duration(hours: 1)).reminderAt, 21 * 60 + 55);
    });
  });

  group('GetSleepPlan', () {
    setUpAll(() {
      registerFallbackValue(defaultTargets);
      registerFallbackValue(const AlarmSettings());
      registerFallbackValue(const ReminderSettings());
    });

    late _MockTargets targetsRepo;
    late _MockAlarm alarm;
    late _MockReminder reminder;
    late _MockAccess access;
    late _MockOnboarding onboarding;
    late _MockCapture capture;

    void answered(OnboardingAnswers answers) =>
        when(() => onboarding.get())
            .thenAnswer((_) async => Ok(Onboarding(answers: answers)));

    void microphone({required bool asked, required bool granted}) {
      when(() => capture.microphoneAsked()).thenAnswer((_) async => Ok(asked));
      when(() => capture.microphoneGranted())
          .thenAnswer((_) async => Ok(granted));
    }

    setUp(() {
      onboarding = _MockOnboarding();
      capture = _MockCapture();
      answered(const OnboardingAnswers(watch: WatchAnswer.phoneOnly));
      microphone(asked: true, granted: true);
      targetsRepo = _MockTargets();
      alarm = _MockAlarm();
      reminder = _MockReminder();
      access = _MockAccess();
      when(() => targetsRepo.get()).thenAnswer((_) async => const Ok(targets));
      when(() => alarm.get()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: Duration(minutes: 20))),
      );
      when(() => reminder.get()).thenAnswer(
        (_) async => const Ok(ReminderSettings(lead: Duration(minutes: 45))),
      );
      when(() => access.allowed()).thenAnswer((_) async => const Ok(true));
    });

    Future<SleepPlan> read() async => (await GetSleepPlan(
      targetsRepo,
      alarm,
      reminder,
      access,
      onboarding,
      capture,
    )()).valueOrNull!;

    test('the watch comes from the answers: Apple Watch, found in Health, '
        'another, or none', () async {
      expect((await read()).watch, PlanWatch.none);
      answered(const OnboardingAnswers(watch: WatchAnswer.appleWatch));
      expect((await read()).watch, PlanWatch.appleWatch);
      answered(const OnboardingAnswers(watchFound: true));
      expect((await read()).watch, PlanWatch.appleWatch);
      answered(const OnboardingAnswers(watch: WatchAnswer.other));
      expect((await read()).watch, PlanWatch.other);
      when(() => onboarding.get()).thenAnswer((_) async => const Err(failure));
      expect((await read()).watch, PlanWatch.none);
    });

    test('the microphone is refused only when asked and not granted', () async {
      expect((await read()).microphoneRefused, isFalse);
      microphone(asked: true, granted: false);
      expect((await read()).microphoneRefused, isTrue);
      microphone(asked: false, granted: false);
      expect((await read()).microphoneRefused, isFalse);
      when(() => capture.microphoneAsked())
          .thenAnswer((_) async => const Err(failure));
      expect((await read()).microphoneRefused, isFalse);
    });

    test('reads what the steps saved and writes nothing', () async {
      expect(await read(), plan(lead: const Duration(minutes: 45)));
      verifyNever(() => targetsRepo.save(any()));
      verifyNever(() => alarm.save(any()));
      verifyNever(() => reminder.save(any()));
    });

    test('the window Off stays Off', () async {
      when(() => alarm.get()).thenAnswer(
        (_) async => const Ok(AlarmSettings(window: AlarmSettings.off)),
      );
      expect((await read()).window, AlarmSettings.off);
    });

    test('the reminder is on while allowed and not turned off', () async {
      expect((await read()).reminderOn, isTrue);
      when(() => reminder.get())
          .thenAnswer((_) async => const Ok(ReminderSettings(on: false)));
      expect((await read()).reminderOn, isFalse);
    });

    test('not allowed, or unknown, the reminder is off', () async {
      when(() => access.allowed()).thenAnswer((_) async => const Ok(false));
      expect((await read()).reminderOn, isFalse);
      // Turned on in Settings without the permission: still no reminder.
      when(() => reminder.get())
          .thenAnswer((_) async => const Ok(ReminderSettings(on: true)));
      expect((await read()).reminderOn, isFalse);
      when(() => access.allowed()).thenAnswer((_) async => const Err(failure));
      expect((await read()).reminderOn, isFalse);
    });

    test('unreadable targets and settings are the defaults', () async {
      when(() => targetsRepo.get()).thenAnswer((_) async => const Err(failure));
      when(() => alarm.get()).thenAnswer((_) async => const Err(failure));
      when(() => reminder.get()).thenAnswer((_) async => const Err(failure));
      final p = await read();
      expect(p.targets, defaultTargets);
      expect(p.window, const AlarmSettings().window);
      expect(p.lead, const ReminderSettings().lead);
      expect(p.bedTime, 22 * 60 + 30);
      expect(p.reminderAt, 22 * 60);
    });
  });

  group('GetMeasurement', () {
    late _MockOnboarding onboarding;
    late _MockCapture capture;

    void answered(OnboardingAnswers answers) =>
        when(() => onboarding.get())
            .thenAnswer((_) async => Ok(Onboarding(answers: answers)));

    void microphone({required bool asked, required bool granted}) {
      when(() => capture.microphoneAsked()).thenAnswer((_) async => Ok(asked));
      when(() => capture.microphoneGranted())
          .thenAnswer((_) async => Ok(granted));
    }

    setUp(() {
      onboarding = _MockOnboarding();
      capture = _MockCapture();
      answered(const OnboardingAnswers(watch: WatchAnswer.phoneOnly));
      microphone(asked: true, granted: true);
    });

    Future<Measurement> read() async =>
        (await GetMeasurement(onboarding, capture)()).valueOrNull!;

    for (final (answers, refused, expected) in [
      (
        const OnboardingAnswers(watch: WatchAnswer.phoneOnly),
        false,
        (watch: PlanWatch.none, measured: Measured.phone),
      ),
      (
        const OnboardingAnswers(watch: WatchAnswer.phoneOnly),
        true,
        (watch: PlanWatch.none, measured: Measured.journal),
      ),
      (
        const OnboardingAnswers(watch: WatchAnswer.appleWatch),
        false,
        (watch: PlanWatch.appleWatch, measured: Measured.watchAndPhone),
      ),
      (
        const OnboardingAnswers(watch: WatchAnswer.appleWatch),
        true,
        (watch: PlanWatch.appleWatch, measured: Measured.watch),
      ),
      (
        const OnboardingAnswers(watchFound: true),
        true,
        (watch: PlanWatch.appleWatch, measured: Measured.watch),
      ),
      (
        const OnboardingAnswers(watch: WatchAnswer.other),
        true,
        (watch: PlanWatch.other, measured: Measured.watch),
      ),
    ]) {
      test('${answers.watch ?? 'found in Health'}, microphone refused '
          '$refused: $expected (D9 A)', () async {
        answered(answers);
        microphone(asked: true, granted: !refused);
        expect(await read(), expected);
      });
    }

    test('allowing the microphone later turns the phone back on, as '
        'nothing is stored', () async {
      answered(const OnboardingAnswers(watch: WatchAnswer.appleWatch));
      microphone(asked: true, granted: false);
      expect((await read()).measured, Measured.watch);
      microphone(asked: true, granted: true);
      expect((await read()).measured, Measured.watchAndPhone);
    });

    test('a microphone never asked is not refused', () async {
      answered(const OnboardingAnswers(watch: WatchAnswer.appleWatch));
      microphone(asked: false, granted: false);
      expect((await read()).measured, Measured.watchAndPhone);
    });

    test('unreadable answers are no watch, an unreadable microphone is not '
        'refused: the phone measures', () async {
      when(() => onboarding.get()).thenAnswer((_) async => const Err(failure));
      when(() => capture.microphoneAsked())
          .thenAnswer((_) async => const Err(failure));
      expect(await read(), (watch: PlanWatch.none, measured: Measured.phone));
    });
  });

  group('SleepPlanCubit', () {
    late _MockGetPlan get;

    setUp(() => get = _MockGetPlan());

    blocTest<SleepPlanCubit, SleepPlan?>(
      'gives the plan read',
      setUp: () => when(() => get()).thenAnswer((_) async => Ok(plan())),
      build: () => SleepPlanCubit(get),
      act: (cubit) => cubit.load(),
      expect: () => [plan()],
    );

    for (final (watch, refused, measured) in [
      (PlanWatch.none, false, Measured.phone),
      (PlanWatch.appleWatch, false, Measured.watchAndPhone),
      (PlanWatch.other, false, Measured.watchAndPhone),
      (PlanWatch.appleWatch, true, Measured.watch),
      (PlanWatch.other, true, Measured.watch),
      (PlanWatch.none, true, Measured.journal),
    ]) {
      blocTest<SleepPlanCubit, SleepPlan?>(
        'watch $watch, microphone refused $refused: $measured (PS1 A)',
        setUp: () => when(() => get()).thenAnswer(
          (_) async => Ok(plan(watch: watch, microphoneRefused: refused)),
        ),
        build: () => SleepPlanCubit(get),
        act: (cubit) => cubit.load(),
        verify: (cubit) => expect(cubit.state!.measured, measured),
      );
    }
  });

  group('PlanRowTicks', () {
    late _MockMoments moments;
    late PlanRowTicks ticks;

    setUpAll(() => registerFallbackValue(OnboardingMoment.planRow));

    setUp(() {
      moments = _MockMoments();
      ticks = PlanRowTicks(moments, 3);
    });

    test('plays a light tap once as each line is ticked (P2 A)', () {
      ticks.at(0);
      verifyNever(() => moments.play(any()));
      ticks.at(planRowTickAt(0));
      verify(() => moments.play(OnboardingMoment.planRow)).called(1);
      ticks
        ..at(planRowTickAt(0) + .1)
        ..at(planRowTickAt(1))
        ..at(planRowsDone(3))
        ..at(planRowsDone(3) + 1);
      verify(() => moments.play(OnboardingMoment.planRow)).called(2);
      verifyNoMoreInteractions(moments);
    });

    test('a late frame plays every line passed', () {
      ticks.at(planRowsDone(3));
      verify(() => moments.play(OnboardingMoment.planRow)).called(3);
    });
  });

  group('the lines\' timing', () {
    test('five lines take five to six seconds', () {
      expect(planRowsDone(5), inInclusiveRange(5, 6));
    });

    test('each line arrives, works 0.8 s, then is ticked; the next '
        'arrives after it', () {
      expect(planRowTickAt(0) - planRowArrivesAt(0), closeTo(.8, 1e-9));
      expect(planRowArrivesAt(1), greaterThan(planRowTickAt(0)));
      expect(planRowWorked(1, planRowArrivesAt(1)), 0);
      expect(planRowWorked(1, planRowTickAt(1)), closeTo(1, 1e-9));
      expect(planRowTicked(0, planRowTickAt(0)), 0);
      expect(planRowTicked(2, planRowsDone(3)), 1);
    });
  });

  group('rollingDigits', () {
    test('lands on the text, and leaves what is not a digit', () {
      expect(rollingDigits('bed at 11:00 PM', 1), 'bed at 11:00 PM');
      final rolling = rollingDigits('bed at 11:00 PM', .3);
      expect(rolling.length, 'bed at 11:00 PM'.length);
      expect(rolling.replaceAll(RegExp(r'\d'), '#'), 'bed at ##:## PM');
    });

    test('the first digits settle first', () {
      final half = rollingDigits('41 dB', .6);
      expect(half[0], '4');
      expect(half[1], isNot('1'));
    });
  });
}
