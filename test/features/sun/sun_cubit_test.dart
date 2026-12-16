import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/sun/domain/sky.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:good_night/features/sun/presentation/sun_cubit.dart';
import 'package:mocktail/mocktail.dart';

import 'sun_fakes.dart';

class _MockLocate extends Mock implements LocateSky {}

class _MockAllow extends Mock implements AllowLocation {}

const _estimate = Sky(access: LocationAccess.refused, place: lisbon);
const _allowed = Sky(access: LocationAccess.allowed, place: lisbon);

void main() {
  late _MockLocate locate;
  late _MockAllow allow;

  setUp(() {
    locate = _MockLocate();
    allow = _MockAllow();
    when(() => locate()).thenAnswer((_) async => const Ok(_estimate));
    when(() => allow(PermissionWhere.settings))
        .thenAnswer((_) async => const Ok(null));
  });

  SunCubit build() => SunCubit(locate, allow);

  blocTest<SunCubit, SunState>(
    'finds the place; on the estimate, Settings asks again',
    build: build,
    act: (cubit) => cubit.refresh(),
    expect: () => [const SunState(sky: _estimate)],
    verify: (cubit) {
      expect(cubit.state.asks, isTrue);
      expect(cubit.state.estimated, isTrue);
      expect(cubit.state.on(DateTime(2026, 12, 5))?.sunrise, isNotNull);
    },
  );

  blocTest<SunCubit, SunState>(
    'allowing looks for the place again',
    build: build,
    act: (cubit) async {
      await cubit.refresh();
      when(() => locate()).thenAnswer((_) async => const Ok(_allowed));
      await cubit.allow();
    },
    expect: () => [
      const SunState(sky: _estimate),
      const SunState(sky: _allowed),
    ],
    verify: (cubit) {
      verify(() => allow(PermissionWhere.settings)).called(1);
      expect(cubit.state.asks, isFalse);
    },
  );

  blocTest<SunCubit, SunState>(
    'a failure keeps what was found',
    build: build,
    act: (cubit) async {
      await cubit.refresh();
      when(() => locate())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      await cubit.refresh();
    },
    expect: () => [const SunState(sky: _estimate)],
  );

  test('a refresh asked for while one runs runs once after it', () async {
    final first = Completer<Result<Sky>>();
    var calls = 0;
    when(() => locate()).thenAnswer((_) {
      calls++;
      return calls == 1 ? first.future : Future.value(const Ok(_allowed));
    });
    final cubit = build();
    final a = cubit.refresh();
    final b = cubit.refresh();
    final c = cubit.refresh();
    first.complete(const Ok(_estimate));
    await Future.wait([a, b, c]);
    expect(calls, 2);
    expect(cubit.state, const SunState(sky: _allowed));
    await cubit.close();
  });

  test('before the first look, nothing is asked or known', () {
    const state = SunState();
    expect(state.located, isFalse);
    expect(state.asks, isFalse);
    expect(state.on(DateTime(2026, 12, 5)), isNull);
  });

  test('a place without an access read shows, but nothing is asked', () {
    const state = SunState(sky: Sky(place: lisbon));
    expect(state.located, isTrue);
    expect(state.estimated, isTrue);
    expect(state.asks, isFalse);
  });
}
