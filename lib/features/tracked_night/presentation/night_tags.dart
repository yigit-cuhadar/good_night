import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night_tag.dart';
import '../../night/presentation/night_tag_text.dart';
import 'night_figures.dart';

/// Every tag in [order] as a chip, outlined while off and amber while on.
class TagChips extends StatelessWidget {
  const TagChips({
    super.key,
    required this.order,
    required this.picked,
    required this.onToggle,
  });

  final List<NightTag> order;
  final Set<NightTag> picked;

  /// Null while the tags cannot change.
  final ValueChanged<NightTag>? onToggle;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: GnSpace.sm,
    // Rows of chips as far apart as chips in a row: their tap targets
    // already part them by the 44 less the chip's 38.
    runSpacing: GnSpace.sm - (GnHitArea.size - GnChip.height),
    children: [
      for (final tag in order)
        GnChip.tag(
          tagLabel(tag),
          selected: picked.contains(tag),
          onTap: switch (onToggle) {
            final toggle? => () => toggle(tag),
            null => null,
          },
        ),
    ],
  );
}

/// Night setup's Tonight card (Studio › F1 A): all eight tags, and where
/// workouts and steps come from.
class TonightTagsCard extends StatelessWidget {
  const TonightTagsCard({
    super.key,
    required this.order,
    required this.picked,
    required this.onToggle,
  });

  final List<NightTag> order;
  final Set<NightTag> picked;
  final ValueChanged<NightTag>? onToggle;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Text(
            context.l10n.trackedNightTagsTonight,
            style: GnType.bodySm.copyWith(
              fontWeight: FontWeight.w800,
              color: c.inkMuted,
            ),
          ),
          TagChips(order: order, picked: picked, onToggle: onToggle),
          _HealthLine(
            context.l10n.trackedNightTagsHealthSource(healthSourceName),
          ),
        ],
      ),
    );
  }
}

/// The report's Tags card (Studio › F2 A): the night's tags and the
/// workouts the health store gave the evening before, with Edit when the
/// night is kept.
class NightTagsCard extends StatelessWidget {
  const NightTagsCard({
    super.key,
    required this.order,
    required this.tags,
    required this.workouts,
    required this.onEdit,
  });

  final List<NightTag> order;
  final Set<NightTag> tags;

  /// When each workout started, on the local clock.
  final List<DateTime> workouts;

  /// Null for a night that was not kept.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final picked = order.where(tags.contains).toList();
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.trackedNightTagsTitle,
                  style: GnType.title.copyWith(color: c.ink),
                ),
              ),
              if (onEdit != null)
                GnButton(
                  label: context.l10n.trackedNightTagsEdit,
                  kind: GnButtonKind.text,
                  small: true,
                  onPressed: onEdit,
                ),
            ],
          ),
          if (picked.isEmpty && workouts.isEmpty)
            Text(
              context.l10n.trackedNightTagsNone,
              style: GnType.bodySm.copyWith(color: c.inkMuted),
            )
          else
            Wrap(
              spacing: GnSpace.sm,
              runSpacing: GnSpace.sm,
              children: [
                for (final tag in picked) GnChip.picked(tagLabel(tag)),
                for (final at in workouts)
                  GnChip.status(
                    context.l10n.trackedNightWorkoutAt(
                      formatClock(context, at),
                    ),
                    icon: GnIcons.heart,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

/// The tag sheet of a night titled [title], opened from the report's Edit
/// (Studio › Night report · tags): the tags picked or not with a tap, the
/// health store's workouts told only. The tags picked when Done closes it;
/// null when it closes otherwise.
Future<Set<NightTag>?> showTagsSheet(
  BuildContext context, {
  required String title,
  required List<NightTag> order,
  required Set<NightTag> tags,
  required List<DateTime> workouts,
}) => presentGnSheet<Set<NightTag>>(
  context,
  builder: (sheetContext) {
    var picked = tags;
    return StatefulBuilder(
      builder: (context, setState) => GnBottomSheet(
        title: context.l10n.trackedNightTagsTitle,
        message: title,
        onClose: () => Navigator.pop(sheetContext),
        actionLabel: context.l10n.trackedNightDone,
        onAction: () => Navigator.pop(sheetContext, picked),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            TagChips(
              order: order,
              picked: picked,
              onToggle: (tag) => setState(
                () => picked = picked.contains(tag)
                    ? ({...picked}..remove(tag))
                    : {...picked, tag},
              ),
            ),
            for (final at in workouts)
              _HealthLine(
                context.l10n.trackedNightWorkoutFrom(
                  formatClock(context, at),
                  healthSourceName,
                ),
              ),
          ],
        ),
      ),
    );
  },
);

/// A muted line with the heart, for what the health store gives.
class _HealthLine extends StatelessWidget {
  const _HealthLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: GnSpace.sm,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: GnIcon(GnIcons.heart, size: 16, color: c.inkSubtle),
        ),
        Expanded(
          child: Text(text, style: GnType.bodySm.copyWith(color: c.inkMuted)),
        ),
      ],
    );
  }
}
