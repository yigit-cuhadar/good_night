import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _segmented(Map<String, String> options, String initial) {
  var value = initial;
  return frame(
    StatefulBuilder(
      builder: (context, setState) => GnSegmented<String>(
        options: options,
        value: value,
        onChanged: (v) => setState(() => value = v),
      ),
    ),
  );
}

@widgetbook.UseCase(name: 'Two', type: GnSegmented)
Widget segmentedTwo(BuildContext context) =>
    _segmented(const {'week': 'Week', 'month': 'Month'}, 'week');

@widgetbook.UseCase(name: 'Three', type: GnSegmented)
Widget segmentedThree(BuildContext context) => _segmented(const {
  'phone': 'Phone',
  'watch': 'Watch',
  'both': 'Both',
}, 'watch');
