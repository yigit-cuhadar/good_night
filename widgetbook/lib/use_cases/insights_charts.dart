import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'frame.dart';

List<DateTime> _days(int count) => [
  for (var i = count - 1; i >= 0; i--) DateTime.utc(2026, 12, 7 - i),
];

const _weekScores = [81, 70, 83, 58, 76, 85, 82];
const _weekMinutes = [408, 368, 413, 331, 489, 427, 400];

List<int?> _month(List<int> week) => [
  for (var i = 0; i < 30; i++)
    if (i % 9 == 4) null else week[i % 7] + (i % 5) * 3 - 6,
];

@widgetbook.UseCase(name: 'Score · week', type: GnNightBars)
Widget nightBarsScoreWeek(BuildContext context) => frame(
  GnNightBars.score(
    days: _days(7),
    scores: _weekScores,
    average: 76,
    semanticLabel: 'Score per night',
  ),
);

@widgetbook.UseCase(name: 'Time asleep · week', type: GnNightBars)
Widget nightBarsTimeWeek(BuildContext context) => frame(
  GnNightBars.timeAsleep(
    days: _days(7),
    minutes: _weekMinutes,
    goalMinutes: 480,
    semanticLabel: 'Time asleep per night',
  ),
);

@widgetbook.UseCase(name: 'Score · month', type: GnNightBars)
Widget nightBarsScoreMonth(BuildContext context) => frame(
  GnNightBars.score(
    days: _days(30),
    scores: _month(_weekScores),
    average: 76,
    semanticLabel: 'Score per night',
  ),
);

@widgetbook.UseCase(name: 'Time asleep · month', type: GnNightBars)
Widget nightBarsTimeMonth(BuildContext context) => frame(
  GnNightBars.timeAsleep(
    days: _days(30),
    minutes: _month(_weekMinutes),
    goalMinutes: 480,
    semanticLabel: 'Time asleep per night',
  ),
);

@widgetbook.UseCase(name: 'Fourteen days', type: GnDebtStrip)
Widget debtStrip(BuildContext context) => frame(
  GnDebtStrip(
    days: _days(14),
    minutesAsleep: const [
      460,
      430,
      520,
      380,
      450,
      510,
      370,
      402,
      316,
      412,
      236,
      504,
      442,
      384,
    ],
    goalMinutes: 480,
    semanticLabel: 'Sleep debt over the last 14 days',
  ),
);

@widgetbook.UseCase(name: 'With targets · week', type: GnNightsChart)
Widget nightsChartWeek(BuildContext context) => frame(
  GnNightsChart(
    days: _days(7),
    nights: const [
      (bed: 23 * 60 + 5, wake: 6 * 60 + 55),
      (bed: 23 * 60 + 40, wake: 6 * 60 + 50),
      (bed: 23 * 60 + 15, wake: 7 * 60 + 5),
      null,
      (bed: 0 * 60 + 10, wake: 8 * 60 + 40),
      (bed: 23 * 60 + 20, wake: 7 * 60 + 30),
      (bed: 23 * 60 + 10, wake: 6 * 60 + 52),
    ],
    bedTarget: 23 * 60,
    wakeTarget: 7 * 60,
    semanticLabel: 'Bed and wake times per night',
  ),
);

/// Lisbon's sun from 6 November to 5 December, in minutes after midnight:
/// sunset drawing in from 17:31 to 17:14, sunrise from 07:12 to 07:39,
/// civil twilight about half an hour each side.
GnSunSpan _lisbon(int day) {
  final sunrise = 7 * 60 + 12 + (day * 27 / 29).round();
  final sunset = 17 * 60 + 31 - (day * 17 / 29).round();
  return (
    sunrise: sunrise,
    sunset: sunset,
    civilDawn: sunrise - 29,
    civilDusk: sunset + 29,
  );
}

@widgetbook.UseCase(name: 'Daylight · week', type: GnNightsChart)
Widget nightsChartDaylightWeek(BuildContext context) => frame(
  GnNightsChart.daylight(
    days: _days(7),
    nights: const [
      (bed: 23 * 60 + 5, wake: 6 * 60 + 55),
      (bed: 23 * 60 + 40, wake: 6 * 60 + 50),
      (bed: 23 * 60 + 15, wake: 7 * 60 + 5),
      null,
      (bed: 0 * 60 + 10, wake: 8 * 60 + 40),
      (bed: 23 * 60 + 20, wake: 7 * 60 + 30),
      (bed: 23 * 60 + 10, wake: 6 * 60 + 52),
    ],
    sun: [for (var i = 23; i < 30; i++) i == 26 ? null : _lisbon(i)],
    semanticLabel: 'Bed and wake times per night against daylight',
  ),
);

@widgetbook.UseCase(name: 'Daylight · month', type: GnNightsChart)
Widget nightsChartDaylightMonth(BuildContext context) => frame(
  GnNightsChart.daylight(
    days: _days(30),
    nights: [
      for (var i = 0; i < 30; i++)
        i % 9 == 4
            ? null
            : (
                bed: 22 * 60 + 50 + (i * 7) % 40,
                wake: 6 * 60 + 40 + (i * 11) % 35,
              ),
    ],
    sun: [for (var i = 0; i < 30; i++) i % 9 == 4 ? null : _lisbon(i)],
    semanticLabel: 'Bed and wake times per night against daylight',
  ),
);

