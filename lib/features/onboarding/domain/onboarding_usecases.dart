import 'package:forge_core/forge_core.dart';

import 'onboarding.dart';
import 'onboarding_repository.dart';

typedef OnboardingAt = ({OnboardingStep step, OnboardingAnswers answers});

class GetOnboarding implements UseCase<Onboarding, NoParams> {
  const GetOnboarding(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<Onboarding>> call([NoParams params = const NoParams()]) =>
      _repository.get();
}

class WatchOnboarding {
  const WatchOnboarding(this._repository);
  final OnboardingRepository _repository;

  Stream<Onboarding> call() => _repository.watch();
}

/// Keeps the step reached and the answers so far, to resume there.
class SaveOnboardingStep implements UseCase<void, OnboardingAt> {
  const SaveOnboardingStep(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) => _repository.save(
    Onboarding(
      progress: OnboardingProgress(step: params.step),
      answers: params.answers,
    ),
  );
}

/// Ends the steps after sign-in: the paywall comes next, also after a
/// relaunch.
class ReachOnboardingPaywall implements UseCase<void, OnboardingAt> {
  const ReachOnboardingPaywall(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) => _repository.save(
    Onboarding(
      progress: OnboardingProgress(
        step: params.step,
        stage: OnboardingStage.paywall,
      ),
      answers: params.answers,
    ),
  );
}

/// Marks onboarding done once the paywall is passed, keeping its step and
/// answers.
class CompleteOnboarding implements UseCase<void, NoParams> {
  const CompleteOnboarding(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final read = await _repository.get();
    if (read case Err(:final failure)) return Err(failure);
    final kept = read.valueOrNull!;
    return _repository.save(
      Onboarding(
        progress: OnboardingProgress(
          step: kept.progress.step,
          stage: OnboardingStage.done,
        ),
        answers: kept.answers,
      ),
    );
  }
}
