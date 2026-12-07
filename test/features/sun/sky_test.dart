import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/sun/domain/sky.dart';

/// Sydney, as its time zone places it.
const _sydney = Place(
  latitude: -33.8667,
  longitude: 151.2167,
  source: PlaceSource.timeZone,
);

void main() {
  test('without a place: no sun, the moon seen from the north', () {
    final at = DateTime.utc(2026, 12, 18, 21);
    expect(const Sky().on(at), isNull);
    expect(const Sky().moonAt(at), MoonPhase.at(at, latitude: 0));
  });

  test("with a place: its sun, and the moon's lit side flips south", () {
    final at = DateTime.utc(2026, 12, 18, 21);
    const sky = Sky(place: _sydney);
    expect(sky.on(at)?.sunrise, isNotNull);
    expect(sky.moonAt(at).litOnRight, isNot(const Sky().moonAt(at).litOnRight));
  });
}
