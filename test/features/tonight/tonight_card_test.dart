import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/tonight/presentation/tonight_cubit.dart';
import 'package:good_night/features/tonight/presentation/tonight_moment.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';

class _MockGetTargets extends Mock implements GetSleepTargets {}

class _MockWatchNights extends Mock implements WatchNightsSince {}

void main() {
  const targets = defaultSleepTargets; // Wake at 07:00.
  final today = manualNight(DateTime.utc(2026, 12, 6));
  final yesterday = manualNight(DateTime.utc(2026, 12, 5));
  DateTime at(int hour, int minute) => DateTime(2026, 12, 6, hour, minute);

  group('last night\'s card', () {
    test('shows from an hour before the wake target until 18:00', () {
      expect(showsLastNight(at(5, 59), targets, [today]), isFalse);
      expect(showsLastNight(at(6, 0), targets, [today]), isTrue);
      expect(showsLastNight(at(17, 59), targets, [today]), isTrue);
      expect(showsLastNight(at(18, 0), targets, [today]), isFalse);
    });

    test('needs a night today', () {
      expect(showsLastNight(at(8, 0), targets, [yesterday]), isFalse);
    });
  });

  test('last night is yesterday\'s until the wake window, then today\'s', () {
    expect(lastNight(at(2, 0), targets, [today, yesterday]), yesterday);
    expect(lastNight(at(6, 0), targets, [today, yesterday]), today);
    expect(lastNight(at(22, 0), targets, [yesterday]), isNull);
  });

  group('TonightCubit', () {
    late _MockGetTargets getTargets;
    late _MockWatchNights watchNights;
    late StreamController<List<Night>> nights;

    setUp(() {
      getTargets = _MockGetTargets();
      watchNights = _MockWatchNights();
      nights = StreamController();
      when(() => watchNights(DateTime.utc(2026, 12, 5)))
          .thenAnswer((_) => nights.stream);
    });

    tearDown(() => unawaited(nights.close()));

    const own = SleepTargets(goalMinutes: 420, bedTime: 1380, wakeTime: 390);

    blocTest<TonightCubit, TonightState>(
      'follows the targets and the last two days\' nights',
      setUp: () =>
          when(() => getTargets()).thenAnswer((_) async => const Ok(own)),
      build: () => TonightCubit(getTargets, watchNights, now: () => at(7, 0)),
      act: (cubit) async {
        await cubit.start();
        nights.add([today, yesterday]);
      },
      expect: () => [
        const TonightState(targets: own),
        TonightState(targets: own, nights: [today, yesterday]),
      ],
    );

    blocTest<TonightCubit, TonightState>(
      'failed targets keep the defaults',
      setUp: () =>
          when(() => getTargets())
              .thenAnswer((_) async => const Err(UnknownFailure('x'))),
      build: () => TonightCubit(getTargets, watchNights, now: () => at(7, 0)),
      act: (cubit) async {
        await cubit.start();
        nights.add([today]);
      },
      expect: () => [
        TonightState(nights: [today]),
      ],
    );
  });
}
