import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';

import '../tracked_night/night_logs.dart';
import 'night_fixtures.dart';

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final now = DateTime.utc(2026, 12, 6, 8);

  /// A night of [source] from [from] to [to] hours after [day]'s midnight
  /// (negative: the evening before).
  Night night(NightSource source, double from, double to) {
    final manual = manualNight(day);
    Duration hours(double h) => Duration(minutes: (h * 60).round());
    return Night(
      day: day,
      start: day.add(hours(from)),
      startOffset: Duration.zero,
      end: day.add(hours(to)),
      endOffset: Duration.zero,
      source: source,
      minutesAsleep: ((to - from) * 60).round(),
      score: manual.score,
      scoreVersion: manual.scoreVersion,
      sounds: source == NightSource.phone
          ? const SoundSummary(snoringMinutes: 2, coughs: 0, talking: 0)
          : null,
      sourceName: source == NightSource.health ? 'Apple Watch' : null,
      updatedAt: manual.updatedAt,
    );
  }

  final watch = night(NightSource.health, -1, 7);

  group('nightDay', () {
    test('is the date of the wake, the next one after 18:00', () {
      expect(nightDay(DateTime.utc(2026, 12, 6, 7)), day);
      expect(nightDay(DateTime(2026, 12, 6, 7)), day);
      expect(
        nightDay(DateTime.utc(2026, 12, 5, 18)),
        DateTime.utc(2026, 12, 5),
      );
      expect(nightDay(DateTime.utc(2026, 12, 5, 18, 0, 1)), day);
      expect(nightDay(DateTime.utc(2026, 12, 5, 19, 30)), day);
    });

    test('a phone night waking after 18:00 is filed on the next day', () {
      // From 23:00 on the 5th, 20 hours: a wake at 19:00 on the 6th.
      expect(phoneNight(epochs: 2400).day, DateTime.utc(2026, 12, 7));
      expect(phoneNight().day, day);
    });
  });

  group('overlapsMostly', () {
    test('needs half of the shorter night', () {
      expect(watch.overlapsMostly(night(NightSource.phone, -0.5, 7.5)), isTrue);
      expect(watch.overlapsMostly(night(NightSource.phone, 6.5, 7.5)), isTrue);
      expect(
        watch.overlapsMostly(night(NightSource.phone, 6.75, 7.5)),
        isFalse,
      );
    });
  });

  group('a phone night and a watch night of one day', () {
    final tracked = night(NightSource.phone, -0.5, 7.5);

    test('merge when they are the same sleep, either way round', () {
      final kept = keepOver(tracked, watch, now)!;
      expect(kept.source, NightSource.merged);
      expect(kept.start, watch.start);
      expect(kept.sounds, tracked.sounds);
      expect(kept.phoneStart, tracked.start);
      expect(importOver(watch, tracked, now), kept);
    });

    test('a nap that does not overlap the night is not merged', () {
      final nap = night(NightSource.phone, 13, 14);
      expect(keepOver(nap, watch, now), isNull);
      expect(importOver(watch, nap, now), isNull);
    });

    test('a short mistaken Start at 07:00 is not merged', () {
      final mistake = night(NightSource.phone, 7, 7 + 1 / 6);
      expect(keepOver(mistake, watch, now), isNull);
      expect(importOver(watch, mistake, now), isNull);
    });

    test('a tracked night replaces a manual one, never a tracked one', () {
      expect(keepOver(tracked, manualNight(day), now), tracked);
      expect(keepOver(tracked, tracked, now), isNull);
    });
  });
}
