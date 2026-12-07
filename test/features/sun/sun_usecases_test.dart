import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/sun/domain/sun_repository.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

import 'sun_fakes.dart';

class _MockSun extends Mock implements SunRepository {}

const _fix = Place(
  latitude: 41.05,
  longitude: 29.0,
  source: PlaceSource.location,
);
const _failed = Err<Never>(UnknownFailure('no fix'));

void main() {
  late _MockSun sun;

  setUpAll(() => registerFallbackValue(istanbul));

  setUp(() {
    sun = _MockSun();
    when(() => sun.keep(any())).thenAnswer((_) async => const Ok(null));
    when(() => sun.timeZonePlace()).thenAnswer((_) async => const Ok(istanbul));
    when(() => sun.kept()).thenAnswer((_) async => const Ok(null));
    when(() => sun.fix()).thenAnswer((_) async => const Ok(_fix));
  });

  void accessIs(LocationAccess access) =>
      when(() => sun.access()).thenAnswer((_) async => Ok(access));

  group('LocateSky', () {
    Future<Sky> locate() async => (await LocateSky(sun)()).valueOrNull!;

    test('allowed: a fix, kept', () async {
      accessIs(LocationAccess.allowed);
      expect(
        await locate(),
        const Sky(access: LocationAccess.allowed, place: _fix),
      );
      verify(() => sun.keep(_fix)).called(1);
      verifyNever(() => sun.timeZonePlace());
    });

    test('allowed without a fix: the last fix kept', () async {
      accessIs(LocationAccess.allowed);
      when(() => sun.fix()).thenAnswer((_) async => _failed);
      when(() => sun.kept()).thenAnswer((_) async => const Ok(_fix));
      expect((await locate()).place, _fix);
      verifyNever(() => sun.timeZonePlace());
    });

    test('allowed without a fix or a kept fix: the time zone', () async {
      accessIs(LocationAccess.allowed);
      when(() => sun.fix()).thenAnswer((_) async => _failed);
      when(() => sun.kept()).thenAnswer((_) async => const Ok(istanbul));
      expect((await locate()).place, istanbul);
    });

    for (final access in [
      LocationAccess.askable,
      LocationAccess.refused,
      LocationAccess.off,
    ]) {
      test('${access.name}: the time zone, never a kept fix', () async {
        accessIs(access);
        when(() => sun.kept()).thenAnswer((_) async => const Ok(_fix));
        expect(await locate(), Sky(access: access, place: istanbul));
        verifyNever(() => sun.fix());
        verify(() => sun.keep(istanbul)).called(1);
      });
    }

    test('a zone without a place: no place, the kept one forgotten', () async {
      accessIs(LocationAccess.refused);
      when(() => sun.kept()).thenAnswer((_) async => const Ok(istanbul));
      when(() => sun.timeZonePlace()).thenAnswer((_) async => const Ok(null));
      expect((await locate()).place, isNull);
      verify(() => sun.keep(null)).called(1);
    });

    test('a place not kept is still used', () async {
      accessIs(LocationAccess.allowed);
      when(() => sun.keep(any()))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      expect((await locate()).place, _fix);
    });

    test('an unreadable access fails', () async {
      when(() => sun.access())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      expect((await LocateSky(sun)()).isOk, isFalse);
    });
  });

  group('SunOfDay', () {
    test('the sun of the day at the kept place', () async {
      when(() => sun.kept()).thenAnswer((_) async => const Ok(istanbul));
      final day = DateTime.utc(2026, 12, 5);
      expect((await SunOfDay(sun)(day)).valueOrNull, sunOfPlace(istanbul, day));
    });

    test('null before any place', () async {
      expect((await SunOfDay(sun)(DateTime.utc(2026, 12, 5))).isOk, isTrue);
      expect(
        (await SunOfDay(sun)(DateTime.utc(2026, 12, 5))).valueOrNull,
        isNull,
      );
    });
  });

  group('AllowLocation', () {
    setUp(() {
      when(() => sun.request())
          .thenAnswer((_) async => const Ok(LocationAccess.allowed));
      when(() => sun.openAppSettings()).thenAnswer((_) async => const Ok(null));
      when(() => sun.openLocationSettings())
          .thenAnswer((_) async => const Ok(null));
    });

    test('askable: the prompt', () async {
      accessIs(LocationAccess.askable);
      expect((await AllowLocation(sun)()).isOk, isTrue);
      verify(() => sun.request()).called(1);
      verifyNever(() => sun.openAppSettings());
    });

    test('refused: the app\'s settings', () async {
      accessIs(LocationAccess.refused);
      await AllowLocation(sun)();
      verify(() => sun.openAppSettings()).called(1);
      verifyNever(() => sun.request());
    });

    test('services off: the location settings', () async {
      accessIs(LocationAccess.off);
      await AllowLocation(sun)();
      verify(() => sun.openLocationSettings()).called(1);
    });

    test('allowed: nothing', () async {
      accessIs(LocationAccess.allowed);
      expect((await AllowLocation(sun)()).isOk, isTrue);
      verifyNever(() => sun.request());
      verifyNever(() => sun.openAppSettings());
    });
  });

  test('sunOfNight is null when the sun cannot be read', () async {
    final sunOfDay = MockSunOfDay();
    registerFallbackValue(DateTime(0));
    when(() => sunOfDay(any()))
        .thenAnswer((_) async => const Err(UnknownFailure('x')));
    expect(await sunOfNight(sunOfDay, DateTime.utc(2026, 12, 5)), isNull);
  });
}
