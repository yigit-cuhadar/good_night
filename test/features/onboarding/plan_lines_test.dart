import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/health/domain/health_averages.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/domain/plan_lines.dart';
import 'package:good_night/features/onboarding/domain/sleep_plan.dart';
import 'package:good_night/features/onboarding/presentation/plan_lines_cubit.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/sun/domain/sun_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockPlan extends Mock implements GetSleepPlan {}

class _MockOnboarding extends Mock implements OnboardingRepository {}

class _MockHealth extends Mock implements GetHealthAverages {}

class _MockSun extends Mock implements SunRepository {}

class _MockLines extends Mock implements GetPlanLines {}

void main() {
  // Goal 8 h, wake 07:00, a 30-minute window: bed 22:30.
  const plan = SleepPlan(
    targets: UserTargets(goalMinutes: 480, wakeTime: 7 * 60),
    window: Duration(minutes: 30),
    lead: Duration(minutes: 30),
    reminderOn: false,
  );
  const targets = TargetsLine(
    wakeMinute: 7 * 60,
    goalMinutes: 480,
    bedMinute: 22 * 60 + 30,
  );

  HealthAverages health({bool watchFound = true, int asleep = 402}) =>
      HealthAverages(
        bedMinute: 23 * 60,
        wakeMinute: 7 * 60,
        sourceName: 'Apple Watch',
        watchFound: watchFound,
        recent: const [],
        nights: 30,
        asleepMinutes: asleep,
      );

  group('the rules (P2 A)', () {
    test('the lights are out 15 minutes before the bed', () {
      expect(targets.lightsOutMinute, 22 * 60 + 15);
      expect(
        const TargetsLine(
          wakeMinute: 6 * 60,
          goalMinutes: 360,
          bedMinute: 5,
        ).lightsOutMinute,
        23 * 60 + 50,
      );
    });

    test('Puff notes sounds 15 dB over the resting level, as nights cut '
        'them', () {
      expect(const RoomLine(31).notedAboveDb, 46);
    });

    test('the watch line counts what is left to the goal, none once met', () {
      const short = WatchLine(nights: 30, asleepMinutes: 402, goalMinutes: 480);
      expect(short.toGainMinutes, 78);
      const met = WatchLine(nights: 30, asleepMinutes: 485, goalMinutes: 480);
      expect(met.toGainMinutes, isNull);
    });

    test('the next wake is today before it, else tomorrow', () {
      expect(
        nextWakeDay(DateTime(2026, 12, 9, 6, 59), 7 * 60),
        DateTime(2026, 12, 9),
      );
      expect(
        nextWakeDay(DateTime(2026, 12, 9, 21), 7 * 60),
        DateTime(2026, 12, 10),
      );
      expect(nextWakeDay(DateTime(2026, 12, 31, 7), 7 * 60), DateTime(2027));
    });
  });

  group('planLines', () {
    test('everyone has the targets, from the plan as saved', () {
      expect(planLines(plan: plan, answers: const OnboardingAnswers()), [
        targets,
      ]);
    });

    test('a person with every answer has every line, in order', () {
      final lines = planLines(
        plan: plan,
        answers: const OnboardingAnswers(
          reasons: {SleepReason.sleepingThrough},
          factors: {SleepFactor.caffeine},
          roomRestDb: 31,
        ),
        health: health(),
        sunriseMinute: 7 * 60 + 21,
      );
      expect(lines, [
        targets,
        const ConcernsLine(
          reasons: [SleepReason.sleepingThrough],
          factors: [SleepFactor.caffeine],
        ),
        const RoomLine(31),
        const WatchLine(nights: 30, asleepMinutes: 402, goalMinutes: 480),
        const SunriseLine(
          sunriseMinute: 7 * 60 + 21,
          smartFromMinute: 6 * 60 + 30,
          wakeMinute: 7 * 60,
        ),
      ]);
    });

    test('concerns follow the questions\' order; "Understanding my sleep" '
        'is none, and snoring is named once', () {
      final lines = planLines(
        plan: plan,
        answers: const OnboardingAnswers(
          reasons: {SleepReason.snoring, SleepReason.understandingSleep},
          factors: {
            SleepFactor.alcohol,
            SleepFactor.snoring,
            SleepFactor.stress,
          },
        ),
      );
      expect(
        lines[1],
        const ConcernsLine(
          reasons: [SleepReason.snoring],
          factors: [SleepFactor.stress, SleepFactor.alcohol],
        ),
      );
      expect((lines[1] as ConcernsLine).count, 3);
      expect(
        planLines(
          plan: plan,
          answers: const OnboardingAnswers(
            reasons: {SleepReason.understandingSleep},
          ),
        ),
        [targets],
      );
    });

    test('a refused microphone has no room line', () {
      const refused = SleepPlan(
        targets: UserTargets(goalMinutes: 480, wakeTime: 7 * 60),
        window: Duration(minutes: 30),
        lead: Duration(minutes: 30),
        reminderOn: false,
        microphoneRefused: true,
      );
      expect(
        planLines(
          plan: refused,
          answers: const OnboardingAnswers(roomRestDb: 31),
        ).whereType<RoomLine>(),
        isEmpty,
      );
    });

    test('Health\'s nights without a watch have no watch line', () {
      expect(
        planLines(
          plan: plan,
          answers: const OnboardingAnswers(),
          health: health(watchFound: false),
        ).whereType<WatchLine>(),
        isEmpty,
      );
    });

    test('with the window Off the sunrise line has no window', () {
      const off = SleepPlan(
        targets: UserTargets(goalMinutes: 480, wakeTime: 7 * 60),
        window: Duration.zero,
        lead: Duration(minutes: 30),
        reminderOn: false,
      );
      expect(
        planLines(
          plan: off,
          answers: const OnboardingAnswers(),
          sunriseMinute: 7 * 60 + 21,
        ).last,
        const SunriseLine(
          sunriseMinute: 7 * 60 + 21,
          smartFromMinute: null,
          wakeMinute: 7 * 60,
        ),
      );
    });
  });

  group('GetPlanLines', () {
    late _MockPlan getPlan;
    late _MockOnboarding onboarding;
    late _MockHealth averages;
    late _MockSun sun;
    late GetPlanLines get;
    const lisbon = Place(
      latitude: 38.72,
      longitude: -9.14,
      source: PlaceSource.location,
    );
    final now = DateTime(2026, 12, 9, 21);

    setUp(() {
      getPlan = _MockPlan();
      onboarding = _MockOnboarding();
      averages = _MockHealth();
      sun = _MockSun();
      when(() => getPlan()).thenAnswer((_) async => const Ok(plan));
      when(() => onboarding.get()).thenAnswer(
        (_) async =>
            const Ok(Onboarding(answers: OnboardingAnswers(roomRestDb: 31))),
      );
      when(() => averages()).thenAnswer((_) async => Ok(health()));
      when(() => sun.kept()).thenAnswer((_) async => const Ok(lisbon));
      get = GetPlanLines(getPlan, onboarding, averages, sun, now: () => now);
    });

    test('reads every part, the sunrise of tomorrow\'s wake', () async {
      final lines = (await get()).valueOrNull!;
      final sunrise = sunOfPlace(
        lisbon,
        DateTime(2026, 12, 10),
      ).sunrise!.toLocal();
      expect(lines.map((l) => l.runtimeType), [
        TargetsLine,
        RoomLine,
        WatchLine,
        SunriseLine,
      ]);
      expect(
        (lines.last as SunriseLine).sunriseMinute,
        sunrise.hour * 60 + sunrise.minute,
      );
    });

    test('the time zone\'s estimate is no place: no sunrise line', () async {
      when(() => sun.kept()).thenAnswer(
        (_) async => const Ok(
          Place(latitude: 38.7, longitude: -9.1, source: PlaceSource.timeZone),
        ),
      );
      expect((await get()).valueOrNull!.whereType<SunriseLine>(), isEmpty);
    });

    test('unreadable parts leave their lines out', () async {
      const failure = UnknownFailure('disk');
      when(() => onboarding.get()).thenAnswer((_) async => const Err(failure));
      when(() => averages()).thenAnswer((_) async => const Err(failure));
      when(() => sun.kept()).thenAnswer((_) async => const Err(failure));
      expect((await get()).valueOrNull, [targets]);
    });
  });

  group('PlanLinesCubit', () {
    late _MockLines lines;

    setUp(() => lines = _MockLines());

    blocTest<PlanLinesCubit, List<PlanLine>?>(
      'gives the lines once read',
      setUp: () =>
          when(() => lines()).thenAnswer((_) async => const Ok([targets])),
      build: () => PlanLinesCubit(lines),
      act: (cubit) => cubit.load(),
      expect: () => [
        [targets],
      ],
    );

    blocTest<PlanLinesCubit, List<PlanLine>?>(
      'gives none when they cannot be read, so the step goes on',
      setUp: () =>
          when(() => lines())
              .thenAnswer((_) async => const Err(UnknownFailure('disk'))),
      build: () => PlanLinesCubit(lines),
      act: (cubit) => cubit.load(),
      expect: () => [const <PlanLine>[]],
    );
  });
}
