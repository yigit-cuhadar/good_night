/// Onboarding's analytics event, which the admin panel's Dashboard counts
/// (`spec/analytics.md`).
abstract interface class OnboardingEvents {
  /// `onboarding_complete`.
  Future<void> onboardingComplete();
}
