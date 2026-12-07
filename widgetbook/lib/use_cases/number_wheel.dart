import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Age', type: GnNumberWheel)
Widget numberWheelAge(BuildContext context) {
  var age = 31;
  return frame(
    StatefulBuilder(
      builder: (context, setState) => GnNumberWheel(
        value: age,
        min: 18,
        max: 99,
        unit: 'years',
        onChanged: (v) => setState(() => age = v),
      ),
    ),
  );
}
