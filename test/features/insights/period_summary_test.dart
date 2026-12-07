import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/night/domain/night.dart';

import 'insights_fixtures.dart';

void main() {
  DateTime d(int month, int day) => DateTime.utc(2026, month, day);
  final week = InsightsPeriod.week(d(11, 2));
  final today = d(12, 7);

  PeriodSummary? summary(
    List<Night> nights, {
    InsightsPeriod? period,
    DateTime? on,
  }) => summarizePeriod(
    nights,
    period: period ?? week,
    goalMinutes: 480,
    today: on ?? today,
  );

  group('InsightsPeriod', () {
    test('a week is seven days from its first', () {
      expect(week.last, d(11, 8));
      expect(InsightsPeriod.week(d(12, 28)).last, DateTime.utc(2027, 1, 3));
    });

    test('a month runs to its last day', () {
      expect(InsightsPeriod.month(2026, 2).last, d(2, 28));
      expect(InsightsPeriod.month(2026, 12).last, d(12, 31));
    });
  });

  group('availability', () {
    test('an empty period has no summary', () {
      expect(summary([]), isNull);
    });

    test('two nights are too few, three are enough', () {
      final two = [insightsNight(d(11, 2)), insightsNight(d(11, 3))];
      expect(summary(two), isNull);
      expect(summary([...two, insightsNight(d(11, 4))]), isNotNull);
    });

    test('nights outside the period do not count', () {
      final nights = [
        insightsNight(d(11, 1)),
        insightsNight(d(11, 2)),
        insightsNight(d(11, 8)),
        insightsNight(d(11, 9)),
      ];
      expect(summary(nights), isNull);
    });

    test('interrupted and too-short nights do not count', () {
      final nights = [
        insightsNight(d(11, 2)),
        insightsNight(d(11, 3)),
        insightsNight(d(11, 4), interrupted: true),
        insightsNight(d(11, 5), bed: 6 * 60 + 50),
      ];
      expect(summary(nights), isNull);
    });
  });

  group('score and duration', () {
    test('lists the counted nights oldest first with their means', () {
      final s = summary([
        insightsNight(d(11, 4), score: 90, minutesAsleep: 500),
        insightsNight(d(11, 2), score: 70, minutesAsleep: 400),
        insightsNight(d(11, 3), score: 62, minutesAsleep: 420),
        insightsNight(d(11, 5), score: 10, interrupted: true),
      ])!;
      expect(s.nights.map((n) => n.day), [d(11, 2), d(11, 3), d(11, 4)]);
      expect(s.nights.map((n) => n.minutesAsleep), [400, 420, 500]);
      expect(s.meanScore, closeTo(74, 1e-9));
      expect(s.meanMinutesAsleep, closeTo(440, 1e-9));
      expect(s.goalMinutes, 480);
    });

    test('a manual night counts with its partial score', () {
      final s = summary([
        insightsNight(d(11, 2), score: 80),
        insightsNight(d(11, 3), score: 80),
        insightsNight(d(11, 4), score: 50, source: NightSource.manual),
      ])!;
      expect(s.nights.last.partial, isTrue);
      expect(s.meanScore, closeTo(70, 1e-9));
    });
  });

  group('clock ranges', () {
    test('23:30 and 00:30 are an hour apart around midnight', () {
      final r = clockRange([23 * 60 + 30, 30]);
      expect(r.earliest, 23 * 60 + 30);
      expect(r.latest, 30);
      expect(r.typical, 0);
      expect(r.spread, closeTo(30, 1e-9));
    });

    test('times on one side of midnight are plain', () {
      final r = clockRange([6 * 60, 7 * 60, 8 * 60]);
      expect(r.earliest, 6 * 60);
      expect(r.latest, 8 * 60);
      expect(r.typical, 7 * 60);
      expect(r.spread, closeTo(48.9898, 1e-4));
    });

    test('typical is the circular mean, spread is around it', () {
      final r = clockRange([22 * 60, 2 * 60, 10 * 60]);
      expect(r.typical, 2 * 60);
      expect(r.earliest, 22 * 60);
      expect(r.latest, 10 * 60);
      // Distances -240, 0 and 480 minutes from 02:00.
      expect(r.spread, closeTo(309.8387, 1e-4));
    });

    test('one time has no spread', () {
      expect(
        clockRange([22 * 60]),
        const ClockRange(
          earliest: 22 * 60,
          latest: 22 * 60,
          typical: 22 * 60,
          spread: 0,
        ),
      );
    });

    test('bed times across midnight give the regularity', () {
      final s = summary([
        insightsNight(d(11, 2), bed: 23 * 60 + 30, wake: 7 * 60),
        insightsNight(d(11, 3), bed: 30, wake: 7 * 60),
        insightsNight(d(11, 4), bed: 23 * 60 + 30, wake: 7 * 60),
        insightsNight(d(11, 5), bed: 30, wake: 7 * 60),
      ])!;
      expect(s.bed.earliest, 23 * 60 + 30);
      expect(s.bed.latest, 30);
      expect(s.bed.typical, 0);
      expect(s.bed.spread, closeTo(30, 1e-9));
      expect(s.wake.spread, 0);
      expect(s.regularity, closeTo(15, 1e-9));
    });

    test('a week across a clock change keeps the local times', () {
      // Europe/Berlin moves to summer time at 02:00 on 29 March 2026.
      const winter = Duration(hours: 1);
      const summer = Duration(hours: 2);
      final dst = InsightsPeriod.week(d(3, 27));
      final s = summary(
        [
          insightsNight(d(3, 27), offset: winter),
          insightsNight(d(3, 28), offset: winter),
          insightsNight(d(3, 29), offset: winter, wakeOffset: summer),
          insightsNight(d(3, 30), offset: summer),
        ],
        period: dst,
        on: d(4, 2),
      )!;
      expect(s.bed.earliest, 23 * 60);
      expect(s.bed.latest, 23 * 60);
      expect(s.bed.spread, 0);
      expect(s.wake.typical, 7 * 60);
      expect(s.wake.spread, 0);
      // The short night lost the hour the clocks skipped.
      expect(s.nights.map((n) => n.minutesAsleep), [480, 480, 420, 480]);
    });
  });

  group('stage shares', () {
    test('pool the staged minutes of the nights that have them', () {
      final s = summary([
        insightsNight(d(11, 2), stages: (20, 300, 80)),
        insightsNight(d(11, 3), stages: (40, 260, 100)),
        insightsNight(d(11, 4), stages: null),
        insightsNight(d(11, 5), source: NightSource.manual),
      ])!;
      expect(s.stages!.nights, 2);
      expect(s.stages!.awake, closeTo(60 / 800, 1e-9));
      expect(s.stages!.light, closeTo(560 / 800, 1e-9));
      expect(s.stages!.deep, closeTo(180 / 800, 1e-9));
    });

    test("a wearable's REM joins the pool", () {
      final watch = insightsNight(d(11, 3), source: NightSource.health);
      final s = summary([
        insightsNight(d(11, 2), stages: (20, 300, 80)),
        Night(
          day: watch.day,
          start: watch.start,
          startOffset: watch.startOffset,
          end: watch.end,
          endOffset: watch.endOffset,
          source: NightSource.health,
          minutesAsleep: watch.minutesAsleep,
          awakeMinutes: 20,
          lightMinutes: 200,
          deepMinutes: 80,
          remMinutes: 100,
          score: watch.score,
          scoreVersion: watch.scoreVersion,
          updatedAt: watch.updatedAt,
        ),
        insightsNight(d(11, 4), stages: null),
      ])!;
      expect(s.stages!.nights, 2);
      expect(s.stages!.rem, closeTo(100 / 800, 1e-9));
      expect(s.stages!.light, closeTo(500 / 800, 1e-9));
    });

    test('are null when no night has stages', () {
      final s = summary([
        for (var day = 2; day <= 4; day++)
          insightsNight(d(11, day), source: NightSource.manual),
      ])!;
      expect(s.stages, isNull);
    });
  });

  group('sleep debt', () {
    test('sums the shortfall of the 14 days to the period end', () {
      final s = summary([
        // 14 days before 8 Nov: outside.
        insightsNight(d(10, 25), minutesAsleep: 0),
        // Inside the 14 days but before the week.
        insightsNight(d(10, 26), minutesAsleep: 420),
        insightsNight(d(11, 2), minutesAsleep: 400),
        insightsNight(d(11, 3), minutesAsleep: 520),
        insightsNight(d(11, 4), minutesAsleep: 450),
        // After the week: not yet.
        insightsNight(d(11, 9), minutesAsleep: 0),
      ])!;
      expect(s.debtMinutes, 60 + 80 - 40 + 30);
    });

    test('interrupted and too-short nights add no debt', () {
      final s = summary([
        insightsNight(d(10, 30), minutesAsleep: 0, interrupted: true),
        insightsNight(d(10, 31), bed: 6 * 60 + 50),
        for (var day = 2; day <= 4; day++)
          insightsNight(d(11, day), minutesAsleep: 480),
      ])!;
      expect(s.debtMinutes, 0);
    });

    test('a running period ends its debt today', () {
      final s = summary([
        insightsNight(d(11, 2), minutesAsleep: 400),
        insightsNight(d(11, 3), minutesAsleep: 400),
        insightsNight(d(11, 4), minutesAsleep: 400),
      ], on: d(11, 3))!;
      expect(s.debtMinutes, 160);
    });

    test('a surplus never makes debt negative', () {
      final s = summary([
        for (var day = 2; day <= 4; day++)
          insightsNight(d(11, day), minutesAsleep: 600),
      ])!;
      expect(s.debtMinutes, 0);
    });
  });
}
