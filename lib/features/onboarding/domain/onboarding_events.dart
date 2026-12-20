/// Onboarding's analytics events (`spec/analytics.md`); the admin
/// panel's Dashboard counts `onboarding_complete`.
abstract interface class OnboardingEvents {
  /// `onboarding_complete`.
  Future<void> onboardingComplete();

  /// `onboarding_step` for the trial step before the paywall.
  Future<void> onboardingTrialStep();
}
