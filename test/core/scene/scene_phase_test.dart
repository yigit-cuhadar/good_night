import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/core/scene/scene_phase.dart';

int _m(int h, [int min = 0]) => h * 60 + min;

void main() {
  ScenePhase at(int minute, {required int bed, required int wake}) =>
      scenePhaseAt(minute, bedtime: bed, wake: wake);

  group('bed 23:00, wake 07:00', () {
    final bed = _m(23);
    final wake = _m(7);

    test('day until 18:00, dusk from 18:00', () {
      expect(at(_m(17, 59), bed: bed, wake: wake), ScenePhase.day);
      expect(at(_m(18), bed: bed, wake: wake), ScenePhase.dusk);
      expect(at(_m(22, 59), bed: bed, wake: wake), ScenePhase.dusk);
    });

    test('night from bedtime to an hour before waking', () {
      expect(at(_m(23), bed: bed, wake: wake), ScenePhase.night);
      expect(at(0, bed: bed, wake: wake), ScenePhase.night);
      expect(at(_m(5, 59), bed: bed, wake: wake), ScenePhase.night);
    });

    test('dawn from an hour before waking to three hours after', () {
      expect(at(_m(6), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(7), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(9, 59), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(10), bed: bed, wake: wake), ScenePhase.day);
    });
  });

  group('bed after midnight (01:00, wake 08:30)', () {
    final bed = _m(1);
    final wake = _m(8, 30);

    test('dusk runs through midnight', () {
      expect(at(_m(18), bed: bed, wake: wake), ScenePhase.dusk);
      expect(at(_m(23, 59), bed: bed, wake: wake), ScenePhase.dusk);
      expect(at(0, bed: bed, wake: wake), ScenePhase.dusk);
      expect(at(_m(0, 59), bed: bed, wake: wake), ScenePhase.dusk);
    });

    test('night, dawn and day after it', () {
      expect(at(_m(1), bed: bed, wake: wake), ScenePhase.night);
      expect(at(_m(7, 29), bed: bed, wake: wake), ScenePhase.night);
      expect(at(_m(7, 30), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(11, 29), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(11, 30), bed: bed, wake: wake), ScenePhase.day);
      expect(at(_m(17, 59), bed: bed, wake: wake), ScenePhase.day);
    });
  });

  test('bedtime at 18:00 has no dusk', () {
    expect(at(_m(18), bed: _m(18), wake: _m(6)), ScenePhase.night);
  });

  group('a computed bed before 19:00 (18:30, wake 05:00)', () {
    final bed = _m(18, 30);
    final wake = _m(5);

    test('half an hour of dusk, then night until 04:00', () {
      expect(at(_m(17, 59), bed: bed, wake: wake), ScenePhase.day);
      expect(at(_m(18), bed: bed, wake: wake), ScenePhase.dusk);
      expect(at(_m(18, 29), bed: bed, wake: wake), ScenePhase.dusk);
      expect(at(_m(18, 30), bed: bed, wake: wake), ScenePhase.night);
      expect(at(_m(3, 59), bed: bed, wake: wake), ScenePhase.night);
    });

    test('dawn from 04:00 to 08:00, then day', () {
      expect(at(_m(4), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(7, 59), bed: bed, wake: wake), ScenePhase.dawn);
      expect(at(_m(8), bed: bed, wake: wake), ScenePhase.day);
    });
  });

  test('a bedtime before 18:00 has day until bed and no dusk', () {
    expect(at(_m(17, 29), bed: _m(17, 30), wake: _m(4)), ScenePhase.day);
    expect(at(_m(17, 30), bed: _m(17, 30), wake: _m(4)), ScenePhase.night);
    expect(at(_m(18), bed: _m(17, 30), wake: _m(4)), ScenePhase.night);
  });

  group('under the real sun', () {
    // London on 21 December, local times: civil dawn 07:26, sunrise 08:04,
    // sunset 15:53, civil dusk 16:32.
    final december = SunDay(
      civilDawn: DateTime(2026, 12, 21, 7, 26),
      sunrise: DateTime(2026, 12, 21, 8, 4),
      sunset: DateTime(2026, 12, 21, 15, 53),
      civilDusk: DateTime(2026, 12, 21, 16, 32),
    );
    DateTime dec(int h, [int m = 0]) => DateTime(2026, 12, 21, h, m);
    ScenePhase sky(DateTime now) =>
        skyPhaseAt(now, december, bedtime: _m(23), wake: _m(7));

    test('the sky follows sunset and sunrise, not the targets', () {
      expect(sky(dec(3)), ScenePhase.night);
      // An hour before waking comes before civil dawn.
      expect(sky(dec(5, 59)), ScenePhase.night);
      expect(sky(dec(6)), ScenePhase.firstLight);
      expect(sky(dec(8, 3)), ScenePhase.firstLight);
      expect(sky(dec(8, 4)), ScenePhase.dawn);
      expect(sky(dec(9, 4)), ScenePhase.day);
      expect(sky(dec(15, 23)), ScenePhase.dusk);
      expect(sky(dec(16, 32)), ScenePhase.night);
      // Targets alone would still say dusk at 20:00.
      expect(sky(dec(20)), ScenePhase.night);
    });

    test('civil dawn before the hour before waking starts first light', () {
      final june = SunDay(
        civilDawn: DateTime(2026, 6, 21, 3, 57),
        sunrise: DateTime(2026, 6, 21, 4, 43),
        sunset: DateTime(2026, 6, 21, 21, 21),
        civilDusk: DateTime(2026, 6, 21, 22, 6),
      );
      ScenePhase at(int h, int m) => skyPhaseAt(
        DateTime(2026, 6, 21, h, m),
        june,
        bedtime: _m(23),
        wake: _m(7),
      );
      expect(at(3, 56), ScenePhase.night);
      expect(at(3, 57), ScenePhase.firstLight);
      expect(at(4, 43), ScenePhase.dawn);
      expect(at(19, 0), ScenePhase.day);
      expect(at(21, 0), ScenePhase.dusk);
      expect(at(22, 6), ScenePhase.night);
    });

    test('without a sun, or in polar night, the targets move the sky', () {
      expect(
        skyPhaseAt(dec(20), null, bedtime: _m(23), wake: _m(7)),
        ScenePhase.dusk,
      );
      expect(
        skyPhaseAt(
          dec(20),
          const SunDay(polar: Polar.night),
          bedtime: _m(23),
          wake: _m(7),
        ),
        ScenePhase.dusk,
      );
    });

    test('Sleep mode rests on night, first light or the risen sun', () {
      expect(sleepPhaseAt(dec(2), december, wake: _m(7)), ScenePhase.night);
      expect(
        sleepPhaseAt(dec(6, 30), december, wake: _m(7)),
        ScenePhase.firstLight,
      );
      expect(sleepPhaseAt(dec(8, 30), december, wake: _m(7)), ScenePhase.dawn);
      expect(sleepPhaseAt(dec(6, 30), null, wake: _m(7)), ScenePhase.night);
    });
  });

  group('the moon\'s arc, bed 23:00 to wake 07:00', () {
    double arc(DateTime now, {DateTime? end}) =>
        moonArcAt(now, bedtime: _m(23), wake: _m(7), end: end);

    test('waits on the left before bedtime', () {
      expect(arc(DateTime(2026, 12, 17, 18)), 0);
      expect(arc(DateTime(2026, 12, 17, 22, 59)), 0);
    });

    test('crosses the night across midnight', () {
      expect(arc(DateTime(2026, 12, 17, 23)), 0);
      expect(arc(DateTime(2026, 12, 18, 1)), closeTo(.25, 1e-9));
      expect(arc(DateTime(2026, 12, 18, 3)), closeTo(.5, 1e-9));
      expect(arc(DateTime(2026, 12, 18, 7)), 1);
    });

    test('sets at the alarm when one is given', () {
      final alarm = DateTime(2026, 12, 18, 6);
      expect(arc(DateTime(2026, 12, 18, 2, 30), end: alarm), closeTo(.5, 1e-9));
      expect(arc(DateTime(2026, 12, 18, 6), end: alarm), 1);
      expect(arc(DateTime(2026, 12, 18, 6, 20), end: alarm), 1);
      expect(arc(DateTime(2026, 12, 17, 22), end: alarm), 0);
    });

    test('after waking it looks to the next night', () {
      expect(arc(DateTime(2026, 12, 18, 7, 1)), 0);
    });
  });

  group('Sleep mode started before sunset', () {
    test(
      'a December afternoon is night; only the morning is the risen sun',
      () {
        final december = SunDay(
          civilDawn: DateTime(2026, 12, 21, 7, 26),
          sunrise: DateTime(2026, 12, 21, 8, 4),
          sunset: DateTime(2026, 12, 21, 15, 53),
          civilDusk: DateTime(2026, 12, 21, 16, 32),
        );
        ScenePhase at(int h) =>
            sleepPhaseAt(DateTime(2026, 12, 21, h), december, wake: _m(7));
        expect(at(15), ScenePhase.night);
        expect(at(10), ScenePhase.dawn);
      },
    );

    test('a white night in the north: night from the evening on', () {
      // Helsinki on 21 June: the sun sets at 22:50 and never goes 6°
      // below the horizon.
      final june = SunDay(
        sunrise: DateTime(2026, 6, 21, 3, 54),
        sunset: DateTime(2026, 6, 21, 22, 50),
      );
      ScenePhase at(int h, [int m = 0]) =>
          sleepPhaseAt(DateTime(2026, 6, 21, h, m), june, wake: _m(7));
      expect(
        sunPhaseAt(DateTime(2026, 6, 21, 22), june, wake: _m(7)),
        ScenePhase.day,
      );
      expect(at(22), ScenePhase.night);
      expect(at(23, 30), ScenePhase.night);
      expect(at(1), ScenePhase.night);
      expect(at(2, 54), ScenePhase.firstLight);
      expect(at(4), ScenePhase.dawn);
    });
  });

  group("last evening's sun past midnight", () {
    // Far west in its zone: the sun of 21 June sets at 23:42 and civil dusk
    // comes at 00:42; the next evening's a minute later.
    final june22 = SunDay(
      civilDawn: DateTime(2026, 6, 22, 4, 20),
      sunrise: DateTime(2026, 6, 22, 5, 20),
      sunset: DateTime(2026, 6, 22, 23, 43),
      civilDusk: DateTime(2026, 6, 23, 0, 43),
    );
    ScenePhase at(int h, int m) =>
        sunPhaseAt(DateTime(2026, 6, 22, h, m), june22, wake: _m(7));

    test('civil dusk after midnight is still dusk', () {
      expect(at(0, 20), ScenePhase.dusk);
      expect(at(0, 43), ScenePhase.night);
    });

    test('a sunset after midnight is still the evening', () {
      final late = SunDay(
        civilDawn: DateTime(2026, 6, 22, 4, 50),
        sunrise: DateTime(2026, 6, 22, 5, 50),
        sunset: DateTime(2026, 6, 23, 0, 10),
        civilDusk: DateTime(2026, 6, 23, 1, 10),
      );
      ScenePhase lateAt(int h, int m) =>
          sunPhaseAt(DateTime(2026, 6, 22, h, m), late, wake: _m(7));
      expect(lateAt(0, 5), ScenePhase.dusk);
      expect(lateAt(1, 10), ScenePhase.night);
      expect(lateAt(23, 30), ScenePhase.day);
      expect(lateAt(23, 45), ScenePhase.dusk);
    });
  });

  group('a wake within an hour after midnight (00:30)', () {
    final december = SunDay(
      civilDawn: DateTime(2026, 12, 21, 7, 26),
      sunrise: DateTime(2026, 12, 21, 8, 4),
      sunset: DateTime(2026, 12, 21, 15, 53),
      civilDusk: DateTime(2026, 12, 21, 16, 32),
    );
    ScenePhase at(int h, int m) =>
        sunPhaseAt(DateTime(2026, 12, 21, h, m), december, wake: 30);

    test('first light comes at 23:30 the evening before', () {
      expect(at(23, 0), ScenePhase.night);
      expect(at(23, 30), ScenePhase.firstLight);
      expect(at(0, 10), ScenePhase.firstLight);
      expect(
        sleepPhaseAt(DateTime(2026, 12, 21, 23, 45), december, wake: 30),
        ScenePhase.firstLight,
      );
    });

    test('the moon sets at 00:30', () {
      final arc = moonArcAt(
        DateTime(2026, 12, 22, 0, 30),
        bedtime: _m(17),
        wake: 30,
      );
      expect(arc, 1);
    });
  });

  test('the moon keeps real time across a change of the clocks', () {
    // Europe springs forward on 29 March 2026, the US on 8 March; on any
    // zone the arc is the share of real time gone since bedtime.
    for (final day in [DateTime(2026, 3, 29), DateTime(2026, 3, 8)]) {
      final bed = DateTime(day.year, day.month, day.day - 1, 23);
      final wake = DateTime(day.year, day.month, day.day, 7);
      final night = wake.difference(bed);
      final springs = wake.timeZoneOffset != bed.timeZoneOffset;
      expect(night, springs ? const Duration(hours: 7) : night);
      final now = wake.subtract(const Duration(hours: 1));
      expect(
        moonArcAt(now, bedtime: _m(23), wake: _m(7)),
        closeTo(1 - 3600 / night.inSeconds, 1e-9),
      );
      expect(moonArcAt(wake, bedtime: _m(23), wake: _m(7)), 1);
      expect(moonArcAt(bed, bedtime: _m(23), wake: _m(7)), 0);
    }
  });
}
