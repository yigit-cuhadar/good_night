import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';

/// The amber fill on the sunken track, 6 px. [GnProgressBar.steps] is the
/// segmented form of a short flow.
class GnProgressBar extends StatelessWidget {
  const GnProgressBar({
    super.key,
    required double this.value,
    this.onScene = false,
  }) : assert(value >= 0 && value <= 1),
       steps = null,
       done = null;

  const GnProgressBar.steps({
    super.key,
    required int this.steps,
    required int this.done,
  }) : assert(steps > 0),
       assert(done >= 0 && done <= steps),
       value = null,
       onScene = false;

  /// The filled fraction, 0 to 1.
  final double? value;

  /// The number of segments, and how many are filled.
  final int? steps;
  final int? done;

  /// Over the scene (SceneHeader's step form): a translucent white track.
  final bool onScene;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final Widget bar;
    if (value != null) {
      bar = DecoratedBox(
        decoration: BoxDecoration(
          color: onScene ? const Color(0x2EFFFFFF) : c.surfaceSunken,
          borderRadius: BorderRadius.circular(3),
        ),
        child: SizedBox(
          height: 6,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: value),
            duration: GnMotion.quick,
            builder: (context, fraction, _) => FractionallySizedBox(
              widthFactor: fraction,
              alignment: AlignmentDirectional.centerStart,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.accent,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      bar = Row(
        children: [
          for (var i = 0; i < steps!; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: AnimatedContainer(
                duration: GnMotion.quick,
                height: 6,
                decoration: BoxDecoration(
                  color: i < done! ? c.accent : c.surfaceSunken,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ],
      );
    }
    return Semantics(
      value: value != null
          ? context.l10n.corePercent((value! * 100).round())
          : context.l10n.coreProgressSteps(done!, steps!),
      child: bar,
    );
  }
}
