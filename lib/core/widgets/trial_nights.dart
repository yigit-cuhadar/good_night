import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The trial step's nights (design/canvas/night_sounds_trial_picks.html ›
/// TR A): a row of [nights] moons that light one by one from the start as
/// [lit] goes from 0 to [nights], moon i lighting while [lit] goes from i
/// to i + 1. Under them, [first] under the first moon, the [bell] with its
/// label ending under its moon, which rings as that moon lights, and
/// [last] under the last. The moons shrink to fit a long trial, the labels
/// to fit large text. It reads as [semanticLabel] alone.
class TrialNights extends StatelessWidget {
  const TrialNights({
    super.key,
    required this.nights,
    required this.lit,
    required this.first,
    required this.bell,
    required this.last,
    required this.semanticLabel,
  }) : assert(nights > 1);

  final int nights;
  final double lit;
  final String first;

  /// The reminder's moon (from 0, between the first and the last) and its
  /// label; null without a reminder.
  final ({int moon, String label})? bell;
  final String last;
  final String semanticLabel;

  static const _moon = 34.0;

  /// The least room between two moons, in moons.
  static const _gap = .3;

  /// How far moon [i] is lit, 0 to 1.
  double _litOf(int i) => (lit - i).clamp(0, 1).toDouble();

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final label = GnType.label.copyWith(color: gn.inkMuted);
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final size = math.min(_moon, width / (nights + _gap * (nights - 1)));
          // The centre of moon i, from the start.
          double centre(int i) => size / 2 + i * (width - size) / (nights - 1);
          final bell = this.bell;
          // The last label reaches back to the bell's moon, the bell's to
          // halfway to the first moon.
          final lastFrom = bell == null
              ? width / 2
              : centre(bell.moon) + size / 2 + GnSpace.xs;
          final bellFrom = bell == null
              ? lastFrom
              : (centre(0) + centre(bell.moon)) / 2;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var i = 0; i < nights; i++)
                    _Moon(size: size, lit: _litOf(i)),
                ],
              ),
              Row(
                children: [
                  _Label(
                    width: bellFrom,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(first, style: label),
                  ),
                  if (bell != null)
                    _Label(
                      width: lastFrom - bellFrom,
                      alignment: AlignmentDirectional.centerEnd,
                      child: _BellLabel(
                        label: bell.label,
                        ring: _litOf(bell.moon),
                        style: label.copyWith(color: gn.onAccentSoft),
                      ),
                    ),
                  _Label(
                    width: width - lastFrom,
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(last, style: label),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// [child] in [width], scaled down when it does not fit.
class _Label extends StatelessWidget {
  const _Label({
    required this.width,
    required this.alignment,
    required this.child,
  });

  final double width;
  final AlignmentDirectional alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: FittedBox(fit: BoxFit.scaleDown, alignment: alignment, child: child),
  );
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
