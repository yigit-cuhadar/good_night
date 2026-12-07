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

  /// The plan summary opening (H7).
  summaryOpens,

  /// An ask panel sliding up (H8).
  askPanel,
}

/// Plays onboarding's moments.
abstract interface class OnboardingMoments {
  void play(OnboardingMoment moment);

  /// Building the plan: its [row] (0 to 2) is confirmed, and the wave
  /// rising to the next row follows, except after the last (H7).
  void planRow(int row);
}
