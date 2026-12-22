import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/sleep_targets.dart';

/// The wake target's sheet, Settings › Sleep's and Tonight's: a time wheel
/// from [wakeTime] (minutes after midnight) saved with Save. Gives the
/// picked wake, or null when closed. The wheel turns freely; while the time
/// on it is outside the wakes offered, a line names them and Save is off.
Future<int?> pickWakeTarget(BuildContext context, int wakeTime) {
  var picked = wakeTime;
  return presentGnSheet<int>(
    context,
    builder: (sheetContext) => StatefulBuilder(
      builder: (sheetContext, setState) {
        final l10n = sheetContext.l10n;
        final use24h = gnUse24h(sheetContext);
        String clock(int minutes) => gnFormatTime(
          TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
          use24h: use24h,
        );
        final offered = UserTargets.offersWake(picked);
        return GnBottomSheet(
          title: l10n.nightWakeUpBy,
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: l10n.nightSave,
          onAction: offered ? () => Navigator.pop(sheetContext, picked) : null,
          child: Column(
            spacing: 14,
            children: [
              GnTimeWheel(
                value: TimeOfDay(hour: picked ~/ 60, minute: picked % 60),
                onChanged: (time) =>
                    setState(() => picked = time.hour * 60 + time.minute),
              ),
              GnLimitLine(
                l10n.nightWakeOutOfRange(
                  clock(UserTargets.earliestWake),
                  clock(UserTargets.latestWake),
                ),
                shown: !offered,
              ),
            ],
          ),
        );
      },
    ),
  );
}
