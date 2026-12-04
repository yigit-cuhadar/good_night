import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _wheel(TimeOfDay initial) {
  var value = initial;
  return StatefulBuilder(
    builder: (context, setState) =>
        GnTimeWheel(value: value, onChanged: (v) => setState(() => value = v)),
  );
}

@widgetbook.UseCase(name: 'Bedtime · 24 h', type: GnTimeWheel)
Widget timeWheel24(BuildContext context) => twentyFourHour(
  context,
  frame(_wheel(const TimeOfDay(hour: 23, minute: 0))),
);

@widgetbook.UseCase(name: 'Bedtime · 12 h', type: GnTimeWheel)
Widget timeWheel12(BuildContext context) =>
    twelveHour(context, frame(_wheel(const TimeOfDay(hour: 23, minute: 0))));
