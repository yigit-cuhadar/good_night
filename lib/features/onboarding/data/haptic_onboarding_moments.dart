import 'dart:async';

import '../../haptics/domain/haptic_moments.dart';
import '../../haptics/presentation/haptics.dart';
import '../domain/onboarding_moments.dart';

/// Plays onboarding's moments as the app's haptics (H9 B), so Settings'
/// Haptics switch silences them too.
class HapticOnboardingMoments implements OnboardingMoments {
  const HapticOnboardingMoments(this._haptics);

  final Haptics _haptics;

  /// The haptic each moment plays (design/decisions.md, Onboarding
  /// haptics).
  static HapticMoment hapticOf(OnboardingMoment moment) => switch (moment) {
    OnboardingMoment.phoneRing => const PhoneRing(),
    OnboardingMoment.soundLands => const SoundLands(),
    OnboardingMoment.hardRing => const HardRing(),
    OnboardingMoment.dawnCurtain => const DawnOpens(),
    OnboardingMoment.puffWakes => const PuffWakes(),
    OnboardingMoment.selectionTick => const SelectionTick(),
    OnboardingMoment.planRow => const PlanRow(),
    OnboardingMoment.summaryOpens => const SummaryOpens(),
    OnboardingMoment.askPanel => const AskSlidesUp(),
    OnboardingMoment.trialNight => const TrialNightLights(),
  };

  @override
  void play(OnboardingMoment moment) =>
      unawaited(_haptics.play(hapticOf(moment)));
}
