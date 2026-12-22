import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

/// Turned to an hour from 04:00 to 12:00, the line goes and its room stays.
@widgetbook.UseCase(name: 'Under a wheel', type: GnLimitLine)
Widget limitLineUnderWheel(BuildContext context) {
  var value = const TimeOfDay(hour: 13, minute: 0);
  return frame(
    StatefulBuilder(
      builder: (context, setState) {
        final minutes = value.hour * 60 + value.minute;
        return Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 14,
          children: [
            GnTimeWheel(
              value: value,
              onChanged: (v) => setState(() => value = v),
            ),
            GnLimitLine(
              'The wake time must be between 04:00 and 12:00.',
              shown: minutes < 4 * 60 || minutes > 12 * 60,
            ),
          ],
        );
      },
    ),
  );
}
