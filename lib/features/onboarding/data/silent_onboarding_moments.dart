import '../domain/onboarding_moments.dart';

/// Plays nothing, until `forge_haptics` plays the moments.
class SilentOnboardingMoments implements OnboardingMoments {
  const SilentOnboardingMoments();

  @override
  void play(OnboardingMoment moment) {}
}
