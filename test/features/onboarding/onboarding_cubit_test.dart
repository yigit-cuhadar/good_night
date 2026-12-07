import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockGet extends Mock implements GetOnboarding {}

class _MockSaveStep extends Mock implements SaveOnboardingStep {}

class _MockReachPaywall extends Mock implements ReachOnboardingPaywall {}

class _MockAccess extends Mock implements GetNotificationAccess {}

class _MockLocation extends Mock implements GetLocationAccess {}

void main() {
  late _MockGet get;
  late _MockSaveStep saveStep;
  late _MockReachPaywall reachPaywall;
  late _MockAccess access;
  late _MockLocation location;
  const failure = UnknownFailure('disk');

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue((
      step: OnboardingStep.welcome,
      answers: const OnboardingAnswers(),
    ));
  });

  setUp(() {
    get = _MockGet();
    saveStep = _MockSaveStep();
    reachPaywall = _MockReachPaywall();
    access = _MockAccess();
    location = _MockLocation();
    when(() => get()).thenAnswer((_) async => const Ok(Onboarding()));
    when(() => saveStep(any())).thenAnswer((_) async => const Ok(null));
    when(() => reachPaywall(any())).thenAnswer((_) async => const Ok(null));
    when(() => access(any())).thenAnswer((_) async => const Ok(false));
    when(() => location(any()))
        .thenAnswer((_) async => const Ok(LocationAccess.askable));
  });

  OnboardingCubit build() =>
      OnboardingCubit(get, saveStep, reachPaywall, access, location);

  void saved(OnboardingStep step, [OnboardingAnswers? answers]) =>
      when(() => get()).thenAnswer(
        (_) async => Ok(
          Onboarding(
            progress: OnboardingProgress(step: step),
            answers: answers ?? const OnboardingAnswers(),
          ),
        ),
      );

  group('onboardingSteps', () {
    test('every built step in order; First mix waits for its feature', () {
      expect(
        onboardingSteps(
          watchFound: false,
          notificationsAllowed: false,
          locationAllowed: false,
        ),
        [
          OnboardingStep.welcome,
          OnboardingStep.reasons,
          OnboardingStep.factors,
          OnboardingStep.sex,
          OnboardingStep.age,
          OnboardingStep.consent,
          OnboardingStep.health,
          OnboardingStep.sleepSoFar,
          OnboardingStep.watch,
          OnboardingStep.tourNight,
          OnboardingStep.listening,
          OnboardingStep.smartWake,
          OnboardingStep.tourMorning,
          OnboardingStep.bedtimeNudge,
          OnboardingStep.location,
          OnboardingStep.buildingPlan,
          OnboardingStep.planSummary,
          OnboardingStep.signIn,
        ],
      );
    });

    test('a watch found in Health skips Watch; notifications allowed skip '
        'the nudge; location allowed skips its ask', () {
      final steps = onboardingSteps(
        watchFound: true,
        notificationsAllowed: true,
        locationAllowed: true,
      );
      expect(steps, isNot(contains(OnboardingStep.watch)));
      expect(steps, isNot(contains(OnboardingStep.bedtimeNudge)));
      expect(steps, isNot(contains(OnboardingStep.location)));
      expect(steps, hasLength(15));
    });
  });

  group('load', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'a fresh install starts at Welcome',
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [const OnboardingState(step: OnboardingStep.welcome)],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'resumes on the saved step with its answers',
      setUp: () => saved(
        OnboardingStep.tourNight,
        const OnboardingAnswers(reasons: {SleepReason.snoring}),
      ),
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.tourNight);
        expect(cubit.state.answers.reasons, {SleepReason.snoring});
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a saved step now left out resumes on the next one shown',
      setUp: () {
        saved(OnboardingStep.bedtimeNudge);
        when(() => access(any())).thenAnswer((_) async => const Ok(true));
      },
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.location),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'unreadable, it starts at Welcome; unknown access shows the nudge '
      'and the location ask',
      setUp: () {
        when(() => get()).thenAnswer((_) async => const Err(failure));
        when(() => access(any())).thenAnswer((_) async => const Err(failure));
        when(() => location(any())).thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.welcome);
        expect(cubit.state.steps, contains(OnboardingStep.bedtimeNudge));
        expect(cubit.state.steps, contains(OnboardingStep.location));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'location allowed already: the ask is skipped, a saved one resumes '
      'on Building your plan',
      setUp: () {
        saved(OnboardingStep.location);
        when(() => location(any()))
            .thenAnswer((_) async => const Ok(LocationAccess.allowed));
      },
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.steps, isNot(contains(OnboardingStep.location)));
        expect(cubit.state.step, OnboardingStep.buildingPlan);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'location refused: the ask shows, so it is asked from the step',
      setUp: () =>
          when(() => location(any()))
              .thenAnswer((_) async => const Ok(LocationAccess.refused)),
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) =>
          expect(cubit.state.steps, contains(OnboardingStep.location)),
    );
  });

  group('next and back', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'moves on with the answers given and keeps them with the step',
      setUp: () => saved(OnboardingStep.reasons),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next(
          answers: const OnboardingAnswers(
            reasons: {SleepReason.fallingAsleep},
          ),
        );
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.factors);
        verify(
          () => saveStep((
            step: OnboardingStep.factors,
            answers: const OnboardingAnswers(
              reasons: {SleepReason.fallingAsleep},
            ),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a watch found in Health goes from Your sleep so far to the tour',
      setUp: () => saved(OnboardingStep.sleepSoFar),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next(
          answers: const OnboardingAnswers(wearable: true, watchFound: true),
        );
      },
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.tourNight),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'without a watch found, Watch is asked',
      setUp: () => saved(OnboardingStep.sleepSoFar),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next();
      },
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.watch),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'notifications allowed at the alarm skip the nudge (R5 B)',
      setUp: () => saved(OnboardingStep.smartWake),
      build: build,
      act: (cubit) async {
        await cubit.load();
        when(() => access(any())).thenAnswer((_) async => const Ok(true));
        await cubit.next();
        await cubit.next();
      },
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.location),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'refused at the alarm, the nudge shows (R8 A)',
      setUp: () => saved(OnboardingStep.tourMorning),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.bedtimeNudge),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'back skips the steps left out and stops at Welcome',
      setUp: () => saved(
        OnboardingStep.tourNight,
        const OnboardingAnswers(watchFound: true),
      ),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.back();
        expect(cubit.state.step, OnboardingStep.sleepSoFar);
        for (var i = 0; i < 10; i++) {
          await cubit.back();
        }
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.welcome);
        expect(cubit.state.canGoBack, isFalse);
        verify(
          () => saveStep((
            step: OnboardingStep.sleepSoFar,
            answers: const OnboardingAnswers(watchFound: true),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a step not kept still moves on',
      setUp: () =>
          when(() => saveStep(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.reasons),
    );

    test('the bar counts the paywall after the last step', () async {
      final cubit = build();
      await cubit.load();
      expect(cubit.state.progress, 1 / 19);
      await cubit.close();
    });
  });

  group('finishing', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'Continue on the last step ends the steps for the paywall',
      setUp: () => saved(OnboardingStep.signIn),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.signIn);
        verify(
          () => reachPaywall((
            step: OnboardingStep.signIn,
            answers: const OnboardingAnswers(),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signing in at Welcome skips the questions for the paywall (D8 A)',
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.signedIn()),
      expect: () => [
        const OnboardingState(step: OnboardingStep.welcome),
        const OnboardingState(step: OnboardingStep.welcome, completing: true),
        const OnboardingState(step: OnboardingStep.welcome),
      ],
      verify: (_) => verify(
        () => reachPaywall((
          step: OnboardingStep.welcome,
          answers: const OnboardingAnswers(),
        )),
      ).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a failure to reach the paywall is shown and can be tried again',
      setUp: () =>
          when(() => reachPaywall(any()))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.signedIn();
        when(() => reachPaywall(any())).thenAnswer((_) async => const Ok(null));
        await cubit.signedIn();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.welcome),
        const OnboardingState(step: OnboardingStep.welcome, completing: true),
        const OnboardingState(step: OnboardingStep.welcome, failure: failure),
        const OnboardingState(step: OnboardingStep.welcome, completing: true),
        const OnboardingState(step: OnboardingStep.welcome),
      ],
    );
  });
}
