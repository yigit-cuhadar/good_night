import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Sleep goal', type: GnDurationWheel)
Widget sleepGoalWheel(BuildContext context) {
  var value = const Duration(hours: 7, minutes: 30);
  return frame(
    StatefulBuilder(
      builder: (context, setState) => GnDurationWheel(
        value: value,
        min: const Duration(hours: 4),
        max: const Duration(hours: 12),
        onChanged: (v) => setState(() => value = v),
      ),
    ),
  );
}
