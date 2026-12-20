/// The moments of onboarding felt as haptics (Studio › Onboarding
/// haptics, H9 B); every other step is silent.
enum OnboardingMoment {
  /// A ring from the phone by the pillow (H2).
  phoneRing,

  /// A sound landing on the night's timeline (H2).
  soundLands,

  /// The hard ring at the set time, deep in a valley (H3).
  hardRing,

  /// The dawn curtain opening (H3).
  dawnCurtain,

  /// Puff waking in light sleep (H3).
  puffWakes,

  /// A wheel or a chip picking a value (H6).
  selectionTick,

  /// A line of Building your plan ticked (P2 A).
  planRow,

  /// The plan summary opening (H7).
  summaryOpens,

  /// An ask panel sliding up (H8).
  askPanel,

  /// A moon of the trial step lighting (TR A).
  trialNight,
}

/// Plays onboarding's moments.
abstract interface class OnboardingMoments {
  void play(OnboardingMoment moment);
}
