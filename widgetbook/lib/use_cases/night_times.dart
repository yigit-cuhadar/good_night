import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

Widget _times(BuildContext context, {String? note}) => frame(
  GnNightTimes(
    bed: const TimeOfDay(hour: 23, minute: 0),
    wake: const TimeOfDay(hour: 7, minute: 0),
    wakeNote: note,
    onBedTap: () {},
    onWakeTap: () {},
  ),
);

@widgetbook.UseCase(name: 'Bed and wake', type: GnNightTimes)
Widget nightTimes(BuildContext context) =>
    _times(context, note: 'Smart, from 06:30');

@widgetbook.UseCase(name: 'Time in bed', type: GnNightTimes)
Widget nightTimesInBed(BuildContext context) =>
    _times(context, note: '7 h 25 min in bed');

@widgetbook.UseCase(name: 'No line', type: GnNightTimes)
Widget nightTimesPlain(BuildContext context) => _times(context);

@widgetbook.UseCase(name: 'Wake up by', type: GnNightTimes)
Widget nightTimesWakeUpBy(BuildContext context) => frame(
  const GnNightTimes(
    bed: TimeOfDay(hour: 22, minute: 30),
    wake: TimeOfDay(hour: 7, minute: 0),
    wakeName: 'Wake up by',
    wakeNote: 'Smart from 06:30',
  ),
);
