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

/// Marks onboarding done, with the answers it ended on.
class CompleteOnboarding implements UseCase<void, OnboardingAt> {
  const CompleteOnboarding(this._repository);
  final OnboardingRepository _repository;

  @override
  Future<Result<void>> call(OnboardingAt params) => _repository.save(
    Onboarding(
      progress: OnboardingProgress(step: params.step, done: true),
      answers: params.answers,
    ),
  );
}
