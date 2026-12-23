import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/tonight/presentation/tonight_moment.dart';

import '../night/night_fixtures.dart';
import '../tracked_night/night_logs.dart';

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
      bedtime: 23 * 60,
      wake: 7 * 60,
      sky: const Sky(),
    );

    test('the evening is dusk with an idle Puff', () {
      final m = at(20, 0);
      expect(m.phase, ScenePhase.dusk);
      expect(m.puff, PuffState.idle);
      expect(m.greeting, Greeting.evening);
      expect(m.weekday, 'Tuesday');
    });

    test('after bedtime it is night, still greeted as the evening', () {
      final m = at(23, 30);
      expect(m.phase, ScenePhase.night);
      expect(m.puff, PuffState.sleepy);
      expect(m.greeting, Greeting.evening);
    });

    test('the hour before waking is dawn and Puff wakes', () {
      final m = at(6, 15);
      expect(m.phase, ScenePhase.dawn);
      expect(m.puff, PuffState.waking);
      expect(m.greeting, Greeting.morning);
    });

    test('the afternoon is day with an idle Puff', () {
      final m = at(14, 0);
      expect(m.phase, ScenePhase.day);
      expect(m.puff, PuffState.idle);
      expect(m.greeting, Greeting.afternoon);
    });
  });

  group('with a place, the sky follows the sun and Puff the targets', () {
    TonightMoment at(DateTime time, {double latitude = 51.5}) =>
        TonightMoment.at(
          time,
          bedtime: 23 * 60,
          wake: 7 * 60,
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

  group("Puff's state by the bed and wake targets", () {
    test('bed 22:30, wake 07:00', () {
      PuffState at(int h, int m) =>
          puffAt(h * 60 + m, bedtime: 22 * 60 + 30, wake: 7 * 60);
      expect(at(21, 29), PuffState.idle);
      expect(at(21, 30), PuffState.sleepy);
      expect(at(5, 59), PuffState.sleepy);
      expect(at(6, 0), PuffState.waking);
      expect(at(9, 59), PuffState.waking);
      expect(at(10, 0), PuffState.idle);
    });

    test('the usual bed 23:00, wake 07:00', () {
      PuffState at(int h, int m) =>
          puffAt(h * 60 + m, bedtime: 23 * 60, wake: 7 * 60);
      expect(at(18, 0), PuffState.idle);
      expect(at(21, 59), PuffState.idle);
      expect(at(22, 0), PuffState.sleepy);
      expect(at(6, 0), PuffState.waking);
      expect(at(10, 0), PuffState.idle);
    });

    test('bed after midnight', () {
      PuffState at(int h, int m) => puffAt(h * 60 + m, bedtime: 60, wake: 510);
      expect(at(23, 59), PuffState.idle);
      expect(at(0, 0), PuffState.sleepy);
      expect(at(7, 29), PuffState.sleepy);
      expect(at(7, 30), PuffState.waking);
      expect(at(11, 30), PuffState.idle);
    });

    test('a computed bed before 19:00 (18:30, wake 05:00)', () {
      PuffState at(int h, int m) =>
          puffAt(h * 60 + m, bedtime: 18 * 60 + 30, wake: 5 * 60);
      expect(at(16, 0), PuffState.idle);
      expect(at(17, 29), PuffState.idle);
      expect(at(17, 30), PuffState.sleepy);
      expect(at(3, 59), PuffState.sleepy);
      expect(at(4, 0), PuffState.waking);
      expect(at(7, 59), PuffState.waking);
      expect(at(8, 0), PuffState.idle);
    });
  });

  group('morningLight', () {
    final today = DateTime.utc(2026, 12, 1);
    final ended = [manualNight(today)];
    const window = Duration(minutes: 30);
    final sun = SunDay(
      sunrise: DateTime(2026, 12, 1, 8, 9).toUtc(),
      sunset: DateTime(2026, 12, 1, 16, 37).toUtc(),
    );

    test('from waking until noon', () {
      expect(
        morningLight(
          DateTime(2026, 12, 1, 7, 12),
          defaultTargets,
          window,
          ended,
          sun,
        ),
        sun,
      );
      expect(
        morningLight(
          DateTime(2026, 12, 1, 11, 59),
          defaultTargets,
          window,
          ended,
          sun,
        ),
        sun,
      );
      expect(
        morningLight(
          DateTime(2026, 12, 1, 12),
          defaultTargets,
          window,
          ended,
          sun,
        ),
        isNull,
      );
    });

    test('not before today\'s night has ended, nor in one cut off while it '
        'may go on', () {
      final at = DateTime(2026, 12, 6, 6, 29);
      expect(morningLight(at, defaultTargets, window, const [], sun), isNull);
      final cutOff = [phoneNight(epochs: 400, end: null)];
      expect(morningLight(at, defaultTargets, window, cutOff, sun), isNull);
      final wake = DateTime(2026, 12, 6, 6, 30);
      expect(morningLight(wake, defaultTargets, window, cutOff, sun), sun);
    });

    test('hidden in polar day or night and without the sun', () {
      final at = DateTime(2026, 12, 1, 9);
      expect(
        morningLight(
          at,
          defaultTargets,
          window,
          ended,
          const SunDay(polar: Polar.day),
        ),
        isNull,
      );
      expect(morningLight(at, defaultTargets, window, ended, null), isNull);
    });
  });
}
