import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/tonight/presentation/tonight_moment.dart';

import '../night/night_fixtures.dart';

/// A place at [latitude] on the meridian of the clock the tests run on at
/// [time], so its sun keeps the same hours by any test machine's clock.
Place _onTheClock(DateTime time, {double latitude = 51.5}) => Place(
  latitude: latitude,
  longitude: time.timeZoneOffset.inMinutes / 4,
  source: PlaceSource.timeZone,
);

void main() {
  group('without a place, the targets move the sky', () {
    // 2026-12-01 is a Tuesday.
    TonightMoment at(int hour, int minute) => TonightMoment.at(
      DateTime(2026, 12, 1, hour, minute),
      targets: defaultSleepTargets,
      sky: const Sky(),
    );

    test('the evening is dusk with an idle Puff', () {
      final m = at(20, 0);
      expect(m.phase, ScenePhase.dusk);
      expect(m.puff, PuffState.idle);
      expect(m.greeting, 'Good evening');
      expect(m.weekday, 'Tuesday');
    });

    test('after bedtime it is night, still greeted as the evening', () {
      final m = at(23, 30);
      expect(m.phase, ScenePhase.night);
      expect(m.puff, PuffState.sleepy);
      expect(m.greeting, 'Good evening');
    });

    test('the hour before waking is dawn and Puff wakes', () {
      final m = at(6, 15);
      expect(m.phase, ScenePhase.dawn);
      expect(m.puff, PuffState.waking);
      expect(m.greeting, 'Good morning');
    });

    test('the afternoon is day with an idle Puff', () {
      final m = at(14, 0);
      expect(m.phase, ScenePhase.day);
      expect(m.puff, PuffState.idle);
      expect(m.greeting, 'Good afternoon');
    });
  });

  group('with a place, the sky follows the sun and Puff the targets', () {
    TonightMoment at(DateTime time, {double latitude = 51.5}) =>
        TonightMoment.at(
          time,
          targets: defaultSleepTargets,
          sky: Sky(place: _onTheClock(time, latitude: latitude)),
        );

    test('a December afternoon is dark while Puff stays awake', () {
      final m = at(DateTime(2026, 12, 21, 17));
      expect(m.phase, ScenePhase.night);
      expect(m.puff, PuffState.idle);
    });

    test('a northern June evening still glows while Puff gets sleepy', () {
      final m = at(DateTime(2026, 6, 21, 22, 15), latitude: 60);
      expect(m.phase, ScenePhase.dusk);
      expect(m.puff, PuffState.sleepy);
    });

    test("the night's moon crosses from bedtime to waking", () {
      expect(at(DateTime(2026, 12, 21, 20)).arc, 0);
      expect(at(DateTime(2026, 12, 22, 3)).arc, closeTo(.5, 1e-9));
      final moon = at(DateTime(2026, 12, 22, 3)).moon;
      expect(moon.lit, greaterThanOrEqualTo(SceneMoon.thinnest));
    });
  });

  group("Puff's state by the targets", () {
    PuffState at(int h, int m, SleepTargets targets) =>
        puffAt(h * 60 + m, targets);

    test('bed 23:00, wake 07:00', () {
      const t = defaultSleepTargets;
      expect(at(21, 59, t), PuffState.idle);
      expect(at(22, 0, t), PuffState.sleepy);
      expect(at(5, 59, t), PuffState.sleepy);
      expect(at(6, 0, t), PuffState.waking);
      expect(at(9, 59, t), PuffState.waking);
      expect(at(10, 0, t), PuffState.idle);
    });

    test('bed after midnight', () {
      const t = SleepTargets(goalMinutes: 450, bedTime: 60, wakeTime: 510);
      expect(at(23, 59, t), PuffState.idle);
      expect(at(0, 0, t), PuffState.sleepy);
      expect(at(7, 29, t), PuffState.sleepy);
      expect(at(7, 30, t), PuffState.waking);
      expect(at(11, 30, t), PuffState.idle);
    });
  });

  group('morningLight', () {
    final today = DateTime.utc(2026, 12, 1);
    final ended = [manualNight(today)];
    final sun = SunDay(
      sunrise: DateTime(2026, 12, 1, 8, 9).toUtc(),
      sunset: DateTime(2026, 12, 1, 16, 37).toUtc(),
    );

    test('from waking until noon', () {
      expect(morningLight(DateTime(2026, 12, 1, 7, 12), ended, sun), sun);
      expect(morningLight(DateTime(2026, 12, 1, 11, 59), ended, sun), sun);
      expect(morningLight(DateTime(2026, 12, 1, 12), ended, sun), isNull);
    });

    test('not before today\'s night has ended', () {
      expect(morningLight(DateTime(2026, 12, 1, 7), const [], sun), isNull);
    });

    test('hidden in polar day or night and without the sun', () {
      final at = DateTime(2026, 12, 1, 9);
      expect(morningLight(at, ended, const SunDay(polar: Polar.day)), isNull);
      expect(morningLight(at, ended, null), isNull);
    });
  });
}
