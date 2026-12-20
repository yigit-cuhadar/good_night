import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/widgets/chart_paint.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '_harness.dart';

void main() {
  group('GnNightTimes', () {
    testWidgets('formats per the clock and calls back on taps', (tester) async {
      var bed = 0;
      var wake = 0;
      await tester.pumpWidget(
        gnHarness(
          GnNightTimes(
            bed: const TimeOfDay(hour: 23, minute: 0),
            wake: const TimeOfDay(hour: 7, minute: 0),
            wakeNote: 'Smart, from 06:30',
            onBedTap: () => bed++,
            onWakeTap: () => wake++,
          ),
        ),
      );
      expect(find.text('23:00'), findsOneWidget);
      expect(find.text('Smart, from 06:30'), findsOneWidget);
      await tester.tap(find.text('23:00'));
      await tester.tap(find.text('07:00'));
      await tester.tap(find.text('07:00'));
      expect((bed, wake), (1, 2));
    });

    testWidgets('12-hour clock, no line and not tappable', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          use24h: false,
          const GnNightTimes(
            bed: TimeOfDay(hour: 23, minute: 0),
            wake: TimeOfDay(hour: 7, minute: 0),
          ),
        ),
      );
      expect(find.text('11:00 PM'), findsOneWidget);
      expect(find.textContaining('Smart'), findsNothing);
    });
  });

  group('gnStageBars', () {
    const segments = [
      SleepSegment(SleepStage.awake, Duration(minutes: 10)),
      SleepSegment(SleepStage.light, Duration(minutes: 30)),
      SleepSegment(SleepStage.deep, Duration(minutes: 60)),
    ];

    test('widths are proportional to duration', () {
      final bars = gnStageBars(segments, 100, gap: 0);
      expect(bars.map((b) => b.left), [0, 10, 40]);
      expect(bars.map((b) => b.width), [10, 30, 60]);
      expect(bars.map((b) => b.stage), [
        SleepStage.awake,
        SleepStage.light,
        SleepStage.deep,
      ]);
    });

    test('REM gets a lane under awake only when a segment is REM', () {
      expect(gnStageLanes(segments), [
        SleepStage.awake,
        SleepStage.light,
        SleepStage.deep,
      ]);
      expect(
        gnStageLanes([
          ...segments,
          const SleepSegment(SleepStage.rem, Duration(minutes: 20)),
        ]),
        SleepStage.values,
      );
    });

    test('each bar leaves a gap but never shrinks below a pixel', () {
      final bars = gnStageBars([
        const SleepSegment(SleepStage.awake, Duration(seconds: 1)),
        const SleepSegment(SleepStage.deep, Duration(minutes: 100)),
      ], 100);
      expect(bars.first.width, 1);
      expect(bars.last.width, closeTo(100 - 1.2, .1));
    });

    test('a pause is a gap the next bar starts after', () {
      final bars = gnStageBars(const [
        SleepSegment(SleepStage.light, Duration(minutes: 50)),
        SleepSegment(null, Duration(minutes: 25)),
        SleepSegment(SleepStage.deep, Duration(minutes: 25)),
      ], 100);
      expect(bars.map((b) => (b.stage, b.left)), [
        (SleepStage.light, 0),
        (SleepStage.deep, 75),
      ]);
    });

    test('empty and zero-length input give no bars', () {
      expect(gnStageBars(const [], 100), isEmpty);
      expect(
        gnStageBars(const [SleepSegment(SleepStage.light, Duration.zero)], 100),
        isEmpty,
      );
    });
  });

  group('gnNightAxis', () {
    // Each label's minutes after [start], across midnight.
    List<int> offsets(TimeOfDay start, List<(double, TimeOfDay)> axis) => [
      for (final (_, at) in axis)
        (at.hour * 60 + at.minute - start.hour * 60 - start.minute) %
            Duration.minutesPerDay,
    ];

    void expectInsideAndInOrder(TimeOfDay start, Duration length) {
      final axis = gnNightAxis(start, length);
      final minutes = offsets(start, axis);
      expect(minutes.first, 0);
      expect(minutes.last, length.inMinutes);
      for (var i = 1; i < minutes.length; i++) {
        expect(minutes[i], greaterThan(minutes[i - 1]));
      }
      final places = [for (final (place, _) in axis) place];
      expect(places.first, 0);
      expect(places.last, 1);
    }

    test('a 1-minute night has no middle label', () {
      const start = TimeOfDay(hour: 21, minute: 6);
      expectInsideAndInOrder(start, const Duration(minutes: 1));
      expect(gnNightAxis(start, const Duration(minutes: 1)), const [
        (0.0, start),
        (1.0, TimeOfDay(hour: 21, minute: 7)),
      ]);
    });

    test('a 10-minute night keeps its labels inside it', () {
      for (var minute = 0; minute < 60; minute++) {
        expectInsideAndInOrder(
          TimeOfDay(hour: 23, minute: minute),
          const Duration(minutes: 10),
        );
      }
    });

    test('a 2-hour night is labelled at its middle to the nearest 10 '
        'minutes', () {
      const start = TimeOfDay(hour: 23, minute: 40);
      expectInsideAndInOrder(start, const Duration(hours: 2));
      expect(gnNightAxis(start, const Duration(hours: 2)), const [
        (0.0, start),
        (0.5, TimeOfDay(hour: 0, minute: 40)),
        (1.0, TimeOfDay(hour: 1, minute: 40)),
      ]);
    });

    test('an 8-hour night is labelled at its middle to the nearest 10 '
        'minutes', () {
      const start = TimeOfDay(hour: 23, minute: 40);
      expectInsideAndInOrder(start, const Duration(hours: 8));
      expect(gnNightAxis(start, const Duration(hours: 7, minutes: 25)), const [
        (0.0, start),
        (0.5, TimeOfDay(hour: 3, minute: 20)),
        (1.0, TimeOfDay(hour: 7, minute: 5)),
      ]);
      expect(gnNightAxis(start, const Duration(hours: 8))[1], const (
        0.5,
        TimeOfDay(hour: 3, minute: 40),
      ));
    });

    test('a zero-length night has only its start and end', () {
      const start = TimeOfDay(hour: 23, minute: 56);
      expect(gnNightAxis(start, Duration.zero), const [
        (0.0, start),
        (1.0, start),
      ]);
    });
  });

  group('GnStageChart', () {
    const segments = [
      SleepSegment(SleepStage.awake, Duration(minutes: 49)),
      SleepSegment(SleepStage.light, Duration(hours: 5, minutes: 5)),
      SleepSegment(SleepStage.deep, Duration(hours: 1, minutes: 48)),
    ];

    testWidgets('full form has lane names, times and totals', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          const GnStageChart(
            segments: segments,
            start: TimeOfDay(hour: 23, minute: 10),
          ),
        ),
      );
      expect(find.text('Awake'), findsOneWidget);
      expect(find.text('23:10'), findsOneWidget);
      // 7 h 42 min from 23:10: the middle, 03:01, labelled 03:00.
      expect(find.text('03:00'), findsOneWidget);
      expect(find.text('Awake 49\u00A0min'), findsOneWidget);
      expect(find.text('Light 5\u00A0h 5\u00A0min'), findsOneWidget);
      expect(find.text('Deep 1\u00A0h 48\u00A0min'), findsOneWidget);
    });

    testWidgets('compact form is the bars alone', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          const GnStageChart(
            segments: segments,
            start: TimeOfDay(hour: 23, minute: 10),
            compact: true,
          ),
        ),
      );
      expect(find.text('Awake'), findsNothing);
      expect(find.textContaining('min'), findsNothing);
    });
  });

  group('GnScoreRing', () {
    testWidgets('shows the score and band word', (tester) async {
      await tester.pumpWidget(
        gnHarness(const GnScoreRing(score: 82, word: 'Good')),
      );
      await tester.pumpAndSettle();
      expect(find.text('82'), findsOneWidget);
      expect(find.text('Good'), findsOneWidget);
    });

    testWidgets('small has no word; no score shows a dash and why', (
      tester,
    ) async {
      await tester.pumpWidget(
        gnHarness(
          const Column(
            children: [
              GnScoreRing(score: 64, word: 'Fair', size: GnScoreRingSize.small),
              GnScoreRing(score: null, emptyReason: 'Not enough data'),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Fair'), findsNothing);
      expect(find.text('–'), findsOneWidget);
      expect(find.text('Not enough data'), findsOneWidget);
    });
  });

  group('GnMetric', () {
    testWidgets('colours the change by what the caller says', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          const Column(
            children: [
              GnMetric(label: 'Asleep', value: '7 h', change: '+24 min'),
              GnMetric(
                label: 'Fell asleep in',
                value: '14 min',
                change: '+6 min',
                better: false,
              ),
            ],
          ),
        ),
      );
      Color colorOf(String text) =>
          tester.widget<Text>(find.text(text)).style!.color!;
      expect(colorOf('+24 min'), GnColors.night.success);
      expect(colorOf('+6 min'), GnColors.night.danger);
    });

    testWidgets('a missing value shows a dash and why', (tester) async {
      await tester.pumpWidget(
        gnHarness(
          const GnMetric(
            label: 'Heart rate',
            value: null,
            missingReason: 'No wearable',
          ),
        ),
      );
      expect(find.text('–'), findsOneWidget);
      expect(find.text('No wearable'), findsOneWidget);
    });
  });

  testWidgets('GnSourceNote calls back on its link', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      gnHarness(
        GnSourceNote(
          icon: GnIcons.info,
          text: 'Phone · stages estimated',
          link: 'How we measure',
          onLink: () => taps++,
        ),
      ),
    );
    await tester.tap(find.text('How we measure'));
    expect(taps, 1);
  });

  group('gnFillGaps', () {
    test('joins known values across a gap and runs flat at the ends', () {
      expect(gnFillGaps([null, 10, null, null, 40, null]), [
        10,
        10,
        20,
        30,
        40,
        40,
      ]);
    });

    test('is empty with nothing known', () {
      expect(gnFillGaps([null, null]), isEmpty);
    });
  });

  test("a month's week labels: the first day, then every seventh", () {
    final days = [for (var i = 0; i < 30; i++) DateTime.utc(2026, 11, 6 + i)];
    final labels = GnChartPaint.weekLabels(days);
    expect(labels.nonNulls, ['6 Nov', '12 Nov', '19 Nov', '26 Nov', '3 Dec']);
    expect(GnChartPaint.weekLabels(days.sublist(23)), [
      'S',
      'M',
      'T',
      'W',
      'T',
      'F',
      'S',
    ]);
  });

  testWidgets('the daylight form draws days without sun or twilight', (
    tester,
  ) async {
    await tester.pumpWidget(
      gnHarness(
        GnNightsChart.daylight(
          days: [for (var i = 1; i <= 4; i++) DateTime.utc(2026, 12, i)],
          nights: const [(bed: 23 * 60, wake: 7 * 60), null, null, null],
          sun: const [
            null,
            (
              sunrise: 11 * 60 + 10,
              sunset: 15 * 60 + 40,
              civilDawn: 10 * 60 + 5,
              civilDusk: 16 * 60 + 45,
            ),
            null,
            (
              sunrise: 11 * 60 + 12,
              sunset: 15 * 60 + 39,
              civilDawn: null,
              civilDusk: null,
            ),
          ],
          semanticLabel: 'Bed, wake and the sun',
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.byType(GnNightsChart)).height,
      GnNightsChart.daylightHeight,
    );
  });

  group('gnNightOffsets', () {
    test('a night across midnight runs on from bed', () {
      expect(gnNightOffsets((bed: 23 * 60, wake: 7 * 60)), (
        bed: 11 * 60,
        wake: 19 * 60,
      ));
    });

    test('a night across noon runs past the 24 hours', () {
      expect(gnNightOffsets((bed: 3 * 60, wake: 12 * 60 + 30)), (
        bed: 15 * 60,
        wake: 24 * 60 + 30,
      ));
      expect(gnNightOffsets((bed: 8 * 60, wake: 16 * 60)), (
        bed: 20 * 60,
        wake: 28 * 60,
      ));
    });
  });

  test('a chart gutter fits its widest label', () {
    final widest = GnChartPaint.width('7 h 30 min', strong: true);
    expect(GnChartPaint.gutter(['4 h', '7 h 30 min'], gap: 8), widest + 8);
    expect(widest, greaterThan(26));
  });

  group('GnFactorBars', () {
    GnFactorBar bar(String name, double value, {bool open = false}) =>
        GnFactorBar(
          name: name,
          nights: '9 nights',
          value: value,
          label: value.round().toString(),
          sentence: '$name sentence',
          open: open,
        );

    testWidgets('a tap calls back with the row, an open row shows its '
        'sentence', (tester) async {
      final taps = <int>[];
      await tester.pumpWidget(
        gnHarness(
          GnFactorBars(
            rows: [bar('Alcohol', -11), bar('Workout', 4, open: true)],
            onTap: taps.add,
          ),
        ),
      );
      expect(find.text('Workout sentence'), findsOneWidget);
      expect(find.text('Alcohol sentence'), findsNothing);
      await tester.tap(find.text('Alcohol'));
      await tester.tap(find.text('Workout'));
      expect(taps, [0, 1]);
    });

    testWidgets('draws rows all of zero', (tester) async {
      await tester.pumpWidget(
        gnHarness(GnFactorBars(rows: [bar('Nap', 0)], onTap: (_) {})),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Nap'), findsOneWidget);
    });
  });
}
