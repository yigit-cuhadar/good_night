import 'package:flutter_test/flutter_test.dart';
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
}
