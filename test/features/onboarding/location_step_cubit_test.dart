import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/onboarding/presentation/location_step_cubit.dart';
import 'package:good_night/features/onboarding/presentation/steps/location_step.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../sun/sun_fakes.dart';

class _MockLocate extends Mock implements LocateSky {}

class _MockAllow extends Mock implements AllowLocation {}

class _MockAccess extends Mock implements GetLocationAccess {}

class _MockCity extends Mock implements TimeZoneCity {}

const _oslo = Place(
  latitude: 59.9,
  longitude: 10.75,
  source: PlaceSource.location,
);
const _askable = Sky(access: LocationAccess.askable, place: lisbon);
const _refused = Sky(access: LocationAccess.refused, place: lisbon);
const _allowed = Sky(access: LocationAccess.allowed, place: _oslo);
const _failure = UnknownFailure('no');

void main() {
  late _MockLocate locate;
  late _MockAllow allow;
  late _MockAccess access;
  late _MockCity city;

  setUp(() {
    locate = _MockLocate();
    allow = _MockAllow();
    access = _MockAccess();
    city = _MockCity();
    when(() => locate()).thenAnswer((_) async => const Ok(_askable));
    when(() => allow(PermissionWhere.onboarding))
        .thenAnswer((_) async => const Ok(null));
    when(() => access())
        .thenAnswer((_) async => const Ok(LocationAccess.refused));
    when(() => city()).thenAnswer((_) async => const Ok('Lisbon'));
  });

  LocationStepCubit build() => LocationStepCubit(locate, allow, access, city);

  blocTest<LocationStepCubit, LocationStepState>(
    'before the ask, the sky is the time zone estimate',
    build: build,
    act: (cubit) => cubit.load(),
    expect: () => [const LocationStepState(sky: _askable)],
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'already refused on entry: opens on the refusal, without asking',
    build: build,
    act: (cubit) {
      when(() => locate()).thenAnswer((_) async => const Ok(_refused));
      return cubit.load();
    },
    expect: () => [
      const LocationStepState(
        sky: _refused,
        answer: LocationAnswer.refused,
        city: 'Lisbon',
      ),
    ],
    verify: (_) => verifyNever(() => allow(PermissionWhere.onboarding)),
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'location services off on entry: opens on the refusal',
    build: build,
    act: (cubit) {
      when(() => locate()).thenAnswer(
        (_) async => const Ok(Sky(access: LocationAccess.off, place: lisbon)),
      );
      return cubit.load();
    },
    expect: () => [
      const LocationStepState(
        sky: Sky(access: LocationAccess.off, place: lisbon),
        answer: LocationAnswer.refused,
        city: 'Lisbon',
      ),
    ],
    verify: (_) => verifyNever(() => allow(PermissionWhere.onboarding)),
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'an unreadable access on entry keeps the ask',
    build: build,
    act: (cubit) {
      when(() => locate())
          .thenAnswer((_) async => const Ok(Sky(place: lisbon)));
      return cubit.load();
    },
    expect: () => [const LocationStepState(sky: Sky(place: lisbon))],
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'allowed: answered at once, without waiting for a fix or a city',
    build: build,
    seed: () => const LocationStepState(sky: _askable),
    act: (cubit) {
      when(() => access())
          .thenAnswer((_) async => const Ok(LocationAccess.allowed));
      return cubit.allow();
    },
    expect: () => [
      const LocationStepState(sky: _askable, asking: true),
      const LocationStepState(sky: _askable, answer: LocationAnswer.allowed),
    ],
    verify: (_) {
      verify(() => allow(PermissionWhere.onboarding)).called(1);
      verifyNever(() => locate());
      verifyNever(() => city());
    },
  );

  blocTest<LocationStepCubit, LocationStepState>(
    "refused: the time zone's estimate and its city",
    build: build,
    seed: () => const LocationStepState(sky: _askable),
    act: (cubit) => cubit.allow(),
    expect: () => [
      const LocationStepState(sky: _askable, asking: true),
      const LocationStepState(
        sky: _askable,
        answer: LocationAnswer.refused,
        city: 'Lisbon',
      ),
    ],
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'an ask that failed, an access not read, a zone without a city: '
    'refused, no city',
    build: build,
    seed: () => const LocationStepState(sky: _askable),
    act: (cubit) {
      when(() => allow(PermissionWhere.onboarding))
          .thenAnswer((_) async => const Err(_failure));
      when(() => access()).thenAnswer((_) async => const Err(_failure));
      when(() => city()).thenAnswer((_) async => const Ok(null));
      return cubit.allow();
    },
    expect: () => [
      const LocationStepState(sky: _askable, asking: true),
      const LocationStepState(sky: _askable, answer: LocationAnswer.refused),
    ],
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'already allowed: the ask moves on without a prompt of its own',
    build: build,
    act: (cubit) async {
      when(() => locate()).thenAnswer((_) async => const Ok(_allowed));
      when(() => access())
          .thenAnswer((_) async => const Ok(LocationAccess.allowed));
      await cubit.load();
      await cubit.allow();
    },
    expect: () => [
      const LocationStepState(sky: _allowed),
      const LocationStepState(sky: _allowed, asking: true),
      const LocationStepState(sky: _allowed, answer: LocationAnswer.allowed),
    ],
  );

  blocTest<LocationStepCubit, LocationStepState>(
    'an answered ask is not asked again',
    build: build,
    seed: () => const LocationStepState(
      sky: _refused,
      answer: LocationAnswer.refused,
      city: 'Lisbon',
    ),
    act: (cubit) => cubit.allow(),
    expect: () => <LocationStepState>[],
    verify: (_) => verifyNever(() => allow(PermissionWhere.onboarding)),
  );

  group('the note once refused', () {
    test('names the time zone city and the Settings path', () {
      expect(
        refusedNote(currentLocalizations(), 'Lisbon'),
        'That works too. Sunrise and sunset will come from your time zone, '
        'Lisbon. Settings › Sun times can use your location later.',
      );
    });

    test('a zone without a city gives no times, so names none', () {
      expect(
        refusedNote(currentLocalizations(), null),
        'That works too. Settings › Sun times can use your location later.',
      );
    });
  });
}
