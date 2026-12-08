import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/night/domain/night.dart';

import 'insights_fixtures.dart';

void main() {
  DateTime d(int month, int day) => DateTime.utc(2026, month, day);
  final week = InsightsPeriod(d(11, 2), d(11, 8));

  PeriodSummary? summary(List<Night> nights, {InsightsPeriod? period}) =>
      summarizePeriod(nights, period: period ?? week, goalMinutes: 480);

  group('InsightsPeriod', () {
    test('the newest week and month end today', () {
      expect(
        InsightsPeriod.back(InsightsSpan.week, d(12, 7), 0),
        InsightsPeriod(d(12, 1), d(12, 7)),
      );
      expect(
        InsightsPeriod.back(InsightsSpan.month, d(12, 7), 0),
        InsightsPeriod(d(11, 8), d(12, 7)),
      );
    });

    test('steps back whole periods, across a year', () {
      expect(
        InsightsPeriod.back(InsightsSpan.week, DateTime.utc(2027, 1, 3), 1),
        InsightsPeriod(d(12, 21), d(12, 27)),
      );
      expect(
        InsightsPeriod.back(InsightsSpan.month, d(12, 7), 2),
        InsightsPeriod(d(9, 9), d(10, 8)),
      );
    });

    test('the previous period is as long and ends the day before', () {
      final month = InsightsPeriod.back(InsightsSpan.month, d(3, 30), 0);
      expect(
        month.previous,
        InsightsPeriod(DateTime.utc(2026, 1, 30), d(2, 28)),
      );
      expect(month.previous.days, hasLength(30));
      expect(week.previous, InsightsPeriod(d(10, 26), d(11, 1)));
    });

    test('lists its days across a clock change', () {
      expect(InsightsPeriod(d(3, 28), d(3, 30)).days, [
        d(3, 28),
        d(3, 29),
        d(3, 30),
      ]);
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
      expect(s.nights.map((n) => (n.bed, n.wake)), [
        for (var i = 0; i < 3; i++) (23 * 60, 7 * 60),
      ]);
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
      final dst = InsightsPeriod(d(3, 27), d(4, 2));
      final s = summary([
        insightsNight(d(3, 27), offset: winter),
        insightsNight(d(3, 28), offset: winter),
        insightsNight(d(3, 29), offset: winter, wakeOffset: summer),
        insightsNight(d(3, 30), offset: summer),
      ], period: dst)!;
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
      expect(s.stages!.averageAwake, 30);
      expect(s.stages!.averageLight, 280);
      expect(s.stages!.averageDeep, 90);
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
      expect(s.debt.minutes, 60 + 80 - 40 + 30);
    });

    test('lists the 14 days to the period end, a gap as null', () {
      final s = summary([
        insightsNight(d(10, 26), minutesAsleep: 420),
        insightsNight(d(11, 2), minutesAsleep: 400),
        insightsNight(d(11, 3), minutesAsleep: 520, interrupted: true),
        insightsNight(d(11, 4), minutesAsleep: 450),
        insightsNight(d(11, 8), minutesAsleep: 500),
      ])!;
      expect(s.debt.period, InsightsPeriod(d(10, 26), d(11, 8)));
      expect(s.debt.minutesAsleep, [
        420,
        for (var i = 0; i < 6; i++) null,
        400,
        null,
        450,
        null,
        null,
        null,
        500,
      ]);
    });

    test('interrupted and too-short nights add no debt', () {
      final s = summary([
        insightsNight(d(10, 30), minutesAsleep: 0, interrupted: true),
        insightsNight(d(10, 31), bed: 6 * 60 + 50),
        for (var day = 2; day <= 4; day++)
          insightsNight(d(11, day), minutesAsleep: 480),
      ])!;
      expect(s.debt.minutes, 0);
    });

    test('a surplus never makes debt negative', () {
      final s = summary([
        for (var day = 2; day <= 4; day++)
          insightsNight(d(11, day), minutesAsleep: 600),
      ])!;
      expect(s.debt.minutes, 0);
    });
  });

  group('daylight', () {
    const lisbon = (sunrise: 7 * 60 + 12, sunset: 17 * 60 + 31);

    test('is null when no counted night kept its sun', () {
      expect(
        summary([
          for (final day in [2, 3, 4]) insightsNight(d(11, day)),
          insightsNight(d(11, 5), interrupted: true, sun: lisbon),
        ])!.daylight,
        isNull,
      );
    });

    test('gives each night its sun as local clock times at waking', () {
      final s = summary([
        insightsNight(d(11, 2), offset: const Duration(hours: 1)),
        insightsNight(d(11, 3), offset: const Duration(hours: 1), sun: lisbon),
        insightsNight(
          d(11, 4),
          offset: const Duration(hours: 1),
          sun: lisbon,
          twilight: (dawn: 6 * 60 + 43, dusk: 18 * 60),
        ),
      ])!;
      expect(s.nights.map((n) => n.sun), [
        null,
        (
          sunrise: lisbon.sunrise,
          sunset: lisbon.sunset,
          civilDawn: null,
          civilDusk: null,
        ),
        (
          sunrise: lisbon.sunrise,
          sunset: lisbon.sunset,
          civilDawn: 6 * 60 + 43,
          civilDusk: 18 * 60,
        ),
      ]);
    });

    test('compares the oldest and newest day with sun, and waking', () {
      final s = summary([
        insightsNight(d(11, 2)),
        insightsNight(
          d(11, 3),
          wake: 6 * 60 + 30,
          sun: (sunrise: 7 * 60 + 10, sunset: 17 * 60 + 30),
        ),
        insightsNight(
          d(11, 6),
          wake: 7 * 60 + 30,
          sun: (sunrise: 7 * 60 + 14, sunset: 17 * 60 + 26),
        ),
        insightsNight(
          d(11, 8),
          wake: 6 * 60 + 50,
          sun: (sunrise: 7 * 60 + 16, sunset: 17 * 60 + 24),
        ),
      ])!;
      expect(
        s.daylight,
        DaylightSummary(
          firstDay: d(11, 3),
          firstMinutes: 10 * 60 + 20,
          lastDay: d(11, 8),
          lastMinutes: 10 * 60 + 8,
          // −40, +16 and −26 minutes.
          wakeAfterSunrise: -50 / 3,
        ),
      );
    });

    test('measures waking against sunrise across a clock change', () {
      // The clocks went back overnight: waking at 07:00 in UTC+0 is an
      // hour after a 06:00 sunrise in the same zone.
      final s = summary([
        for (final day in [2, 3])
          insightsNight(
            d(11, day),
            offset: const Duration(hours: 1),
            wakeOffset: Duration.zero,
            sun: (sunrise: 6 * 60, sunset: 17 * 60),
          ),
        insightsNight(d(11, 4), sun: (sunrise: 6 * 60, sunset: 17 * 60)),
      ])!;
      expect(s.daylight!.wakeAfterSunrise, 60);
      expect(s.nights.first.sun, (
        sunrise: 6 * 60,
        sunset: 17 * 60,
        civilDawn: null,
        civilDusk: null,
      ));
    });
  });

  group('periodInsights', () {
    const targets = UserTargets(goalMinutes: 480, wakeTime: 7 * 60);

    PeriodInsights insights(List<Night> nights) =>
        periodInsights(nights, period: week, targets: targets);

    test("lists a period's few nights without a summary", () {
      final i = insights([
        insightsNight(d(11, 3)),
        insightsNight(d(11, 2), interrupted: true),
        insightsNight(d(11, 9)),
      ]);
      expect(i.nights.map((n) => n.day), [d(11, 3)]);
      expect(i.summary, isNull);
      expect(i.nightsToGo, 2);
      expect(i.targets, targets);
    });

    test('summarises the period and the one before it', () {
      final i = insights([
        for (final day in [27, 28, 29]) insightsNight(d(10, day), score: 60),
        for (final day in [2, 5, 8]) insightsNight(d(11, day), score: 80),
      ]);
      expect(i.nightsToGo, 0);
      expect(i.summary!.meanScore, closeTo(80, 1e-9));
      expect(i.previous!.period, week.previous);
      expect(i.previous!.meanScore, closeTo(60, 1e-9));
    });

    test('has no previous summary when that period has too few nights', () {
      final i = insights([
        insightsNight(d(10, 30)),
        for (final day in [2, 5, 8]) insightsNight(d(11, day)),
      ]);
      expect(i.summary, isNotNull);
      expect(i.previous, isNull);
    });
  });
}
