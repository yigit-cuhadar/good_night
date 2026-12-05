import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';

/// A night's row in the Journal: its score, day, times and length. A manual
/// night carries the Manual chip, opens its Edit sheet ([onEdit]) and swipes
/// left to Delete ([onDelete]); a wearable's night names its source.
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

  /// A manual night's row is a [GnSwipeAction], which reaches the card's
  /// edges.
  @override
  bool get fullWidth => night.source == NightSource.manual;

  @override
  Widget build(BuildContext context) {
    final manual = night.source == NightSource.manual;
    final row = GnListRow(
      leading: GnScoreRing(
        score: night.scored ? night.score.total : null,
        size: GnScoreRingSize.small,
      ),
      title: gnFormatDay(night.day),
      badge: manual ? const GnChip.status('Manual') : null,
      subtitle: nightTimes(context, night),
      value: gnFormatDuration(Duration(minutes: night.minutesAsleep)),
      valueNote: switch (night.source) {
        NightSource.health || NightSource.merged => _healthSource,
        NightSource.phone || NightSource.manual => null,
      },
      onTap: manual ? onEdit : onOpen,
    );
    if (!manual) return row;
    return GnSwipeAction(
      label: 'Delete',
      icon: GnIcons.trash,
      onAction: onDelete,
      child: row,
    );
  }

  static String get _healthSource => switch (defaultTargetPlatform) {
    TargetPlatform.iOS || TargetPlatform.macOS => 'Apple Health',
    _ => 'Health Connect',
  };
}

/// "23:30 – 06:40" on the phone's clock.
String nightTimes(BuildContext context, Night night) {
  final use24h = gnUse24h(context);
  String at(DateTime time) => gnFormatTime(
    TimeOfDay(hour: time.hour, minute: time.minute),
    use24h: use24h,
  );
  return '${at(night.localStart)} – ${at(night.localEnd)}';
}

/// Asks once before [night] is deleted; true when the user confirms.
Future<bool> confirmDeleteNight(BuildContext context, Night night) async =>
    await showGnDialog<bool>(
      context,
      art: const Puff(state: PuffState.concerned, size: 72),
      title: 'Delete this night?',
      message:
          '${gnFormatDay(night.day)}, ${nightTimes(context, night)}. '
          'It cannot be brought back.',
      actionsBuilder: (dialogContext) => [
        GnButton(
          label: 'Delete night',
          kind: GnButtonKind.danger,
          fullWidth: true,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
        GnButton(
          label: 'Keep it',
          kind: GnButtonKind.text,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
      ],
    ) ??
    false;
