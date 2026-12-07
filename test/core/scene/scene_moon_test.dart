import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:good_night/core/scene/sky_bodies.dart';

void main() {
  MoonPhase phase(double illumination, {bool litOnRight = true}) =>
      MoonPhase(illumination: illumination, angle: 0, litOnRight: litOnRight);

  test('a new moon still draws the thinnest crescent', () {
    expect(SceneMoon.of(phase(0)).lit, SceneMoon.thinnest);
    expect(SceneMoon.of(phase(.05)).lit, SceneMoon.thinnest);
  });

  test('other phases keep their lit fraction and side', () {
    final moon = SceneMoon.of(phase(.7, litOnRight: false));
    expect(moon.lit, .7);
    expect(moon.litOnRight, isFalse);
    expect(SceneMoon.of(phase(1)).lit, 1);
  });

  test("the lit side follows the hemisphere for the night's real moon", () {
    final at = DateTime.utc(2026, 12, 18, 21);
    final north = SceneMoon.of(MoonPhase.at(at, latitude: 51.5));
    final south = SceneMoon.of(MoonPhase.at(at, latitude: -33.9));
    expect(north.lit, south.lit);
    expect(north.litOnRight, isNot(south.litOnRight));
  });

  group('the lit part', () {
    const r = 20.0;

    test('a crescent is a sliver on its lit side', () {
      final right = moonLitPath(r, const SceneMoon(lit: .12, litOnRight: true));
      expect(right.contains(const Offset(r * .9, 0)), isTrue);
      expect(right.contains(const Offset(r * .5, 0)), isFalse);
      expect(right.contains(const Offset(-r * .9, 0)), isFalse);
      final left = moonLitPath(r, const SceneMoon(lit: .12, litOnRight: false));
      expect(left.contains(const Offset(-r * .9, 0)), isTrue);
      expect(left.contains(const Offset(r * .9, 0)), isFalse);
    });

    test('past half it reaches over to the dark side', () {
      final gibbous = moonLitPath(
        r,
        const SceneMoon(lit: .8, litOnRight: true),
      ).getBounds();
      expect(gibbous.left, closeTo(-r * .6, .01));
    });

    test('a full moon is the whole disc', () {
      final full = moonLitPath(
        r,
        const SceneMoon(lit: 1, litOnRight: true),
      ).getBounds();
      expect(full.width, closeTo(2 * r, .01));
    });
  });
}
