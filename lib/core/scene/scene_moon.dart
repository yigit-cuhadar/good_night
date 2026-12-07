import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';

/// How the moon looks in a scene: the lit fraction of its disc and the
/// side its lit limb is on.
class SceneMoon extends Equatable {
  const SceneMoon({required this.lit, required this.litOnRight});

  /// [phase]'s moon, never thinner than [thinnest], so there is always a
  /// crescent to see, even at new moon.
  SceneMoon.of(MoonPhase phase)
    : lit = phase.illumination < thinnest ? thinnest : phase.illumination,
      litOnRight = phase.litOnRight;

  /// The thinnest crescent drawn, about two days either side of new moon.
  static const thinnest = .12;

  final double lit;
  final bool litOnRight;

  @override
  List<Object?> get props => [lit, litOnRight];
}
