import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/delete_night_dialog.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';
import '../../tracked_night/presentation/night_figures.dart';

/// A night's row in the Journal: its score, day, times and length. Every
/// row swipes left to Delete ([onDelete]). A manual night carries the
/// Manual chip and opens its Edit sheet ([onEdit]); a wearable's night
/// names its source.
class NightRow extends StatelessWidget implements GnFullWidthRow {
  const NightRow({
    super.key,
    required this.night,
    required this.onEdit,
    required this.onDelete,
    required this.onOpen,
  });

  final Night night;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  /// Opens a measured night's report.
  final VoidCallback onOpen;

  /// The row is a [GnSwipeAction], which reaches the card's edges.
  @override
  bool get fullWidth => true;

  @override
  Widget build(BuildContext context) {
    final manual = night.source == NightSource.manual;
    return GnSwipeAction(
      label: 'Delete',
      icon: GnIcons.trash,
      onAction: onDelete,
      child: GnListRow(
        leading: GnScoreRing(
          score: night.scored ? night.score.total : null,
          size: GnScoreRingSize.small,
        ),
        title: gnFormatDay(night.day),
        badge: manual ? const GnChip.status('Manual') : null,
        subtitle: nightTimes(context, night),
        value: gnFormatDuration(Duration(minutes: night.minutesAsleep)),
        valueNote: switch (night.source) {
          NightSource.health || NightSource.merged => healthSourceName,
          NightSource.phone || NightSource.manual => null,
        },
        onTap: manual ? onEdit : onOpen,
      ),
    );
  }
}
