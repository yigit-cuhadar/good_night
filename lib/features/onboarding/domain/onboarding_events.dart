/// Onboarding's analytics event, which the admin panel's Dashboard counts
/// (SPEC › Feature notes › Admin panel).
abstract interface class OnboardingEvents {
  /// `onboarding_complete`.
  Future<void> onboardingComplete();
}
