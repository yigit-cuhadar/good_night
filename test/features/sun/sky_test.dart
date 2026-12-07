import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/sun/domain/sky.dart';

/// Sydney, as its time zone places it.
const _sydney = Place(
  latitude: -33.8667,
  longitude: 151.2167,
  source: PlaceSource.timeZone,
);

/// Lisbon, as its time zone places it.
const _lisbon = Place(
  latitude: 38.7167,
  longitude: -9.1333,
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

  group('zoneCity', () {
    test("the database's city of a zone", () {
      expect(zoneCity('Europe/Lisbon'), 'Lisbon');
      expect(zoneCity('America/New_York'), 'New York');
      expect(zoneCity('America/Argentina/Buenos_Aires'), 'Buenos Aires');
    });

    test('none for a zone without a place', () {
      expect(zoneCity('Etc/UTC'), isNull);
      expect(zoneCity('Mars/Olympus'), isNull);
    });
  });

  group('day length', () {
    test("Lisbon's year: short in December, long in June", () {
      final year = dayLengthsOfYear(_lisbon, 2026);
      expect(year, hasLength(49));
      final december = dayLength(sunOfPlace(_lisbon, DateTime(2026, 12, 7)));
      expect(december.inMinutes, inInclusiveRange(9 * 60 + 25, 9 * 60 + 45));
      expect(year.first < year[24], isTrue);
      expect(year.last < year[24], isTrue);
    });

    test('polar day is the whole day, polar night none', () {
      const tromso = Place(
        latitude: 69.65,
        longitude: 18.96,
        source: PlaceSource.timeZone,
      );
      expect(
        dayLength(sunOfPlace(tromso, DateTime(2026, 6, 21))),
        const Duration(days: 1),
      );
      expect(
        dayLength(sunOfPlace(tromso, DateTime(2026, 12, 21))),
        Duration.zero,
      );
    });
  });
}
