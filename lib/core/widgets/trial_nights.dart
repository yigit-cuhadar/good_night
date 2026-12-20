import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The trial step's nights (design/canvas/night_sounds_trial_picks.html ›
/// TR A): a row of [nights] moons that light one by one from the start as
/// [lit] goes from 0 to [nights], moon i lighting while [lit] goes from i
/// to i + 1. Under them, [first] under the first moon, a bell with [bell]
/// under the night before the last, which rings as its moon lights, and
/// [last] under the last. The moons shrink to fit a long trial.
class TrialNights extends StatelessWidget {
  const TrialNights({
    super.key,
    required this.nights,
    required this.lit,
    required this.first,
    required this.bell,
    required this.last,
  }) : assert(nights > 1);

  final int nights;
  final double lit;
  final String first;
  final String bell;
  final String last;

  static const _moon = 34.0;

  /// The least room between two moons, in moons.
  static const _gap = .3;

  /// How far moon [i] is lit, 0 to 1.
  double _litOf(int i) => (lit - i).clamp(0, 1).toDouble();

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final label = GnType.label.copyWith(color: gn.inkMuted);
    final bellNight = nights - 2;
    final bellLabel = _BellLabel(
      label: bellNight == 0 ? first : bell,
      ring: _litOf(bellNight),
      style: label.copyWith(color: gn.onAccentSoft),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final size = math.min(
              _moon,
              constraints.maxWidth / (nights + _gap * (nights - 1)),
            );
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < nights; i++)
                  _Moon(size: size, lit: _litOf(i)),
              ],
            );
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (bellNight == 0) bellLabel else Text(first, style: label),
            if (bellNight > 0)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: GnSpace.xl),
                child: bellLabel,
              ),
            Text(last, style: label),
          ],
        ),
      ],
    );
  }
}

class _Moon extends StatelessWidget {
  const _Moon({required this.size, required this.lit});

  final double size;
  final double lit;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color.lerp(gn.line, gn.onAccentSoft, lit),
        boxShadow: [
          if (lit > 0)
            BoxShadow(
              color: gn.onAccentSoft.withValues(alpha: .47 * lit),
              blurRadius: 14,
            ),
        ],
      ),
    );
  }
}

/// The bell and its night; the bell swings and settles as [ring] goes
/// from 0 to 1.
class _BellLabel extends StatelessWidget {
  const _BellLabel({
    required this.label,
    required this.ring,
    required this.style,
  });

  final String label;
  final double ring;
  final TextStyle style;

  /// Three swings, fading out.
  double get _angle => .4 * math.sin(ring * 6 * math.pi) * (1 - ring);

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: GnSpace.xs,
    children: [
      Transform.rotate(
        angle: _angle,
        alignment: Alignment.topCenter,
        child: GnIcon(GnIcons.bell, size: 14, color: style.color),
      ),
      Text(label, style: style),
    ],
  );
}
