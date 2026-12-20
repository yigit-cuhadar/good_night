import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';

/// The Tonight card's bed time sheet (TT): a time wheel from [bedTime]
/// (minutes after midnight) saved with Save. Gives the picked bed, or null
/// when closed; saving it moves the sleep goal, the wake staying.
Future<int?> pickBedTarget(BuildContext context, int bedTime) {
  var picked = TimeOfDay(hour: bedTime ~/ 60, minute: bedTime % 60);
  return presentGnSheet<int>(
    context,
    builder: (sheetContext) => StatefulBuilder(
      builder: (sheetContext, setState) => GnBottomSheet(
        title: sheetContext.l10n.tonightBedSheetTitle,
        onClose: () => Navigator.pop(sheetContext),
        actionLabel: sheetContext.l10n.tonightSave,
        onAction: () =>
            Navigator.pop(sheetContext, picked.hour * 60 + picked.minute),
        child: GnTimeWheel(
          value: picked,
          onChanged: (time) => setState(() => picked = time),
        ),
      ),
    ),
  );
}
