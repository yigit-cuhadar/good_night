import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_events.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements OnboardingRepository {}

class _MockEvents extends Mock implements OnboardingEvents {}

class _MockPending extends Mock implements PendingProfileRepository {}

class _MockProfiles extends Mock implements ProfileRepository {}

void main() {
  late _MockRepository repository;
  late _MockEvents events;
  const answers = OnboardingAnswers(reasons: {SleepReason.snoring});
  const failure = UnknownFailure('disk');

  setUpAll(() {
    registerFallbackValue(const Onboarding());
    registerFallbackValue((Onboarding kept) => kept);
  });

  setUp(() {
    repository = _MockRepository();
    events = _MockEvents();
    when(() => repository.save(any())).thenAnswer((_) async => const Ok(null));
    // The one step told apart, for the tests below to set and check.
    when(() => repository.update(any())).thenAnswer((call) async {
      final change =
          call.positionalArguments.single as Onboarding Function(Onboarding);
      return switch (await repository.get()) {
        Ok(:final value) => repository.save(change(value)),
        Err(:final failure) => Err(failure),
      };
    });
    when(() => events.onboardingComplete()).thenAnswer((_) async {});
  });

  test('reaching the paywall keeps the step, and the given answers over a row '
      'that cannot be read', () async {
    when(() => repository.get()).thenAnswer((_) async => const Err(failure));
    final result = await ReachOnboardingPaywall(repository)((
      step: OnboardingStep.welcome,
      answers: answers,
    ));
    expect(result.isOk, isTrue);
    verify(
      () => repository.save(
        const Onboarding(
          progress: OnboardingProgress(stage: OnboardingStage.paywall),
          answers: answers,
        ),
      ),
    ).called(1);
  });

  group('keeping a step', () {
    const at = (step: OnboardingStep.planSummary, answers: answers);

    Future<Onboarding> keptOver(Result<Onboarding> before) async {
      when(() => repository.get()).thenAnswer((_) async => before);
      expect((await SaveOnboardingStep(repository)(at)).isOk, isTrue);
      return verify(() => repository.save(captureAny())).captured.single
          as Onboarding;
    }

    for (final stage in [OnboardingStage.paywall, OnboardingStage.done]) {
      test('keeps the ${stage.name} stage and the consent owed', () async {
        expect(
          await keptOver(
            Ok(
              Onboarding(
                progress: OnboardingProgress(
                  step: OnboardingStep.signIn,
                  stage: stage,
                  consentOwedBy: 'account',
                ),
              ),
            ),
          ),
          Onboarding(
            progress: OnboardingProgress(
              step: at.step,
              stage: stage,
              consentOwedBy: 'account',
            ),
            answers: answers,
          ),
        );
      });
    }

    test('in the steps drops a mark an account left, which would start the '
        'next guest over at each launch', () async {
      expect(
        await keptOver(
          const Ok(
            Onboarding(progress: OnboardingProgress(consentOwedBy: 'account')),
          ),
        ),
        Onboarding(
          progress: OnboardingProgress(step: at.step),
          answers: answers,
        ),
      );
    });

    test('replaces a row that cannot be read', () async {
      expect(
        await keptOver(const Err(failure)),
        Onboarding(
          progress: OnboardingProgress(step: at.step),
          answers: answers,
        ),
      );
    });
  });

  test('keeping where the flow stands leaves the answers as kept', () async {
    const progress = OnboardingProgress(
      step: OnboardingStep.signIn,
      stage: OnboardingStage.done,
    );
    when(() => repository.get())
        .thenAnswer((_) async => const Ok(Onboarding(answers: answers)));
    expect((await KeepOnboarding(repository)(progress)).isOk, isTrue);
    verify(
      () => repository.save(
        const Onboarding(progress: progress, answers: answers),
      ),
    ).called(1);
  });

  test("restoring takes the profile's answers and keeps the progress and a "
      'watch answer that agrees', () async {
    const progress = OnboardingProgress(stage: OnboardingStage.paywall);
    when(() => repository.get()).thenAnswer(
      (_) async => const Ok(
        Onboarding(
          progress: progress,
          answers: OnboardingAnswers(watch: WatchAnswer.appleWatch),
        ),
      ),
    );
    const profile = Profile(
      sleepGoalMinutes: 480,
      bedMinute: 23 * 60,
      wakeMinute: 7 * 60,
      reasons: {SleepReason.snoring},
      factors: {SleepFactor.stress},
      wearable: true,
      birthYear: 1990,
    );

    expect((await RestoreOnboardingAnswers(repository)(profile)).isOk, isTrue);
    verify(
      () => repository.save(
        const Onboarding(
          progress: progress,
          answers: OnboardingAnswers(
            reasons: {SleepReason.snoring},
            factors: {SleepFactor.stress},
            sex: SexAnswer.notSaid,
            birthYear: 1990,
            bedMinute: 23 * 60,
            wakeMinute: 7 * 60,
            watch: WatchAnswer.appleWatch,
          ),
        ),
      ),
    ).called(1);
    expect(
      const OnboardingAnswers(watchFound: true).restoring(profile).profile,
      profile,
    );
    expect(
      const OnboardingAnswers(watch: WatchAnswer.appleWatch)
          .restoring(_unworn(profile))
          .watch,
      WatchAnswer.phoneOnly,
    );
  });

  test('passing the trial step keeps it, and the rest as kept', () async {
    const kept = OnboardingProgress(
      step: OnboardingStep.signIn,
      stage: OnboardingStage.paywall,
      consentOwedBy: 'account',
    );
    when(() => repository.get()).thenAnswer(
      (_) async => const Ok(Onboarding(progress: kept, answers: answers)),
    );
    expect((await MarkTrialStepSeen(repository)()).isOk, isTrue);
    verify(
      () => repository.save(
        const Onboarding(
          progress: OnboardingProgress(
            step: OnboardingStep.signIn,
            stage: OnboardingStage.paywall,
            consentOwedBy: 'account',
            trialStepSeen: true,
          ),
          answers: answers,
        ),
      ),
    ).called(1);
  });

  test('passing the trial step saves nothing when the read fails', () async {
    when(() => repository.get()).thenAnswer((_) async => const Err(failure));
    expect((await MarkTrialStepSeen(repository)()).isOk, isFalse);
    verifyNever(() => repository.save(any()));
  });

  test('completing keeps what was kept and marks it done', () async {
    when(() => repository.get()).thenAnswer(
      (_) async => const Ok(
        Onboarding(
          progress: OnboardingProgress(
            step: OnboardingStep.signIn,
            stage: OnboardingStage.paywall,
          ),
          answers: answers,
        ),
      ),
    );
    expect((await CompleteOnboarding(repository, events)()).isOk, isTrue);
    verify(
      () => repository.save(
        const Onboarding(
          progress: OnboardingProgress(
            step: OnboardingStep.signIn,
            stage: OnboardingStage.done,
          ),
          answers: answers,
        ),
      ),
    ).called(1);
    verify(() => events.onboardingComplete()).called(1);
  });

  test('completing fails, saving nothing, when the read fails', () async {
    when(() => repository.get()).thenAnswer((_) async => const Err(failure));
    expect(
      (await CompleteOnboarding(repository, events)()).failureOrNull,
      failure,
    );
    verifyNever(() => repository.save(any()));
    verifyNever(() => events.onboardingComplete());
  });

  test('completing logs nothing when the save fails', () async {
    when(() => repository.get()).thenAnswer(
      (_) async => const Ok(
        Onboarding(
          progress: OnboardingProgress(stage: OnboardingStage.paywall),
        ),
      ),
    );
    when(() => repository.save(any()))
        .thenAnswer((_) async => const Err(failure));
    expect(
      (await CompleteOnboarding(repository, events)()).failureOrNull,
      failure,
    );
    verifyNever(() => events.onboardingComplete());
  });

  test('completing again, when it was done already, logs nothing', () async {
    when(() => repository.get()).thenAnswer(
      (_) async => const Ok(
        Onboarding(progress: OnboardingProgress(stage: OnboardingStage.done)),
      ),
    );
    expect((await CompleteOnboarding(repository, events)()).isOk, isTrue);
    verifyNever(() => events.onboardingComplete());
  });
  group('RetryProfile', () {
    late _MockPending pending;
    late _MockProfiles profiles;
    const answered = OnboardingAnswers(
      reasons: {SleepReason.snoring},
      bedMinute: 23 * 60,
      wakeMinute: 7 * 60,
      watch: WatchAnswer.phoneOnly,
    );

    setUpAll(() => registerFallbackValue(answered.profile!));

    setUp(() {
      pending = _MockPending();
      profiles = _MockProfiles();
      when(() => pending.get()).thenAnswer((_) async => const Ok('u1'));
      when(() => pending.clear()).thenAnswer((_) async => const Ok(null));
      when(() => repository.get())
          .thenAnswer((_) async => const Ok(Onboarding(answers: answered)));
      when(() => profiles.saveProfile(any(), any()))
          .thenAnswer((_) async => const Ok(null));
    });

    Future<Result<bool>> retry(String uid) =>
        RetryProfile(pending, repository, profiles)(uid);

    test('nothing due writes nothing', () async {
      when(() => pending.get()).thenAnswer((_) async => const Ok(null));

      expect((await retry('u1')).valueOrNull, isFalse);
      verifyNever(() => profiles.saveProfile(any(), any()));
      verifyNever(() => pending.clear());
    });

    test("writes the device's answers for the user, then unmarks it", () async {
      expect((await retry('u1')).valueOrNull, isTrue);
      verifyInOrder([
        () => profiles.saveProfile('u1', answered.profile!),
        () => pending.clear(),
      ]);
    });

    test('a failed write stays due for the next run', () async {
      const offline = NetworkFailure('offline');
      when(() => profiles.saveProfile(any(), any()))
          .thenAnswer((_) async => const Err(offline));

      expect((await retry('u1')).failureOrNull, offline);
      verifyNever(() => pending.clear());
    });

    test('runs again after a success without harm: nothing is due', () async {
      await retry('u1');
      when(() => pending.get()).thenAnswer((_) async => const Ok(null));

      expect((await retry('u1')).valueOrNull, isFalse);
      verify(() => profiles.saveProfile(any(), any())).called(1);
    });

    test("another account's sign-in drops the guest's write", () async {
      expect((await retry('u2')).valueOrNull, isFalse);
      verifyNever(() => profiles.saveProfile(any(), any()));
      verify(() => pending.clear()).called(1);
    });

    test('answers that make no profile drop the write', () async {
      when(() => repository.get()).thenAnswer(
        (_) async => const Ok(
          Onboarding(answers: OnboardingAnswers(bedMinute: 23 * 60)),
        ),
      );

      expect((await retry('u1')).valueOrNull, isFalse);
      verifyNever(() => profiles.saveProfile(any(), any()));
      verify(() => pending.clear()).called(1);
    });

    test('unreadable answers keep it due', () async {
      when(() => repository.get()).thenAnswer((_) async => const Err(failure));

      expect((await retry('u1')).failureOrNull, failure);
      verifyNever(() => profiles.saveProfile(any(), any()));
      verifyNever(() => pending.clear());
    });

    test('an unreadable mark writes nothing', () async {
      when(() => pending.get()).thenAnswer((_) async => const Err(failure));

      expect((await retry('u1')).failureOrNull, failure);
      verifyNever(() => profiles.saveProfile(any(), any()));
    });
  });
}

Profile _unworn(Profile p) => Profile(
  sleepGoalMinutes: p.sleepGoalMinutes,
  bedMinute: p.bedMinute,
  wakeMinute: p.wakeMinute,
  reasons: p.reasons,
  factors: p.factors,
  wearable: false,
  birthYear: p.birthYear,
);
