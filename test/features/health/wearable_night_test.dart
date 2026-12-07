import 'package:flutter_test/flutter_test.dart';
import 'package:forge_health/forge_health.dart' as health;
import 'package:forge_sleep/forge_sleep.dart'
    show SleepConstants, clockMinutes, fullScore;
import 'package:good_night/features/health/domain/wearable_night.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';

import 'health_fixtures.dart';

void main() {
  final now = DateTime(2026, 12, 6, 8);
  final day = DateTime.utc(2026, 12, 6);

  health.SleepNight build(List<health.SleepSample> samples) =>
      health.buildNight(samples, DateTime(2026, 12, 6))!;

  group('wakeDay', () {
    test('is the local date of the wake, the next one after 18:00', () {
      expect(wakeDay(DateTime(2026, 12, 6, 7)), day);
      expect(wakeDay(DateTime(2026, 12, 5, 18)), DateTime.utc(2026, 12, 5));
      expect(wakeDay(DateTime(2026, 12, 5, 18, 1)), day);
    });
  });

  group('wearableNight', () {
    test(
      'starts in bed, counts each stage and scores by the phone formula',
      () {
        final night = wearableNight(
          build(watchNight()),
          defaultSleepTargets,
          now,
        );
        expect(night.day, day);
        expect(night.source, NightSource.health);
        expect(night.sourceName, 'Apple Watch');
        expect(night.start, at(22, 30).toUtc());
        expect(night.end, at(31).toUtc());
        expect(night.startOffset, at(22, 30).timeZoneOffset);
        expect(
          (
            night.awakeMinutes,
            night.lightMinutes,
            night.deepMinutes,
            night.remMinutes,
          ),
          (5, 235, 60, 170),
        );
        expect(night.minutesAsleep, 465);
        expect(night.minutesAwakeAfterOnset, 5);
        expect(night.latencyMinutes, 30);
        expect(night.awakenings, 1);
        expect(night.efficiency, closeTo(465 / 510, 1e-9));
        expect(
          night.score,
          fullScore(
            minutesAsleep: 465,
            efficiency: 465 / 510,
            minutesAwakeAfterOnset: 5,
            latency: 30,
            bedClock: clockMinutes(at(22, 30)),
            wakeClock: clockMinutes(at(31)),
            targets: defaultSleepTargets,
          ),
        );
        expect(night.scoreVersion, SleepConstants.scoreVersion);
        expect(night.updatedAt, now.toUtc());
      },
    );

    test('in bed before sleep is awake, a stretch without data a gap', () {
      final timeline = wearableNight(
        build(watchNight()),
        defaultSleepTargets,
        now,
      ).timeline;
      expect(
        timeline.first,
        NightSegment(at(22, 30).toUtc(), at(23).toUtc(), NightStage.awake),
      );
      expect(
        timeline,
        contains(
          NightSegment(at(29).toUtc(), at(29, 10).toUtc(), NightStage.unknown),
        ),
      );
      expect(timeline.last.stage, NightStage.rem);
      expect(timeline.last.end, at(31).toUtc());
    });

    test('without in-bed time it starts asleep, its latency unknown', () {
      final night = wearableNight(
        build([
          for (final s in watchNight())
            if (s.stage != health.SleepStage.inBed) s,
        ]),
        defaultSleepTargets,
        now,
      );
      expect(night.start, at(23).toUtc());
      expect(night.latencyMinutes, isNull);
      expect(night.timeline.first.stage, NightStage.light);
      expect(night.score.latency, SleepConstants.latencyPoints);
    });

    test('unstaged sleep has no stage minutes', () {
      final night = wearableNight(
        build([sample(health.SleepStage.asleep, at(23), at(31))]),
        defaultSleepTargets,
        now,
      );
      expect(night.minutesAsleep, 480);
      expect(
        (
          night.awakeMinutes,
          night.lightMinutes,
          night.deepMinutes,
          night.remMinutes,
        ),
        (null, null, null, null),
      );
      expect(night.timeline.single.stage, NightStage.asleep);
    });
  });
}
