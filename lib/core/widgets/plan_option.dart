import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_chip.dart';

/// A subscription plan to pick (GoodNight Studio › PlanOption): a
/// [GnChoice]-like row with the round mark first, the plan's [name] with an
/// optional [chip] (the trial), and its [price] line, small. Picked is an
/// amber border, a soft amber fill and a filled mark. A null [onTap]
/// disables it.
class GnPlanOption extends StatelessWidget {
  const GnPlanOption({
    super.key,
    required this.name,
    required this.price,
    required this.picked,
    required this.onTap,
    this.chip,
  });

  final String name;
  final String price;
  final String? chip;
  final bool picked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Semantics(
      button: true,
      enabled: onTap != null,
      checked: picked,
      inMutuallyExclusiveGroup: true,
      label: [name, ?chip, price].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null ? .45 : 1,
          child: AnimatedContainer(
            duration: GnMotion.quick,
            constraints: const BoxConstraints(minHeight: 62),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: picked
                  ? Color.alphaBlend(
                      gn.accent.withValues(alpha: .1),
                      gn.surface,
                    )
                  : gn.surface,
              borderRadius: BorderRadius.circular(GnRadius.md),
              border: Border.all(
                color: picked ? gn.accent : gn.line,
                width: picked ? 1.5 : 1,
              ),
            ),
            child: Row(
              spacing: 12,
              children: [
                AnimatedContainer(
                  duration: GnMotion.quick,
                  width: 24,
                  height: 24,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: picked ? gn.accent : null,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: picked ? gn.accent : gn.lineStrong,
                      width: 1.5,
                    ),
                  ),
                  child: picked
                      ? GnIcon(GnIcons.check, size: 16, color: gn.onAccent)
                      : null,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 1,
                    children: [
                      // A long chip (a win-back offer in Finnish) goes under the name.
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            name,
                            style: GnType.title.copyWith(
                              fontSize: 15,
                              color: gn.ink,
                            ),
                          ),
                          if (chip case final chip?) GnChip.status(chip),
                        ],
                      ),
                      Text(
                        price,
                        style: GnType.bodySm.copyWith(color: gn.inkMuted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
