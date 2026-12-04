import 'package:good_night/core/widgets/widgets_b.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _times(BuildContext context, {TimeOfDay? smart}) => frame(
  GnNightTimes(
    bed: const TimeOfDay(hour: 23, minute: 0),
    wake: const TimeOfDay(hour: 7, minute: 0),
    smartWakeFrom: smart,
    onBedTap: () {},
    onWakeTap: () {},
  ),
);

@widgetbook.UseCase(name: 'Bed and wake', type: GnNightTimes)
Widget nightTimes(BuildContext context) =>
    _times(context, smart: const TimeOfDay(hour: 6, minute: 30));

@widgetbook.UseCase(name: 'No smart window', type: GnNightTimes)
Widget nightTimesPlain(BuildContext context) => _times(context);
