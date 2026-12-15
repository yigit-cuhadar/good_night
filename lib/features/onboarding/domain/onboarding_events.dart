/// Onboarding's analytics event, which the admin panel's Dashboard counts
/// (`spec/admin-panel.md`).
abstract interface class OnboardingEvents {
  /// `onboarding_complete`.
  Future<void> onboardingComplete();
}
