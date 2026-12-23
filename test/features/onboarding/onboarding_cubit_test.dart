import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/health/domain/health_averages.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockGet extends Mock implements GetOnboarding {}

class _MockSaveStep extends Mock implements SaveOnboardingStep {}

class _MockKeep extends Mock implements KeepOnboarding {}

class _MockReachPaywall extends Mock implements ReachOnboardingPaywall {}

class _MockAccess extends Mock implements GetNotificationAccess {}

class _MockLocation extends Mock implements GetLocationAccess {}

class _MockCurrentUser extends Mock implements GetCurrentUser {}

class _MockReloadUser extends Mock implements ReloadUser {}

class _MockRecordConsent extends Mock implements RecordConsent {}

class _MockStoredProfile extends Mock implements GetStoredProfile {}

class _MockSaveTargets extends Mock implements SaveSleepTargets {}

class _MockSaveProfile extends Mock implements SaveProfile {}

class _MockConnectHealth extends Mock implements ConnectHealth {}

class _MockHealthAverages extends Mock implements GetHealthAverages {}

final telemetry = RecordingTelemetry();

void main() {
  late _MockGet get;
  late _MockSaveStep saveStep;
  late _MockKeep keep;
  late _MockReachPaywall reachPaywall;
  late _MockAccess access;
  late _MockLocation location;
  late _MockCurrentUser currentUser;
  late _MockReloadUser reloadUser;
  late _MockRecordConsent recordConsent;
  late _MockStoredProfile storedProfile;
  late _MockSaveTargets saveTargets;
  late _MockSaveProfile saveProfile;
  late _MockConnectHealth connectHealth;
  late _MockHealthAverages healthAverages;
  late ValueNotifier<bool> consentUnread;
  const failure = UnknownFailure('disk');
  const user = AuthUser(id: 'u1', isAnonymous: true);

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(PermissionWhere.onboarding);
    registerFallbackValue((
      step: OnboardingStep.welcome,
      answers: const OnboardingAnswers(),
    ));
    registerFallbackValue(const OnboardingProgress());
    registerFallbackValue(defaultTargets);
    registerFallbackValue((
      uid: '',
      profile: const Profile(
        sleepGoalMinutes: 0,
        bedMinute: 0,
        wakeMinute: 0,
        reasons: {},
        factors: {},
        wearable: false,
      ),
    ));
  });

  setUp(() {
    get = _MockGet();
    saveStep = _MockSaveStep();
    keep = _MockKeep();
    reachPaywall = _MockReachPaywall();
    access = _MockAccess();
    location = _MockLocation();
    currentUser = _MockCurrentUser();
    reloadUser = _MockReloadUser();
    recordConsent = _MockRecordConsent();
    storedProfile = _MockStoredProfile();
    saveTargets = _MockSaveTargets();
    saveProfile = _MockSaveProfile();
    connectHealth = _MockConnectHealth();
    healthAverages = _MockHealthAverages();
    consentUnread = ValueNotifier(false);
    when(() => get()).thenAnswer((_) async => const Ok(Onboarding()));
    when(() => saveStep(any())).thenAnswer((_) async => const Ok(null));
    when(() => keep(any())).thenAnswer((_) async => const Ok(null));
    when(() => reachPaywall(any())).thenAnswer((_) async => const Ok(null));
    when(() => access(any())).thenAnswer((_) async => const Ok(false));
    when(() => location(any()))
        .thenAnswer((_) async => const Ok(LocationAccess.askable));
    when(() => currentUser()).thenReturn(user);
    when(() => reloadUser()).thenAnswer((_) async => Ok(currentUser()!));
    when(() => recordConsent(any())).thenAnswer((_) async => const Ok(null));
    when(() => storedProfile(any()))
        .thenAnswer((_) async => const Ok((consented: true, profile: null)));
    when(() => saveTargets(any())).thenAnswer((_) async => const Ok(null));
    when(() => saveProfile(any())).thenAnswer((_) async => const Ok(null));
    when(() => connectHealth(any()))
        .thenAnswer((_) async => const Ok(HealthStatus(HealthLink.noData)));
    when(() => healthAverages(any())).thenAnswer((_) async => const Ok(null));
  });

  OnboardingCubit build() => OnboardingCubit(
    get,
    saveStep,
    keep,
    reachPaywall,
    access,
    location,
    currentUser,
    reloadUser,
    recordConsent,
    storedProfile,
    saveTargets,
    saveProfile,
    connectHealth,
    healthAverages,
    Analytics(telemetry),
    consentUnread,
    now: () => DateTime(2026, 12, 7),
  );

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
    test('every step in order', () {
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
          OnboardingStep.firstMix,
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
      expect(steps, hasLength(16));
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
      'logs each step shown, the resumed one and Back included, with its '
      'place in the flow',
      setUp: () => saved(OnboardingStep.reasons),
      build: build,
      act: (cubit) async {
        telemetry.events.clear();
        await cubit.load();
        await cubit.next();
        await cubit.back();
      },
      verify: (cubit) => expect(telemetry.of('onboarding_step'), [
        for (final step in [
          OnboardingStep.reasons,
          cubit.state.steps[cubit.state.steps.indexOf(OnboardingStep.reasons) +
              1],
          OnboardingStep.reasons,
        ])
          {
            'step': step == OnboardingStep.sleepSoFar
                ? 'sleep_so_far'
                : step.name,
            'index': OnboardingStep.values
                .where((s) => s != OnboardingStep.watch)
                .toList()
                .indexOf(step),
          },
      ]),
    );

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
        await cubit.next(answers: const OnboardingAnswers(watchFound: true));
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

    group('onboarding_step logs the same with Watch as without', () {
      const shown = OnboardingAnswers();
      const found = OnboardingAnswers(watchFound: true);

      /// Loads at [from] with [answers], takes the [moves], and returns the
      /// steps logged and the steps the cubit went through.
      Future<(List<Map<String, Object>>, List<OnboardingStep?>)> walk(
        OnboardingStep from,
        OnboardingAnswers answers,
        List<Future<void> Function(OnboardingCubit)> moves,
      ) async {
        saved(from, answers);
        telemetry.events.clear();
        final cubit = build();
        await cubit.load();
        final steps = [cubit.state.step];
        for (final move in moves) {
          await move(cubit);
          steps.add(cubit.state.step);
        }
        await cubit.close();
        return (telemetry.of('onboarding_step'), steps);
      }

      Future<void> next(OnboardingCubit cubit) => cubit.next();
      Future<void> back(OnboardingCubit cubit) => cubit.back();
      const sleepSoFar = OnboardingStep.sleepSoFar;
      const watch = OnboardingStep.watch;
      const tourNight = OnboardingStep.tourNight;

      test(
        'forward, Back from Watch, and Back from Tour night then Next',
        () async {
          final (withWatch, walked) = await walk(sleepSoFar, shown, [
            next, // Watch
            back, // Your sleep so far
            next, // Watch
            next, // Tour night
            back, // Watch
            next, // Tour night
          ]);
          final (without, walkedWithout) = await walk(sleepSoFar, found, [
            next, // Tour night
            back, // Your sleep so far
            next, // Tour night
          ]);
          expect(walked, [
            sleepSoFar,
            watch,
            sleepSoFar,
            watch,
            tourNight,
            watch,
            tourNight,
          ]);
          expect(walkedWithout, [sleepSoFar, tourNight, sleepSoFar, tourNight]);
          expect(withWatch, without);
          expect(withWatch, [
            {'step': 'sleep_so_far', 'index': 7},
            {'step': 'tour_night', 'index': 8},
            {'step': 'sleep_so_far', 'index': 7},
            {'step': 'tour_night', 'index': 8},
          ]);
        },
      );

      test('a resume on Watch logs Your sleep so far', () async {
        final (withWatch, walked) = await walk(watch, shown, []);
        final (without, _) = await walk(sleepSoFar, found, []);
        expect(walked, [watch]);
        expect(withWatch, without);
        expect(withWatch, [
          {'step': 'sleep_so_far', 'index': 7},
        ]);
      });
    });

    blocTest<OnboardingCubit, OnboardingState>(
      'notifications allowed at the alarm skip the nudge (R5 B)',
      setUp: () => saved(OnboardingStep.smartWake),
      build: build,
      act: (cubit) async {
        await cubit.load();
        when(() => access(any())).thenAnswer((_) async => const Ok(true));
        await cubit.next();
        await cubit.next();
        await cubit.next();
      },
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.location),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'Not now on the nudge moves on and stores nothing but the step',
      setUp: () => saved(OnboardingStep.bedtimeNudge),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.location);
        expect(cubit.state.notificationsAllowed, isFalse);
        verifyNever(() => saveTargets(any()));
        verifyNever(() => saveProfile(any()));
        verify(
          () => saveStep((
            step: OnboardingStep.location,
            answers: const OnboardingAnswers(),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'allowed on the nudge, back leaves it out',
      setUp: () => saved(OnboardingStep.bedtimeNudge),
      build: build,
      act: (cubit) async {
        await cubit.load();
        when(() => access(any())).thenAnswer((_) async => const Ok(true));
        await cubit.next();
        await cubit.back();
      },
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.firstMix),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'refused at the alarm, the nudge shows (R8 A)',
      setUp: () => saved(OnboardingStep.tourMorning),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next();
        expect(cubit.state.step, OnboardingStep.firstMix);
        await cubit.next();
      },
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
      expect(cubit.state.progress, 1 / 20);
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
  });

  group('signing in', () {
    const account = AuthUser(id: 'account');
    const linked = AuthUser(id: 'u1');
    const answered = OnboardingAnswers(
      reasons: {SleepReason.snoring},
      bedMinute: 23 * 60,
      wakeMinute: 7 * 60,
      watch: WatchAnswer.phoneOnly,
    );

    const consentOnly = OnboardingState(
      step: OnboardingStep.consent,
      consentOnly: true,
    );

    void signedInAs(AuthUser user) =>
        when(() => currentUser()).thenReturn(user);

    blocTest<OnboardingCubit, OnboardingState>(
      'linking the guest at the last step writes the profile again under '
      'its uid and reaches the paywall',
      setUp: () => saved(OnboardingStep.signIn, answered),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        await cubit.signedIn();
      },
      verify: (cubit) {
        final written =
            verify(() => saveProfile(captureAny())).captured.single
                as ProfileAnswer;
        expect(written.uid, 'u1');
        expect(written.profile, answered.profile);
        verify(
          () => reachPaywall((step: OnboardingStep.signIn, answers: answered)),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signing in to another account at the last step leaves its profile '
      'and reaches the paywall',
      setUp: () => saved(OnboardingStep.signIn, answered),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(account);
        await cubit.signedIn();
      },
      verify: (cubit) {
        verifyNever(() => saveProfile(any()));
        verify(
          () => reachPaywall((step: OnboardingStep.signIn, answers: answered)),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signing in to another account at Welcome skips the questions for '
      'the paywall (D8 A)',
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(account);
        await cubit.signedIn();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.welcome),
        const OnboardingState(step: OnboardingStep.welcome, leadingOn: true),
        const OnboardingState(
          step: OnboardingStep.welcome,
          leadingOn: true,
          completing: true,
        ),
        const OnboardingState(step: OnboardingStep.welcome, leadingOn: true),
      ],
      verify: (_) {
        verify(() => storedProfile('account')).called(1);
        verifyNever(() => saveProfile(any()));
        verify(
          () => reachPaywall((
            step: OnboardingStep.welcome,
            answers: const OnboardingAnswers(),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'an account signed in from Welcome that never agreed gets the '
      'consent, and agreeing reaches the paywall without the questions',
      setUp: () => when(() => storedProfile('account'))
          .thenAnswer((_) async => const Ok((consented: false, profile: null))),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(account);
        await cubit.signedIn();
        verifyNever(() => reachPaywall(any()));
        await cubit.agree();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.welcome),
        const OnboardingState(step: OnboardingStep.welcome, leadingOn: true),
        consentOnly,
        consentOnly.copyWith(agreeing: true),
        consentOnly,
        consentOnly.copyWith(completing: true),
        consentOnly,
      ],
      verify: (_) {
        verify(
          () => keep(
            const OnboardingProgress(
              step: OnboardingStep.consent,
              consentOwedBy: 'account',
            ),
          ),
        ).called(1);
        verifyNever(() => saveStep(any()));
        verify(() => recordConsent('account')).called(1);
        verify(
          () => reachPaywall((
            step: OnboardingStep.consent,
            answers: const OnboardingAnswers(),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'an account whose consent cannot be read (offline) goes on to the '
      'paywall',
      setUp: () =>
          when(() => storedProfile('account'))
              .thenAnswer((_) async => const Err(failure)),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(account);
        await cubit.signedIn();
      },
      verify: (cubit) {
        expect(cubit.state.consentOnly, isFalse);
        verify(() => reachPaywall(any())).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'relaunched on the consent alone, there is no way back and agreeing '
      "reaches the paywall without touching the account's profile or "
      'targets',
      setUp: () {
        signedInAs(account);
        when(
          () => storedProfile('account'),
        ).thenAnswer((_) async => const Ok((consented: false, profile: null)));
        when(() => get()).thenAnswer(
          (_) async => const Ok(
            Onboarding(
              progress: OnboardingProgress(
                step: OnboardingStep.consent,
                consentOwedBy: 'account',
              ),
              answers: answered,
            ),
          ),
        );
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        expect(cubit.state.canGoBack, isFalse);
        await cubit.back();
        await cubit.agree();
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.consent);
        verify(() => recordConsent('account')).called(1);
        verify(
          () => reachPaywall((step: OnboardingStep.consent, answers: answered)),
        ).called(1);
        verifyNever(() => saveProfile(any()));
        verifyNever(() => saveTargets(any()));
        verifyNever(() => saveStep(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'signing in to an account that never agreed at the last step gets '
      'the consent before the paywall',
      setUp: () {
        saved(OnboardingStep.signIn, answered);
        when(
          () => storedProfile('account'),
        ).thenAnswer((_) async => const Ok((consented: false, profile: null)));
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(account);
        await cubit.signedIn();
        expect(cubit.state.step, OnboardingStep.consent);
        await cubit.agree();
      },
      verify: (_) => verify(() => reachPaywall(any())).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a guest linked once past Welcome goes on where they are',
      setUp: () => saved(OnboardingStep.factors),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        expect(await cubit.signedIn(), isFalse);
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.factors);
        verifyNever(() => reachPaywall(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'in an account already, the step before sign-in ends the steps without '
      'it',
      setUp: () => saved(OnboardingStep.planSummary, answered),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        await cubit.signedIn();
        await cubit.next();
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.planSummary);
        verify(() => storedProfile('u1')).called(1);
        verify(() => reachPaywall(any())).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'in an account already, the step before sign-in is busy while the '
      'consent is read, and taps then read nothing more',
      setUp: () => saved(OnboardingStep.planSummary, answered),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        await cubit.signedIn();
        final read = Completer<Result<StoredProfile>>();
        when(() => storedProfile('u1')).thenAnswer((_) => read.future);
        final first = cubit.next();
        await pumpEventQueue();
        expect(cubit.state.leadingOn, isTrue);
        await cubit.next();
        read.complete(const Ok((consented: true, profile: null)));
        await first;
        // Ended: busy until the router has left the page.
        expect(cubit.state.leadingOn, isTrue);
        await cubit.next();
      },
      verify: (_) {
        verify(() => storedProfile('u1')).called(1);
        verify(() => reachPaywall(any())).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'in an account already, the steps not ended leave the step before '
      'sign-in to be tapped again',
      setUp: () {
        saved(OnboardingStep.planSummary, answered);
        when(() => reachPaywall(any()))
            .thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        await cubit.signedIn();
        await cubit.next();
        expect(cubit.state.leadingOn, isFalse);
        await cubit.next();
      },
      verify: (_) => verify(() => reachPaywall(any())).called(2),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'in one not verified yet, sign-in still shows',
      setUp: () => saved(OnboardingStep.planSummary, answered),
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(
          const AuthUser(id: 'u1', signInMethods: {SignInMethod.email}),
        );
        await cubit.next();
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.signIn);
        verifyNever(() => reachPaywall(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a guest linked from Welcome made a new account: the questions and '
      'the consent go on',
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        await cubit.signedIn();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.welcome),
        const OnboardingState(step: OnboardingStep.reasons),
      ],
      verify: (_) {
        verifyNever(() => reachPaywall(any()));
        verifyNever(() => saveProfile(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'already in an account at launch, the buttons reach the paywall and '
      'write no profile',
      setUp: () {
        saved(OnboardingStep.signIn, answered);
        signedInAs(linked);
      },
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.signedIn()),
      verify: (_) {
        verifyNever(() => saveProfile(any()));
        verify(() => reachPaywall(any())).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a failure to reach the paywall is shown and can be tried again; the '
      'profile is written once',
      setUp: () {
        saved(OnboardingStep.signIn, answered);
        when(() => reachPaywall(any()))
            .thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        signedInAs(linked);
        await cubit.signedIn();
        when(() => reachPaywall(any())).thenAnswer((_) async => const Ok(null));
        await cubit.signedIn();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.signIn, answers: answered),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
          completing: true,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          failure: failure,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          failure: failure,
          leadingOn: true,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
          completing: true,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
        ),
      ],
      verify: (_) {
        verify(() => saveProfile(any())).called(1);
        verify(() => reachPaywall(any())).called(2);
      },
    );
  });

  group('the consent owed', () {
    const account = AuthUser(id: 'account');
    void owedBy(String uid, [OnboardingStage stage = OnboardingStage.done]) =>
        when(() => get()).thenAnswer(
          (_) async => Ok(
            Onboarding(
              progress: OnboardingProgress(
                step: OnboardingStep.consent,
                stage: stage,
                consentOwedBy: uid,
              ),
            ),
          ),
        );

    blocTest<OnboardingCubit, OnboardingState>(
      'a relaunch for the same uid returns to it, not agreed or unreadable',
      setUp: () {
        owedBy('account');
        final reads = <Result<StoredProfile>>[
          const Ok((consented: false, profile: null)),
          const Err(failure),
        ];
        when(() => storedProfile('account'))
            .thenAnswer((_) async => reads.removeAt(0));
        when(() => currentUser()).thenReturn(account);
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        final second = build();
        await second.load();
        expect(second.state.step, OnboardingStep.consent);
        await second.close();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.consent, consentOnly: true),
      ],
      verify: (_) => verifyNever(() => keep(any())),
    );

    for (final stage in [OnboardingStage.paywall, OnboardingStage.done]) {
      blocTest<OnboardingCubit, OnboardingState>(
        'a relaunch that reads it as given asks nothing and clears it, at '
        'the ${stage.name} stage',
        setUp: () {
          owedBy('account', stage);
          when(() => currentUser()).thenReturn(account);
          when(
            () => storedProfile('account'),
          ).thenAnswer((_) async => const Ok((consented: true, profile: null)));
        },
        build: build,
        act: (cubit) => cubit.load(),
        expect: () => const <OnboardingState>[],
        verify: (_) => verify(
          () => keep(
            OnboardingProgress(step: OnboardingStep.consent, stage: stage),
          ),
        ).called(1),
      );
    }

    for (final (late, name) in <(Result<StoredProfile>?, String)>[
      (const Ok((consented: true, profile: null)), 'given'),
      (const Ok((consented: false, profile: null)), 'not given'),
      (const Err(failure), 'unreadable'),
      (null, 'too late'),
    ]) {
      testWidgets('signed out while it is read, the new guest stays at '
          'sign-in, whatever comes of it: $name', (tester) async {
        owedBy('account');
        when(() => currentUser()).thenReturn(account);
        final read = Completer<Result<StoredProfile>>();
        when(() => storedProfile('account')).thenAnswer((_) => read.future);
        final cubit = build();
        unawaited(cubit.load());
        await tester.pump();
        when(() => currentUser()).thenReturn(user);
        unawaited(cubit.load());
        await tester.pump();
        expect(cubit.state.step, OnboardingStep.signIn);

        if (late != null) read.complete(late);
        await tester.pump(const Duration(seconds: 3));
        expect(cubit.state.step, OnboardingStep.signIn);
        expect(cubit.state.consentOnly, isFalse);
        verifyNever(() => keep(any()));
        unawaited(cubit.close());
      });
    }

    testWidgets('a relaunch waits 3 s for it at most', (tester) async {
      owedBy('account');
      when(() => currentUser()).thenReturn(account);
      when(() => storedProfile('account'))
          .thenAnswer((_) => Completer<Result<StoredProfile>>().future);
      final cubit = build();
      unawaited(cubit.load());
      await tester.pump(const Duration(seconds: 2));
      expect(cubit.state.step, isNull);
      await tester.pump(const Duration(seconds: 1));
      expect(cubit.state.step, OnboardingStep.consent);
      unawaited(cubit.close());
    });

    test(
      'a relaunch that reads it as given but cannot clear it asks',
      () async {
        owedBy('account');
        when(() => currentUser()).thenReturn(account);
        when(
          () => storedProfile('account'),
        ).thenAnswer((_) async => const Ok((consented: true, profile: null)));
        when(() => keep(any())).thenAnswer((_) async => const Err(failure));
        final cubit = build();
        await cubit.load();
        expect(cubit.state.step, OnboardingStep.consent);
        await cubit.close();
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a mark of another uid is ignored',
      setUp: () {
        owedBy('other', OnboardingStage.steps);
        when(() => currentUser()).thenReturn(account);
      },
      build: build,
      act: (cubit) => cubit.load(),
      verify: (cubit) => expect(cubit.state.consentOnly, isFalse),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      "signed out from the step's Account before the paywall, the new guest "
      'starts at Welcome',
      setUp: () {
        owedBy('account', OnboardingStage.steps);
        when(
          () => storedProfile('account'),
        ).thenAnswer((_) async => const Ok((consented: false, profile: null)));
        when(() => currentUser()).thenReturn(account);
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        expect(cubit.state.consentOnly, isTrue);
        when(() => currentUser()).thenReturn(user);
        await cubit.load();
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.welcome);
        expect(cubit.state.consentOnly, isFalse);
        verifyNever(() => keep(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      "signed out from the step's Account past the steps, the new guest is "
      'back on the sign-in step',
      setUp: () {
        owedBy('account', OnboardingStage.paywall);
        when(
          () => storedProfile('account'),
        ).thenAnswer((_) async => const Ok((consented: false, profile: null)));
        when(() => currentUser()).thenReturn(account);
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        expect(cubit.state.consentOnly, isTrue);
        when(() => currentUser()).thenReturn(user);
        await cubit.load();
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.signIn);
        expect(cubit.state.consentOnly, isFalse);
        verifyNever(() => keep(any()));
      },
    );
  });

  group('a guest past the steps', () {
    // Signed out at the paywall, or lapsed: a new guest (u1), routed here.
    const account = AuthUser(id: 'account');
    const linked = AuthUser(id: 'u1');
    const answered = OnboardingAnswers(watch: WatchAnswer.phoneOnly);
    void saved(
      OnboardingStage stage, {
      OnboardingStep step = OnboardingStep.welcome,
      String? consentOwedBy,
    }) => when(() => get()).thenAnswer(
      (_) async => Ok(
        Onboarding(
          progress: OnboardingProgress(
            step: step,
            stage: stage,
            consentOwedBy: consentOwedBy,
          ),
          answers: answered,
        ),
      ),
    );
    void noConsent(String uid) => when(() => storedProfile(uid))
        .thenAnswer((_) async => const Ok((consented: false, profile: null)));

    for (final from in [OnboardingStage.paywall, OnboardingStage.done]) {
      blocTest<OnboardingCubit, OnboardingState>(
        'at the ${from.name} stage opens on the sign-in step and keeps the '
        'stage',
        setUp: () => saved(from),
        build: build,
        act: (cubit) => cubit.load(),
        expect: () => [
          const OnboardingState(step: OnboardingStep.signIn, answers: answered),
        ],
        verify: (cubit) {
          expect(cubit.pastSteps, isTrue);
          verifyNever(() => keep(any()));
          verifyNever(() => saveStep(any()));
        },
      );

      test('at the ${from.name} stage, a new account linked there owes the '
          'consent: kept with the stage across a relaunch, then agreeing '
          'leads on with the stage not lowered', () async {
        saved(from);
        noConsent('u1');
        final first = build();
        await first.load();
        when(() => currentUser()).thenReturn(linked);
        await first.signedIn();
        expect(first.state.step, OnboardingStep.consent);
        expect(first.state.consentOnly, isTrue);
        final owed =
            verify(() => keep(captureAny())).captured.last
                as OnboardingProgress;
        expect(
          owed,
          OnboardingProgress(
            step: OnboardingStep.consent,
            stage: from,
            consentOwedBy: 'u1',
          ),
        );
        verifyNever(() => reachPaywall(any()));
        await first.close();

        // Relaunched: the router brings the account back to the consent.
        when(() => get()).thenAnswer(
          (_) async => Ok(Onboarding(progress: owed, answers: answered)),
        );
        final second = build();
        await second.load();
        expect(second.state.step, OnboardingStep.consent);
        expect(second.state.consentOnly, isTrue);
        expect(second.state.canGoBack, isFalse);
        await second.agree();
        verify(() => recordConsent('u1')).called(1);
        verifyNever(() => reachPaywall(any()));
        verify(
          () => keep(
            OnboardingProgress(step: OnboardingStep.consent, stage: from),
          ),
        ).called(1);
        verifyNever(() => saveProfile(any()));
        await second.close();
      });
    }

    // Created or signed in to here, and GoodNight ended before its link was
    // opened: relaunched, it owes the consent.
    const unverified = AuthUser(id: 'u1', signInMethods: {SignInMethod.email});
    for (final from in [OnboardingStage.paywall, OnboardingStage.done]) {
      blocTest<OnboardingCubit, OnboardingState>(
        'at the ${from.name} stage, an account not verified yet opens on '
        'the sign-in step, held there, its consent not read',
        setUp: () {
          saved(from, consentOwedBy: 'u1');
          when(() => currentUser()).thenReturn(unverified);
        },
        build: build,
        act: (cubit) => cubit.load(),
        expect: () => [
          const OnboardingState(step: OnboardingStep.signIn, answers: answered),
        ],
        verify: (_) {
          expect(consentUnread.value, isTrue);
          verifyNever(() => storedProfile(any()));
          verifyNever(() => keep(any()));
        },
      );

      blocTest<OnboardingCubit, OnboardingState>(
        'at the ${from.name} stage, one verified in the browser meanwhile '
        'goes straight on, though it is told of while loading',
        setUp: () {
          saved(from, consentOwedBy: 'u1');
          when(() => currentUser()).thenReturn(unverified);
        },
        build: build,
        act: (cubit) async {
          when(() => reloadUser()).thenAnswer((_) async {
            when(() => currentUser()).thenReturn(linked);
            expect(await cubit.signedIn(), isFalse);
            return const Ok(linked);
          });
          await cubit.load();
        },
        expect: () => const <OnboardingState>[],
        verify: (_) {
          expect(consentUnread.value, isFalse);
          verify(() => storedProfile('u1')).called(1);
          verify(() => keep(OnboardingProgress(stage: from))).called(1);
        },
      );
    }

    group('an account whose session ends elsewhere while its consent is read, '
        'a new guest in its place', () {
      late OnboardingCubit cubit;
      late Completer<Result<StoredProfile>> read;
      late Future<bool> oldAccount;

      setUp(() async {
        saved(OnboardingStage.paywall);
        read = Completer();
        when(() => storedProfile('account')).thenAnswer((_) => read.future);
        cubit = build();
        await cubit.load();
        when(() => currentUser()).thenReturn(account);
        oldAccount = cubit.signedIn();
        await pumpEventQueue();
        expect(cubit.state.leadingOn, isTrue);
        when(() => currentUser())
            .thenReturn(const AuthUser(id: 'u2', isAnonymous: true));
        await cubit.load();
        clearInteractions(keep);
      });
      tearDown(() => cubit.close());

      test('leaves the guest nothing busy', () {
        expect(cubit.state.leadingOn, isFalse);
      });

      for (final consented in [true, false]) {
        test(
          'its late answer, ${consented ? 'given' : 'owed'}, moves the '
          'guest nowhere, and the next account is asked for its own',
          () async {
            final before = cubit.state;
            read.complete(Ok((consented: consented, profile: null)));
            expect(await oldAccount, isFalse);
            expect(cubit.state, before);
            expect(cubit.state.step, OnboardingStep.signIn);
            expect(consentUnread.value, isTrue);
            verifyNever(() => keep(any()));

            noConsent('next');
            when(() => currentUser()).thenReturn(const AuthUser(id: 'next'));
            expect(await cubit.signedIn(), isFalse);
            expect(cubit.state.step, OnboardingStep.consent);
            expect(cubit.state.consentOnly, isTrue);
            verify(
              () => keep(
                const OnboardingProgress(
                  step: OnboardingStep.consent,
                  stage: OnboardingStage.paywall,
                  consentOwedBy: 'next',
                ),
              ),
            ).called(1);
          },
        );
      }
    });

    test('in the steps an account not verified yet resumes on its step, '
        'unasked', () async {
      saved(OnboardingStage.steps, step: OnboardingStep.tourNight);
      when(() => currentUser()).thenReturn(unverified);
      final cubit = build();
      await cubit.load();
      expect(cubit.state.step, OnboardingStep.tourNight);
      verifyNever(() => reloadUser());
      await cubit.close();
    });

    test('holds the router until the flow has ended; not kept, until it is '
        'tried again', () async {
      saved(OnboardingStage.done);
      final cubit = build();
      await cubit.load();
      expect(consentUnread.value, isTrue);
      when(() => currentUser()).thenReturn(account);
      when(() => keep(any())).thenAnswer((_) async => const Err(failure));
      await cubit.signedIn();
      expect(consentUnread.value, isTrue);
      when(() => keep(any())).thenAnswer((_) async => const Ok(null));
      await cubit.signedIn();
      expect(consentUnread.value, isFalse);
      await cubit.close();
    });

    test('an account whose email waits to be verified is kept as owing the '
        'consent, once, for a relaunch', () async {
      saved(OnboardingStage.done);
      final cubit = build();
      await cubit.load();
      await cubit.accountArrived();
      verifyNever(() => keep(any()));

      when(() => currentUser()).thenReturn(linked);
      await cubit.accountArrived();
      await cubit.accountArrived();
      verify(
        () => keep(
          const OnboardingProgress(
            step: OnboardingStep.signIn,
            stage: OnboardingStage.done,
            consentOwedBy: 'u1',
          ),
        ),
      ).called(1);
      await cubit.close();
    });

    test('in the steps nothing holds: a relaunch is back at sign-in', () async {
      saved(OnboardingStage.steps, step: OnboardingStep.signIn);
      final cubit = build();
      await cubit.load();
      when(() => currentUser()).thenReturn(account);
      await cubit.accountArrived();
      expect(consentUnread.value, isFalse);
      verifyNever(() => keep(any()));
      await cubit.close();
    });

    blocTest<OnboardingCubit, OnboardingState>(
      'done, an existing account with the consent goes straight on, the '
      'stage kept done',
      setUp: () => saved(OnboardingStage.done),
      build: build,
      act: (cubit) async {
        await cubit.load();
        when(() => currentUser()).thenReturn(account);
        await cubit.signedIn();
      },
      expect: () => [
        const OnboardingState(step: OnboardingStep.signIn, answers: answered),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
          completing: true,
        ),
        const OnboardingState(
          step: OnboardingStep.signIn,
          answers: answered,
          leadingOn: true,
        ),
      ],
      verify: (_) {
        verify(() => storedProfile('account')).called(1);
        verifyNever(() => reachPaywall(any()));
        verify(
          () => keep(
            const OnboardingProgress(
              step: OnboardingStep.signIn,
              stage: OnboardingStage.done,
            ),
          ),
        ).called(1);
      },
    );
  });

  group('consent', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'Continue cannot pass it',
      setUp: () => saved(OnboardingStep.consent),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.consent);
        verifyNever(() => recordConsent(any()));
        verifyNever(() => saveStep(any()));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'agreeing records the health data and analytics consent for the user, '
      'then moves on',
      setUp: () => saved(OnboardingStep.consent),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.agree()),
      expect: () => [
        const OnboardingState(step: OnboardingStep.consent),
        const OnboardingState(step: OnboardingStep.consent, agreeing: true),
        const OnboardingState(step: OnboardingStep.consent),
        const OnboardingState(step: OnboardingStep.health),
      ],
      verify: (_) => verify(() => recordConsent('u1')).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'not recorded, the step stays with the failure; agreeing again moves '
      'on',
      setUp: () {
        saved(OnboardingStep.consent);
        when(() => recordConsent(any()))
            .thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.agree();
        expect(cubit.state.step, OnboardingStep.consent);
        expect(cubit.state.agreeFailure, failure);
        when(() => recordConsent(any()))
            .thenAnswer((_) async => const Ok(null));
        await cubit.agree();
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.health);
        expect(cubit.state.agreeFailure, isNull);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'with nobody signed in nothing is recorded and the step stays',
      setUp: () {
        saved(OnboardingStep.consent);
        when(() => currentUser()).thenReturn(null);
      },
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.agree()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.consent);
        expect(cubit.state.agreeFailure, isA<AuthFailure>());
        verifyNever(() => recordConsent(any()));
      },
    );
  });

  group('your sleep so far', () {
    Future<void> answer(OnboardingCubit cubit, int bed, int wake) async {
      await cubit.load();
      await cubit.next(
        answers: cubit.state.answers.copyWith(bedMinute: bed, wakeMinute: wake),
      );
    }

    blocTest<OnboardingCubit, OnboardingState>(
      'the goal is wake minus bed across midnight, saved with the wake',
      setUp: () => saved(OnboardingStep.sleepSoFar),
      build: build,
      act: (cubit) => answer(cubit, 23 * 60 + 30, 7 * 60),
      verify: (cubit) {
        verify(
          () => saveTargets(
            const UserTargets(goalMinutes: 7 * 60 + 30, wakeTime: 7 * 60),
          ),
        ).called(1);
        expect(cubit.state.step, OnboardingStep.watch);
        expect(cubit.state.answers.bedMinute, 23 * 60 + 30);
        expect(cubit.state.answers.wakeMinute, 7 * 60);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a goal under 4 h is held at 4 h',
      setUp: () => saved(OnboardingStep.sleepSoFar),
      build: build,
      act: (cubit) => answer(cubit, 3 * 60, 4 * 60),
      verify: (_) => verify(
        () => saveTargets(
          const UserTargets(goalMinutes: 4 * 60, wakeTime: 4 * 60),
        ),
      ).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a goal over 12 h is held at 12 h',
      setUp: () => saved(OnboardingStep.sleepSoFar),
      build: build,
      act: (cubit) => answer(cubit, 20 * 60, 12 * 60),
      verify: (_) => verify(
        () => saveTargets(
          const UserTargets(goalMinutes: 12 * 60, wakeTime: 12 * 60),
        ),
      ).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'nothing picked saves the wheels\' start, 23:00 to 07:00',
      setUp: () => saved(OnboardingStep.sleepSoFar),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) {
        verify(() => saveTargets(defaultTargets)).called(1);
        expect(cubit.state.answers.bedMinute, 23 * 60);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'targets not saved, the flow still moves on',
      setUp: () {
        saved(OnboardingStep.sleepSoFar);
        when(() => saveTargets(any()))
            .thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) => answer(cubit, 23 * 60, 7 * 60),
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.watch),
    );
  });

  group('health', () {
    const averages = HealthAverages(
      bedMinute: 23 * 60 + 30,
      wakeMinute: 7 * 60,
      sourceName: 'Apple Watch',
      watchFound: false,
      recent: [],
      nights: 3,
      asleepMinutes: 420,
    );
    const watched = HealthAverages(
      bedMinute: 23 * 60 + 30,
      wakeMinute: 7 * 60,
      sourceName: 'Apple Watch',
      watchFound: true,
      recent: [],
      nights: 3,
      asleepMinutes: 420,
    );

    void found(HealthAverages? averages) =>
        when(() => healthAverages(any())).thenAnswer((_) async => Ok(averages));

    blocTest<OnboardingCubit, OnboardingState>(
      'waits for Health to connect and import, then reads its usual night '
      'for Your sleep so far',
      setUp: () {
        saved(OnboardingStep.health);
        found(averages);
      },
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.connectHealth()),
      expect: () => [
        const OnboardingState(step: OnboardingStep.health),
        const OnboardingState(
          step: OnboardingStep.health,
          connectingHealth: true,
        ),
        const OnboardingState(step: OnboardingStep.health, health: averages),
        const OnboardingState(
          step: OnboardingStep.sleepSoFar,
          health: averages,
        ),
      ],
      verify: (_) => verifyInOrder([
        () => connectHealth(any()),
        () => healthAverages(any()),
      ]),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a watch among Health\'s nights answers the Watch step, which is left '
      'out',
      setUp: () {
        saved(OnboardingStep.health);
        found(watched);
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.connectHealth();
        expect(cubit.state.answers.watchFound, isTrue);
        expect(cubit.state.steps, isNot(contains(OnboardingStep.watch)));
        await cubit.next(
          answers: cubit.state.answers.copyWith(
            bedMinute: watched.bedMinute,
            wakeMinute: watched.wakeMinute,
          ),
        );
      },
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.tourNight);
        expect(cubit.state.answers.wearable, isTrue);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'Health without a watch leaves the Watch step to ask',
      setUp: () {
        saved(OnboardingStep.health, const OnboardingAnswers(watchFound: true));
        found(averages);
      },
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.connectHealth()),
      verify: (cubit) {
        expect(cubit.state.answers.watchFound, isFalse);
        expect(cubit.state.steps, contains(OnboardingStep.watch));
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'no nights in Health: Your sleep so far asks the wheels',
      setUp: () => saved(OnboardingStep.health),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.connectHealth()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.sleepSoFar);
        expect(cubit.state.health, isNull);
        expect(cubit.state.answers.watchFound, isFalse);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'refused or failing to connect, Health is still read and the wheels '
      'follow without its nights',
      setUp: () {
        saved(OnboardingStep.health);
        when(() => connectHealth(any()))
            .thenAnswer((_) async => const Err(PermissionFailure('refused')));
        when(() => healthAverages(any()))
            .thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.connectHealth()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.sleepSoFar);
        expect(cubit.state.health, isNull);
        expect(cubit.state.connectingHealth, isFalse);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a second tap while connecting asks once',
      setUp: () => saved(OnboardingStep.health),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await Future.wait([cubit.connectHealth(), cubit.connectHealth()]);
      },
      verify: (_) => verify(() => connectHealth(any())).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'resumed on Your sleep so far, Health\'s usual night is read again',
      setUp: () {
        saved(OnboardingStep.sleepSoFar);
        found(averages);
      },
      build: build,
      act: (cubit) => cubit.load(),
      expect: () => [
        const OnboardingState(
          step: OnboardingStep.sleepSoFar,
          health: averages,
        ),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'Looks right saves Health\'s times as the targets',
      setUp: () {
        saved(OnboardingStep.health);
        found(averages);
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.connectHealth();
        await cubit.next(
          answers: cubit.state.answers.copyWith(
            bedMinute: averages.bedMinute,
            wakeMinute: averages.wakeMinute,
          ),
        );
      },
      verify: (cubit) {
        verify(
          () => saveTargets(
            const UserTargets(goalMinutes: 7 * 60 + 30, wakeTime: 7 * 60),
          ),
        ).called(1);
        expect(cubit.state.step, OnboardingStep.watch);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'edited times are saved with the goal held to 4-12 h',
      setUp: () {
        saved(OnboardingStep.health);
        found(averages);
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.connectHealth();
        await cubit.next(
          answers: cubit.state.answers.copyWith(
            bedMinute: 20 * 60,
            wakeMinute: 12 * 60,
          ),
        );
      },
      verify: (cubit) {
        verify(
          () => saveTargets(
            const UserTargets(goalMinutes: 12 * 60, wakeTime: 12 * 60),
          ),
        ).called(1);
        expect(cubit.state.answers.bedMinute, 20 * 60);
      },
    );
  });

  group('the profile', () {
    const asked = OnboardingAnswers(
      reasons: {SleepReason.snoring},
      factors: {SleepFactor.partner},
      sex: SexAnswer.female,
      birthYear: 1990,
      bedMinute: 23 * 60,
      wakeMinute: 6 * 60 + 30,
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'waits for the watch question, then is saved whole',
      setUp: () => saved(OnboardingStep.sleepSoFar, asked),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next(answers: asked);
        verifyNever(() => saveProfile(any()));
        await cubit.next(
          answers: cubit.state.answers.copyWith(watch: WatchAnswer.appleWatch),
        );
      },
      verify: (_) => verify(
        () => saveProfile((
          uid: 'u1',
          profile: const Profile(
            sleepGoalMinutes: 7 * 60 + 30,
            bedMinute: 23 * 60,
            wakeMinute: 6 * 60 + 30,
            reasons: {SleepReason.snoring},
            factors: {SleepFactor.partner},
            wearable: true,
            sex: Sex.female,
            birthYear: 1990,
          ),
        )),
      ).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'sex and age not said are left out; just the phone is no wearable',
      setUp: () => saved(
        OnboardingStep.watch,
        asked.copyWith(sex: SexAnswer.notSaid, birthYear: () => null),
      ),
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next(
          answers: cubit.state.answers.copyWith(watch: WatchAnswer.phoneOnly),
        );
      },
      verify: (_) => verify(
        () => saveProfile((
          uid: 'u1',
          profile: const Profile(
            sleepGoalMinutes: 7 * 60 + 30,
            bedMinute: 23 * 60,
            wakeMinute: 6 * 60 + 30,
            reasons: {SleepReason.snoring},
            factors: {SleepFactor.partner},
            wearable: false,
          ),
        )),
      ).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'a watch found in Health answers it: saved on leaving Your sleep so far',
      setUp: () => saved(
        OnboardingStep.sleepSoFar,
        const OnboardingAnswers(watchFound: true),
      ),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.next()),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.tourNight);
        final saved =
            verify(() => saveProfile(captureAny())).captured.single
                as ProfileAnswer;
        expect(saved.profile.wearable, isTrue);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'not saved, the flow still moves on',
      setUp: () {
        saved(OnboardingStep.watch, asked);
        when(() => saveProfile(any()))
            .thenAnswer((_) async => const Err(failure));
      },
      build: build,
      act: (cubit) async {
        await cubit.load();
        await cubit.next(
          answers: cubit.state.answers.copyWith(watch: WatchAnswer.other),
        );
      },
      verify: (cubit) => expect(cubit.state.step, OnboardingStep.tourNight),
    );
  });

  group('age', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'kept as the birth year and kept with the next step',
      setUp: () => saved(OnboardingStep.age),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.answerAge(36)),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.consent);
        verify(
          () => saveStep((
            step: OnboardingStep.consent,
            answers: const OnboardingAnswers(birthYear: 1990),
          )),
        ).called(1);
      },
    );

    blocTest<OnboardingCubit, OnboardingState>(
      '"Prefer not to say" clears an age given before',
      setUp: () =>
          saved(OnboardingStep.age, const OnboardingAnswers(birthYear: 1990)),
      build: build,
      act: (cubit) => cubit.load().then((_) => cubit.answerAge(null)),
      verify: (cubit) {
        expect(cubit.state.step, OnboardingStep.consent);
        expect(cubit.state.answers.birthYear, isNull);
      },
    );

    test('the wheel resumes on the age answered, or starts at 31', () async {
      saved(OnboardingStep.age, const OnboardingAnswers(birthYear: 1990));
      final cubit = build();
      await cubit.load();
      expect(cubit.shownAge, 36);
      await cubit.close();
      saved(OnboardingStep.age);
      final fresh = build();
      await fresh.load();
      expect(fresh.shownAge, 31);
      await fresh.close();
    });
  });

  blocTest<OnboardingCubit, OnboardingState>(
    'the questions\' answers are kept with each step and resumed',
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.next();
      await cubit.next(
        answers: cubit.state.answers.copyWith(
          reasons: {SleepReason.wakingRested},
        ),
      );
      await cubit.next(
        answers: cubit.state.answers.copyWith(factors: {SleepFactor.noise}),
      );
      await cubit.next(
        answers: cubit.state.answers.copyWith(sex: SexAnswer.notSaid),
      );
    },
    verify: (cubit) {
      const kept = OnboardingAnswers(
        reasons: {SleepReason.wakingRested},
        factors: {SleepFactor.noise},
        sex: SexAnswer.notSaid,
      );
      expect(cubit.state.step, OnboardingStep.age);
      verify(() => saveStep((step: OnboardingStep.age, answers: kept)))
          .called(1);
    },
  );
}
