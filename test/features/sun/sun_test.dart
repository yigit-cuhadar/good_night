import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/forge_sun.dart';
import 'package:good_night/features/sun/data/device_sun_repository.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/sun/domain/sun_repository.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:good_night/features/sun/presentation/sun_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockLocator extends Mock implements Locator {}

class _MockSunRepository extends Mock implements SunRepository {}

/// Sydney, as its time zone places it.
const _sydney = Place(
  latitude: -33.8667,
  longitude: 151.2167,
  source: PlaceSource.timeZone,
);

void main() {
  group('DeviceSunRepository', () {
    test("gives the time zone's place", () async {
      final locator = _MockLocator();
      when(locator.timeZonePlace).thenAnswer((_) async => _sydney);
      final place = await DeviceSunRepository(locator).timeZonePlace();
      expect(place.valueOrNull, _sydney);
    });

    test('wraps a failure', () async {
      final locator = _MockLocator();
      when(locator.timeZonePlace).thenThrow(Exception('no zone'));
      final place = await DeviceSunRepository(locator).timeZonePlace();
      expect(place.isOk, isFalse);
    });
  });

  group('Sky', () {
    test('without a place: no sun, the moon seen from the north', () {
      final at = DateTime.utc(2026, 12, 18, 21);
      expect(const Sky().on(at), isNull);
      expect(const Sky().moonAt(at), MoonPhase.at(at, latitude: 0));
    });

    test("with a place: its sun, and the moon's lit side flips south", () {
      final at = DateTime.utc(2026, 12, 18, 21);
      const sky = Sky(place: _sydney);
      expect(sky.on(at)?.sunrise, isNotNull);
      expect(
        sky.moonAt(at).litOnRight,
        isNot(const Sky().moonAt(at).litOnRight),
      );
    });
  });

  group('SunCubit', () {
    late _MockSunRepository repository;
    setUp(() => repository = _MockSunRepository());

    blocTest<SunCubit, SunState>(
      "takes the time zone's place",
      setUp: () =>
          when(repository.timeZonePlace)
              .thenAnswer((_) async => const Ok(_sydney)),
      build: () => SunCubit(LocateSky(repository)),
      act: (cubit) => cubit.refresh(),
      expect: () => [const SunState(sky: Sky(place: _sydney))],
    );

    blocTest<SunCubit, SunState>(
      'keeps the sky without a place when it cannot be found',
      setUp: () =>
          when(repository.timeZonePlace)
              .thenAnswer((_) async => const Err(UnknownFailure('no zone'))),
      build: () => SunCubit(LocateSky(repository)),
      act: (cubit) => cubit.refresh(),
      expect: () => <SunState>[],
    );
  });
}
