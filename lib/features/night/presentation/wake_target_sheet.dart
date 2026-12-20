import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/sleep_targets.dart';

/// The wake target's sheet, Settings › Sleep's and Tonight's: a time wheel
/// from [wakeTime] (minutes after midnight) saved with Save. Gives the
/// picked wake, or null when closed. The wheel loops through the day; a
/// time outside the wakes offered pulls it back to the nearest end.
Future<int?> pickWakeTarget(BuildContext context, int wakeTime) {
  TimeOfDay offered(int minutes) {
    final wake = minutes.clamp(
      UserTargets.earliestWake,
      UserTargets.latestWake,
    );
    return TimeOfDay(hour: wake ~/ 60, minute: wake % 60);
  }

  var picked = offered(wakeTime);
  return presentGnSheet<int>(
    context,
    builder: (sheetContext) => StatefulBuilder(
      builder: (sheetContext, setState) => GnBottomSheet(
        title: sheetContext.l10n.nightWakeUpBy,
        onClose: () => Navigator.pop(sheetContext),
        actionLabel: sheetContext.l10n.nightSave,
        onAction: () =>
            Navigator.pop(sheetContext, picked.hour * 60 + picked.minute),
        child: GnTimeWheel(
          value: picked,
          onChanged: (time) =>
              setState(() => picked = offered(time.hour * 60 + time.minute)),
        ),
      ),
    ),
  );
}
