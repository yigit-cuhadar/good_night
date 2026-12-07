import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/tonight/presentation/tonight_cubit.dart';
import 'package:good_night/features/tonight/presentation/tonight_moment.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';

class _MockWatchTargets extends Mock implements WatchSleepTargets {}

class _MockWatchBedTime extends Mock implements WatchTargetBedTime {}

class _MockWatchNights extends Mock implements WatchNightsSince {}

void main() {
  const targets = defaultTargets; // Wake at 07:00.
  final today = manualNight(DateTime.utc(2026, 12, 6));
  final yesterday = manualNight(DateTime.utc(2026, 12, 5));
  DateTime at(int hour, int minute) => DateTime(2026, 12, 6, hour, minute);

  group('last night\'s card', () {
    test('shows once today\'s night has ended, until 18:00', () {
      expect(showsLastNight(at(4, 30), [today]), isTrue);
      expect(showsLastNight(at(17, 59), [today]), isTrue);
      expect(showsLastNight(at(18, 0), [today]), isFalse);
    });

    test('needs a night today', () {
      expect(showsLastNight(at(8, 0), [yesterday]), isFalse);
    });
  });

  test('last night is today\'s once ended, else yesterday\'s until an hour '
      'before the wake target', () {
    expect(lastNight(at(4, 30), targets, [today, yesterday]), today);
    expect(lastNight(at(2, 0), targets, [yesterday]), yesterday);
    expect(lastNight(at(6, 0), targets, [yesterday]), isNull);
    expect(lastNight(at(22, 0), targets, [today, yesterday]), today);
  });

  group('TonightCubit', () {
    late _MockWatchTargets watchTargets;
    late _MockWatchBedTime watchBedTime;
    late _MockWatchNights watchNights;
    late StreamController<UserTargets> targets;
    late StreamController<int> bedTimes;
    late StreamController<List<Night>> nights;

    setUp(() {
      watchTargets = _MockWatchTargets();
      targets = StreamController();
      when(() => watchTargets()).thenAnswer((_) => targets.stream);
      watchBedTime = _MockWatchBedTime();
      watchNights = _MockWatchNights();
      bedTimes = StreamController();
      nights = StreamController();
      when(() => watchBedTime()).thenAnswer((_) => bedTimes.stream);
      when(() => watchNights(DateTime.utc(2026, 12, 5)))
          .thenAnswer((_) => nights.stream);
    });

    tearDown(() {
      unawaited(bedTimes.close());
      unawaited(targets.close());
      unawaited(nights.close());
    });

    TonightCubit build() => TonightCubit(
      watchTargets,
      watchBedTime,
      watchNights,
      now: () => at(7, 0),
    );

    const own = UserTargets(goalMinutes: 420, wakeTime: 390);

    blocTest<TonightCubit, TonightState>(
      'follows the targets as they change and the last two days\' nights',
      build: build,
      act: (cubit) async {
        await cubit.start();
        targets.add(own);
        await pumpEventQueue();
        nights.add([today, yesterday]);
        await pumpEventQueue();
        targets.add(defaultTargets);
      },
      expect: () => [
        TonightState(targets: own),
        TonightState(targets: own, nights: [today, yesterday]),
        TonightState(nights: [today, yesterday]),
      ],
    );

    blocTest<TonightCubit, TonightState>(
      'shows the computed bed time, 22:30 by default, as the window moves it',
      build: build,
      act: (cubit) async {
        await cubit.start();
        bedTimes
          ..add(22 * 60 + 30)
          ..add(22 * 60 + 15);
        await pumpEventQueue();
      },
      verify: (cubit) => expect(cubit.state.bedTime, 22 * 60 + 15),
    );

    test('starts on the default bed time, not wake less the goal (23:00)', () {
      expect(TonightState().bedTime, 22 * 60 + 30);
    });

    blocTest<TonightCubit, TonightState>(
      'failed targets keep the defaults',
      build: build,
      act: (cubit) async {
        await cubit.start();
        targets.addError(const UnknownFailure('x'));
        await pumpEventQueue();
        nights.add([today]);
      },
      expect: () => [
        TonightState(nights: [today]),
      ],
    );
  });

  // A night recovered at launch, or saved from another screen, is stored
  // after Tonight has loaded.
  test('a night saved after Tonight loaded shows at once', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final store = DriftNightRepository(db);
    final watchTargets = _MockWatchTargets();
    when(() => watchTargets()).thenAnswer((_) => Stream.value(targets));
    final watchBedTime = _MockWatchBedTime();
    when(() => watchBedTime()).thenAnswer((_) => const Stream.empty());
    final cubit = TonightCubit(
      watchTargets,
      watchBedTime,
      WatchNightsSince(store),
      now: () => at(1, 8),
    );
    addTearDown(cubit.close);

    await cubit.start();
    await pumpEventQueue();
    expect(cubit.state.nights, isEmpty);

    final shown = expectLater(
      cubit.stream,
      emits(TonightState(nights: [today])),
    );
    await store.save(today);
    await shown;
  });
}
