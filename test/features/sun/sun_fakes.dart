import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

class MockSunOfDay extends Mock implements SunOfDay {}

class MockOpenAppSettings extends Mock implements OpenAppSettings {}

/// Istanbul, as the time zone gives it.
const istanbul = Place(
  latitude: 41.0167,
  longitude: 28.9667,
  source: PlaceSource.timeZone,
);

/// A [SunOfDay] that knows no place yet.
MockSunOfDay noSun() {
  registerFallbackValue(DateTime(0));
  final sun = MockSunOfDay();
  when(() => sun(any())).thenAnswer((_) async => const Ok(null));
  return sun;
}

/// A [SunOfDay] at [place].
MockSunOfDay sunAt(Place place) {
  registerFallbackValue(DateTime(0));
  final sun = MockSunOfDay();
  when(() => sun(any())).thenAnswer(
    (i) async => Ok(sunOfPlace(place, i.positionalArguments.first as DateTime)),
  );
  return sun;
}
