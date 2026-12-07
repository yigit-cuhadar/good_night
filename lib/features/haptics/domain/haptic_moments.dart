import 'package:forge_core/forge_core.dart';

/// The moments the app plays a haptic at: the haptic map (H9 B, with H4′ A,
/// `design/decisions.md` › Onboarding haptics) and the selection ticks.
/// Every other moment is silent. How each one feels is `Haptics.play`'s.
sealed class HapticMoment extends Equatable {
  const HapticMoment();

  @override
  List<Object> get props => [];
}

/// A wheel's row, a chip, a mood slider stop (H6 B, M2 A).
final class SelectionTick extends HapticMoment {
  const SelectionTick();
}

/// A ring leaving the phone in the night tour (H2 A).
final class PhoneRing extends HapticMoment {
  const PhoneRing();
}

/// A sound landing on the night tour's timeline (H2 A).
final class SoundLands extends HapticMoment {
  const SoundLands();
}

/// Smart wake's "what if" ring at 07:00 in a deep valley (H3 B).
final class HardRing extends HapticMoment {
  const HardRing();
}

/// Smart wake's dawn curtain opening, 1.7 s (H3 B).
final class DawnOpens extends HapticMoment {
  const DawnOpens();
}

/// Puff waking in light sleep in Smart wake (H3 B).
final class PuffWakes extends HapticMoment {
  const PuffWakes();
}

/// The listening demo's level crossing 60 dB ([LoudTickGate], H4′ A).
final class LoudTick extends HapticMoment {
  const LoudTick();
}

/// An orb landing in the sounds ring, as strong as its [volume] (H5 C).
final class OrbLands extends HapticMoment {
  const OrbLands(this.volume);

  /// 0 to 1.
  final double volume;

  @override
  List<Object> get props => [volume];
}

/// One step of pinching an orb to [volume]; each replaces the last (H5 C).
final class PinchStep extends HapticMoment {
  const PinchStep(this.volume);

  /// 0 to 1.
  final double volume;

  @override
  List<Object> get props => [volume];
}

/// An orb dragged out of the ring (H5 C).
final class OrbLeaves extends HapticMoment {
  const OrbLeaves();
}

/// Building the plan: [row] (0 to 2) is confirmed, and the wave rising to
/// the next row follows it, except after the last (H7 C).
final class PlanRow extends HapticMoment {
  const PlanRow(this.row) : assert(row >= 0 && row < rows);

  static const rows = 3;

  final int row;

  @override
  List<Object> get props => [row];
}

/// The plan summary opening (H7 C).
final class SummaryOpens extends HapticMoment {
  const SummaryOpens();
}

/// A consent or permission ask sliding up (H8 B).
final class AskSlidesUp extends HapticMoment {
  const AskSlidesUp();
}
