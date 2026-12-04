import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

@widgetbook.UseCase(name: 'Better', type: GnMetric)
Widget metricBetter(BuildContext context) => frame(
  const GnMetric(label: 'Time asleep', value: '7 h 12 min', change: '+24 min'),
  width: 174,
);

@widgetbook.UseCase(name: 'Worse', type: GnMetric)
Widget metricWorse(BuildContext context) => frame(
  const GnMetric(
    label: 'Fell asleep in',
    value: '14 min',
    change: '+6 min',
    better: false,
  ),
  width: 174,
);

@widgetbook.UseCase(name: 'No change', type: GnMetric)
Widget metricPlain(BuildContext context) =>
    frame(const GnMetric(label: 'Efficiency', value: '91 %'), width: 174);

@widgetbook.UseCase(name: 'Missing value', type: GnMetric)
Widget metricMissing(BuildContext context) => frame(
  const GnMetric(
    label: 'Heart rate',
    value: null,
    missingReason: 'No wearable',
  ),
  width: 174,
);