/// Nights kept before civil dawn and dusk were: no twilight band on the
/// first four.
@widgetbook.UseCase(name: 'Daylight · older nights', type: GnNightsChart)
Widget nightsChartDaylightOlder(BuildContext context) => frame(
  GnNightsChart.daylight(
    days: _days(7),
    nights: [
      for (var i = 0; i < 7; i++)
        (bed: 23 * 60 + (i * 13) % 40, wake: 6 * 60 + 45 + (i * 17) % 40),
    ],
    sun: [
      for (var i = 23; i < 30; i++)
        i < 27
            ? (
                sunrise: _lisbon(i).sunrise,
                sunset: _lisbon(i).sunset,
                civilDawn: null,
                civilDusk: null,
              )
            : _lisbon(i),
    ],
    semanticLabel: 'Bed and wake times per night against daylight',
  ),
);

@widgetbook.UseCase(name: 'Daylight · Reykjavik', type: GnNightsChart)
Widget nightsChartDaylightNorth(BuildContext context) => frame(
  GnNightsChart.daylight(
    days: _days(7),
    nights: [
      for (var i = 0; i < 7; i++)
        (bed: 23 * 60 + (i * 13) % 50, wake: 7 * 60 + (i * 17) % 45),
    ],
    sun: [
      for (var i = 0; i < 7; i++)
        (
          sunrise: 11 * 60 + 9 + i * 2,
          sunset: 15 * 60 + 40 - i,
          civilDawn: 10 * 60 + 2 + i * 2,
          civilDusk: 16 * 60 + 47 - i,
        ),
    ],
    semanticLabel: 'Bed and wake times per night against daylight',
  ),
);

@widgetbook.UseCase(name: 'History · onboarding', type: GnNightsChart)
Widget nightsChartHistory(BuildContext context) => frame(
  GnNightsChart.history(
    nights: [
      for (var i = 0; i < 14; i++)
        i == 9
            ? null
            : (
                bed: 22 * 60 + 50 + (i * 7) % 25,
                wake: 6 * 60 + 45 + (i * 11) % 30,
              ),
    ],
    semanticLabel: 'Bed and wake times of the last 14 nights',
  ),
);

@widgetbook.UseCase(name: 'Shares · Insights', type: GnStageShares)
Widget stageShares(BuildContext context) => frame(
  const GnStageShares(
    shares: [
      (stage: SleepStage.awake, share: .09, average: Duration(minutes: 43)),
      (stage: SleepStage.light, share: .68, average: Duration(minutes: 322)),
      (stage: SleepStage.deep, share: .23, average: Duration(minutes: 109)),
    ],
  ),
);

const _factors = [
  ('Alcohol', 9, -11, -34),
  ('Late caffeine', 6, -6, -18),
  ('Workout', 12, 4, 12),
  ('Stress', 7, -3, -9),
];

GnFactorBars _factorBars(bool score, {int? open}) => GnFactorBars(
  rows: [
    for (final (i, (name, nights, points, minutes)) in _factors.indexed)
      GnFactorBar(
        name: name,
        nights: '$nights nights',
        value: (score ? points : minutes).toDouble(),
        label: score
            ? (points > 0 ? '+$points' : '−${-points}')
            : (minutes > 0 ? '+$minutes min' : '−${-minutes} min'),
        sentence:
            'On the $nights nights with ${name.toLowerCase()}, your score '
            'was ${points.abs()} ${points < 0 ? 'lower' : 'higher'} and you '
            'slept ${minutes.abs()} min ${minutes < 0 ? 'less' : 'more'}.',
        open: i == open,
      ),
  ],
  onTap: (_) {},
);

@widgetbook.UseCase(name: 'Score', type: GnFactorBars)
Widget factorBarsScore(BuildContext context) => frame(_factorBars(true));

@widgetbook.UseCase(name: 'Time asleep, one open', type: GnFactorBars)
Widget factorBarsTime(BuildContext context) =>
    frame(_factorBars(false, open: 0));

@widgetbook.UseCase(name: 'Long names', type: GnFactorBars)
Widget factorBarsLongNames(BuildContext context) => frame(
  GnFactorBars(
    rows: [
      for (final (name, points) in const [
        ('Pantalla en la cama', -15),
        ('Alcohol', -15),
        ('Cafeína por la tarde', -8),
        ('Ejercicio', 6),
      ])
        GnFactorBar(
          name: name,
          nights: '8 noches',
          value: points.toDouble(),
          label: points > 0 ? '+$points' : '−${-points}',
          sentence: '',
        ),
    ],
    onTap: (_) {},
  ),
  width: 334,
);

@widgetbook.UseCase(name: 'A line beside the figure', type: GnFigure)
Widget figureBeside(BuildContext context) => frame(
  const GnFigure(figure: '6 h 49 min', line: '11 min under your 7 h goal'),
  width: 334,
);

@widgetbook.UseCase(name: 'A line too long to stand beside', type: GnFigure)
Widget figureUnder(BuildContext context) => frame(
  const GnFigure(
    figure: '6 h 49 min',
    line: '11\u00A0min sous ton objectif de 7\u00A0h',
  ),
  width: 334,
);
