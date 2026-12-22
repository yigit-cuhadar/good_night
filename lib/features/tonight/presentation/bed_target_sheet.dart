import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../night/domain/sleep_targets.dart';

/// The Tonight card's bed time sheet (TT): a time wheel from [bedTime]
/// (minutes after midnight) saved with Save. Gives the picked bed, or null
/// when closed; saving it moves the sleep goal, [wake] and the smart
/// [window] staying. The wheel turns freely; while the bed on it gives a
/// goal that is not offered, a line names the beds that do and Save is off.
Future<int?> pickBedTarget(
  BuildContext context,
  int bedTime, {
  required int wake,
  required Duration window,
}) {
  final beds = bedsOffered(wake: wake, window: window);
  var picked = bedTime;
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
        final offered = UserTargets.offersGoal(
          goalForBed(picked, wake: wake, window: window),
        );
        return GnBottomSheet(
          title: l10n.tonightBedSheetTitle,
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: l10n.tonightSave,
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
                l10n.tonightBedOutOfRange(
                  clock(beds.earliest),
                  clock(beds.latest),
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
