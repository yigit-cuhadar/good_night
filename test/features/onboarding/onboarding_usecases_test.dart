import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements OnboardingRepository {}

void main() {
  late _MockRepository repository;
  const answers = OnboardingAnswers(reasons: {SleepReason.snoring});
  const failure = UnknownFailure('disk');

  setUpAll(() => registerFallbackValue(const Onboarding()));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.save(any())).thenAnswer((_) async => const Ok(null));
  });

  test('reaching the paywall keeps the step and answers', () async {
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
    expect((await CompleteOnboarding(repository)()).isOk, isTrue);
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
  });

  test('completing fails, saving nothing, when the read fails', () async {
    when(() => repository.get()).thenAnswer((_) async => const Err(failure));
    expect((await CompleteOnboarding(repository)()).failureOrNull, failure);
    verifyNever(() => repository.save(any()));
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
