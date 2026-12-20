import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

const _night = [
  (SleepStage.awake, 14),
  (SleepStage.light, 30),
  (SleepStage.deep, 45),
  (SleepStage.light, 40),
  (SleepStage.awake, 4),
  (SleepStage.light, 35),
  (SleepStage.deep, 38),
  (SleepStage.light, 50),
  (SleepStage.awake, 6),
  (SleepStage.light, 40),
  (SleepStage.deep, 25),
  (SleepStage.light, 60),
  (SleepStage.awake, 5),
  (SleepStage.light, 50),
  (SleepStage.awake, 20),
];

final _segments = [
  for (final (stage, minutes) in _night)
    SleepSegment(stage, Duration(minutes: minutes)),
];

@widgetbook.UseCase(name: 'Full · Night report', type: GnStageChart)
Widget stageChartFull(BuildContext context) => frame(
  GnStageChart(
    segments: _segments,
    start: const TimeOfDay(hour: 23, minute: 10),
  ),
);

@widgetbook.UseCase(name: 'Compact · Tonight', type: GnStageChart)
Widget stageChartCompact(BuildContext context) => frame(
  GnStageChart(
    segments: _segments,
    start: const TimeOfDay(hour: 23, minute: 10),
    compact: true,
  ),
);

@widgetbook.UseCase(name: 'With a pause', type: GnStageChart)
Widget stageChartPause(BuildContext context) => frame(
  GnStageChart(
    segments: [
      ..._segments.take(5),
      const SleepSegment(null, Duration(minutes: 30)),
      ..._segments.skip(5),
    ],
    start: const TimeOfDay(hour: 23, minute: 10),
  ),
);

@widgetbook.UseCase(name: 'With REM · a watch', type: GnStageChart)
Widget stageChartRem(BuildContext context) => frame(
  GnStageChart(
    segments: [
      for (final (stage, minutes) in const [
        (SleepStage.awake, 10),
        (SleepStage.light, 40),
        (SleepStage.deep, 50),
        (SleepStage.rem, 20),
        (SleepStage.light, 60),
        (SleepStage.deep, 30),
        (SleepStage.rem, 35),
        (SleepStage.awake, 4),
        (SleepStage.light, 70),
        (SleepStage.rem, 45),
        (SleepStage.light, 40),
        (SleepStage.awake, 8),
      ])
        SleepSegment(stage, Duration(minutes: minutes)),
    ],
    start: const TimeOfDay(hour: 23, minute: 10),
  ),
);

/// Lane names longer than the English ones move the bars, and the sound
/// lane's with them.
@widgetbook.UseCase(name: 'Long lane names · Russian', type: GnStageChart)
Widget stageChartLongNames(BuildContext context) => frame(
  Localizations.override(
    context: context,
    locale: const Locale('ru'),
    child: Column(
      spacing: 10,
      children: [
        GnStageChart(
          segments: _segments,
          start: const TimeOfDay(hour: 23, minute: 10),
        ),
        const GnSoundLane(
          marks: [GnSoundMark(GnSound.snoring, .12)],
          start: TimeOfDay(hour: 23, minute: 10),
          length: Duration(hours: 7, minutes: 52),
        ),
      ],
    ),
  ),
  width: 334,
);
