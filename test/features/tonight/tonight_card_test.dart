import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/domain/sleep_plan.dart';
import 'package:good_night/features/tonight/presentation/tonight_cubit.dart';
import 'package:good_night/features/tonight/presentation/tonight_moment.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import '../tracked_night/night_logs.dart';

class _MockWatchTargets extends Mock implements WatchSleepTargets {}

class _MockWatchBedTime extends Mock implements WatchTargetBedTime {}

class _MockWatchNights extends Mock implements WatchNightsSince {}

class _MockMeasurement extends Mock implements GetMeasurement {}

class _MockAllowMicrophone extends Mock implements AllowMicrophone {}

class _MockSaveWake extends Mock implements SaveWakeTarget {}

class _MockSaveBedTime extends Mock implements SaveTargetBedTime {}

const Measurement _phone = (watch: PlanWatch.none, measured: Measured.phone);
const Measurement _watchOnly = (
  watch: PlanWatch.appleWatch,
  measured: Measured.watch,
);
const Measurement _both = (
  watch: PlanWatch.appleWatch,
  measured: Measured.watchAndPhone,
);

void main() {
  const targets = defaultTargets; // Wake at 07:00.
  const window = Duration(minutes: 30);
  final today = manualNight(DateTime.utc(2026, 12, 6));
  final yesterday = manualNight(DateTime.utc(2026, 12, 5));
  DateTime at(int hour, int minute) => DateTime(2026, 12, 6, hour, minute);

  group('last night\'s card', () {
    test('shows once today\'s night has ended, until 18:00', () {
      expect(showsLastNight(at(4, 30), targets, window, [today]), isTrue);
      expect(showsLastNight(at(17, 59), targets, window, [today]), isTrue);
      expect(showsLastNight(at(18, 0), targets, window, [today]), isFalse);
    });

    test('needs a night today', () {
      expect(showsLastNight(at(8, 0), targets, window, [yesterday]), isFalse);
    });
  });

  test('last night is today\'s once ended, else yesterday\'s until an hour '
      'before the wake target', () {
    expect(lastNight(at(4, 30), targets, window, [today, yesterday]), today);
    expect(lastNight(at(2, 0), targets, window, [yesterday]), yesterday);
    expect(lastNight(at(6, 0), targets, window, [yesterday]), isNull);
    expect(lastNight(at(22, 0), targets, window, [today, yesterday]), today);
  });

  group('a night cut off by a kill', () {
    // From 23:00 until 02:20.
    final cutOff = phoneNight(epochs: 400, end: null);

    /// The card's night at [now], null for the evening card.
    Night? card(
      DateTime now,
      Night night, {
      UserTargets targets = targets,
      Duration window = window,
    }) {
      final nights = [night, yesterday];
      return showsLastNight(now, targets, window, nights)
          ? lastNight(now, targets, window, nights)
          : null;
    }

    test('leaves the evening card, and yesterday as its last night, until '
        'the smart window starts, then is last night until 18:00', () {
      expect(cutOff.interrupted, isTrue);
      expect(card(at(3, 5), cutOff), isNull);
      expect(
        lastNight(at(3, 5), targets, window, [cutOff, yesterday]),
        yesterday,
      );
      expect(card(at(6, 29), cutOff), isNull);
      expect(
        lastNight(at(6, 29), targets, window, [cutOff, yesterday]),
        isNull,
      );
      expect(card(at(6, 30), cutOff), cutOff);
      expect(card(at(17, 59), cutOff), cutOff);
      expect(card(at(18, 0), cutOff), isNull);
    });

    test('is last night at once when the target has passed', () {
      expect(card(at(8, 30), cutOff), cutOff);
    });

    test('follows the target as it is set, whatever the alarm was', () {
      const early = UserTargets(goalMinutes: 480, wakeTime: 5 * 60);
      expect(card(at(4, 29), cutOff, targets: early), isNull);
      expect(card(at(4, 30), cutOff, targets: early), cutOff);
      const late = UserTargets(goalMinutes: 480, wakeTime: 10 * 60);
      expect(card(at(9, 29), cutOff, targets: late), isNull);
    });

    test('waits for the target itself with the window off, or while the '
        'wake and the bed do not go together yet', () {
      for (final window in [
        Duration.zero,
        // The wake moved an hour earlier, its bed not read yet.
        const Duration(hours: 23, minutes: 30),
      ]) {
        expect(card(at(6, 59), cutOff, window: window), isNull);
        expect(card(at(7, 0), cutOff, window: window), cutOff);
      }
    });

    test('still on the day after a shorter night to the end, is last night '
        'at that one\'s wake in the window', () {
      Night slept(DateTime from, DateTime to, int asleep, {bool cut = false}) =>
          Night(
            day: today.day,
            start: from,
            startOffset: Duration.zero,
            end: to,
            endOffset: Duration.zero,
            source: NightSource.phone,
            minutesAsleep: asleep,
            score: today.score,
            scoreVersion: today.scoreVersion,
            interrupted: cut,
            updatedAt: to,
          );
      final first = slept(
        DateTime.utc(2026, 12, 5, 23, 15),
        DateTime.utc(2026, 12, 6, 4),
        269,
        cut: true,
      );
      final second = slept(
        DateTime.utc(2026, 12, 6, 4, 5),
        DateTime.utc(2026, 12, 6, 6, 40),
        150,
      );
      final held = longerNight(first, second);
      expect(held, first);
      expect(card(at(6, 45), held), first);
    });

    test('cut off before midnight, is of the day it would have ended', () {
      // From 23:00 until 23:30.
      final evening = phoneNight(epochs: 60, end: null);
      expect(evening.day, today.day);
      final before = DateTime(2026, 12, 5, 23, 45);
      expect(card(before, evening), isNull);
      expect(card(at(0, 10), evening), isNull);
      expect(card(at(7, 0), evening), evening);
    });

    test('checked in already, may still be slept on', () {
      final checkedIn = cutOff.withCheckIn(
        mood: 2,
        note: null,
        updatedAt: at(3, 0),
      );
      expect(card(at(3, 5), checkedIn), isNull);
      expect(card(at(7, 0), checkedIn), checkedIn);
    });

    test('goes by the phone\'s clock, wherever it was recorded', () {
      // Cut off at 11:20 nine hours east; the phone now shows 03:05.
      final flown = Night(
        day: cutOff.day,
        start: cutOff.start,
        startOffset: const Duration(hours: 9),
        end: cutOff.end,
        endOffset: const Duration(hours: 9),
        source: cutOff.source,
        minutesAsleep: cutOff.minutesAsleep,
        score: cutOff.score,
        scoreVersion: cutOff.scoreVersion,
        interrupted: true,
        updatedAt: cutOff.updatedAt,
      );
      expect(card(at(3, 5), flown), isNull);
      expect(card(at(7, 0), flown), flown);
    });
  });

  setUpAll(() {
    registerFallbackValue(defaultTargets);
    registerFallbackValue(0);
  });

  group('TonightCubit', () {
    late _MockWatchTargets watchTargets;
    late _MockWatchBedTime watchBedTime;
    late _MockWatchNights watchNights;
    late StreamController<UserTargets> targets;
    late StreamController<int> bedTimes;
    late StreamController<List<Night>> nights;
    late _MockMeasurement measurement;
    late _MockAllowMicrophone allowMicrophone;
    late _MockSaveWake saveWake;
    late _MockSaveBedTime saveBedTime;

    setUp(() {
      measurement = _MockMeasurement();
      when(() => measurement()).thenAnswer((_) async => const Ok(_phone));
      allowMicrophone = _MockAllowMicrophone();
      saveWake = _MockSaveWake();
      saveBedTime = _MockSaveBedTime();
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
      measurement,
      allowMicrophone,
      saveWake,
      saveBedTime,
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
        TonightState(targets: own, targetsKnown: true),
        TonightState(
          targets: own,
          targetsKnown: true,
          nights: [today, yesterday],
        ),
        TonightState(targetsKnown: true, nights: [today, yesterday]),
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
      verify: (cubit) {
        expect(cubit.state.bedTime, 22 * 60 + 15);
        expect(cubit.state.bedKnown, isTrue);
      },
    );

    test('the smart window is the one the bed was counted with', () {
      expect(TonightState().window, const Duration(minutes: 30));
      // 08:00 less 45 minutes and 7 h, across midnight.
      expect(
        TonightState(
          targets: const UserTargets(goalMinutes: 420, wakeTime: 480),
          bedTime: 15,
        ).window,
        const Duration(minutes: 45),
      );
      expect(
        TonightState(
          targets: const UserTargets(goalMinutes: 480, wakeTime: 420),
          bedTime: 23 * 60,
        ).window,
        Duration.zero,
      );
    });

    test('starts on the default bed time, not wake less the goal (23:00)', () {
      expect(TonightState().bedTime, 22 * 60 + 30);
      expect(TonightState().bedKnown, isFalse);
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
      // The card's times stay off rather than pick from the defaults.
      verify: (cubit) => expect(cubit.state.targetsKnown, isFalse),
    );

    blocTest<TonightCubit, TonightState>(
      'the card\'s times can be picked only once the stored targets are read',
      build: build,
      act: (cubit) async {
        await cubit.start();
        expect(cubit.state.targetsKnown, isFalse);
        targets.add(own);
      },
      expect: () => [TonightState(targets: own, targetsKnown: true)],
    );

    group('the wake picked on the card', () {
      const later = UserTargets(goalMinutes: 420, wakeTime: 7 * 60 + 30);

      blocTest<TonightCubit, TonightState>(
        'is saved by the wake alone, the stored goal staying, and shows '
        'when the store gives it back',
        setUp: () => when(() => saveWake(7 * 60 + 30)).thenAnswer((_) async {
          targets.add(later);
          return const Ok(null);
        }),
        build: build,
        act: (cubit) async {
          await cubit.start();
          targets.add(own);
          await pumpEventQueue();
          await cubit.setWake(7 * 60 + 30);
          await pumpEventQueue();
        },
        expect: () => [
          TonightState(targets: own, targetsKnown: true),
          TonightState(targets: later, targetsKnown: true),
        ],
        verify: (_) => verify(() => saveWake(7 * 60 + 30)).called(1),
      );

      blocTest<TonightCubit, TonightState>(
        'a failed save reports the failure, cleared by the next save',
        setUp: () =>
            when(() => saveWake(7 * 60 + 30))
                .thenAnswer((_) async => const Err(UnknownFailure('x'))),
        build: build,
        act: (cubit) async {
          await cubit.start();
          await cubit.setWake(7 * 60 + 30);
          await cubit.setWake(7 * 60 + 30);
        },
        expect: () => [
          TonightState(saveFailure: const UnknownFailure('x')),
          TonightState(),
          TonightState(saveFailure: const UnknownFailure('x')),
        ],
      );
    });

    group('the bed picked on the card (TT)', () {
      blocTest<TonightCubit, TonightState>(
        'is saved and shows when the store gives the new bed back',
        setUp: () => when(() => saveBedTime(23 * 60)).thenAnswer((_) async {
          bedTimes.add(23 * 60);
          return const Ok(null);
        }),
        build: build,
        act: (cubit) async {
          await cubit.start();
          await cubit.setBed(23 * 60);
          await pumpEventQueue();
        },
        expect: () => [TonightState(bedTime: 23 * 60, bedKnown: true)],
        verify: (_) => verify(() => saveBedTime(23 * 60)).called(1),
      );

      blocTest<TonightCubit, TonightState>(
        'a failed save reports as the wake\'s does',
        setUp: () =>
            when(() => saveBedTime(23 * 60))
                .thenAnswer((_) async => const Err(UnknownFailure('x'))),
        build: build,
        act: (cubit) async {
          await cubit.start();
          await cubit.setBed(23 * 60);
        },
        expect: () => [TonightState(saveFailure: const UnknownFailure('x'))],
      );
    });

    group('measurement (WT A)', () {
      test('Start sleep shows while the phone measures, alone or with a '
          'watch, and not for the watch alone or the Journal', () {
        for (final (measured, shows) in [
          (Measured.phone, true),
          (Measured.watchAndPhone, true),
          (Measured.watch, false),
          (Measured.journal, false),
        ]) {
          expect(
            TonightState(
              measurement: (watch: PlanWatch.none, measured: measured),
            ).phoneMeasures,
            shows,
            reason: '$measured',
          );
        }
      });

      test('the phone measures until it is read', () {
        expect(TonightState().phoneMeasures, isTrue);
      });

      blocTest<TonightCubit, TonightState>(
        'a watch with the microphone refused hides Start sleep',
        setUp: () =>
            when(() => measurement())
                .thenAnswer((_) async => const Ok(_watchOnly)),
        build: build,
        act: (cubit) => cubit.start(),
        expect: () => [TonightState(measurement: _watchOnly)],
        verify: (cubit) => expect(cubit.state.phoneMeasures, isFalse),
      );

      blocTest<TonightCubit, TonightState>(
        'reads it again on return, as after allowing the microphone in '
        'the system settings',
        setUp: () =>
            when(() => measurement())
                .thenAnswer((_) async => const Ok(_watchOnly)),
        build: build,
        act: (cubit) async {
          await cubit.start();
          when(() => measurement()).thenAnswer((_) async => const Ok(_both));
          await cubit.checkMeasurement();
        },
        expect: () => [
          TonightState(measurement: _watchOnly),
          TonightState(measurement: _both),
        ],
      );

      blocTest<TonightCubit, TonightState>(
        'Allow the microphone asks for it, then reads it again',
        setUp: () {
          when(() => measurement())
              .thenAnswer((_) async => const Ok(_watchOnly));
          when(() => allowMicrophone(PermissionWhere.tonight))
              .thenAnswer((_) async {
                when(() => measurement())
                    .thenAnswer((_) async => const Ok(_both));
                return const Ok(true);
              });
        },
        build: build,
        act: (cubit) async {
          await cubit.start();
          await cubit.allowMicrophone();
        },
        expect: () => [
          TonightState(measurement: _watchOnly),
          TonightState(measurement: _both),
        ],
        verify: (_) =>
            verify(() => allowMicrophone(PermissionWhere.tonight)).called(1),
      );

      blocTest<TonightCubit, TonightState>(
        'a failed ask keeps the note',
        setUp: () {
          when(() => measurement())
              .thenAnswer((_) async => const Ok(_watchOnly));
          when(() => allowMicrophone(PermissionWhere.tonight))
              .thenAnswer((_) async => const Err(UnknownFailure('x')));
        },
        build: build,
        act: (cubit) async {
          await cubit.start();
          await cubit.allowMicrophone();
        },
        expect: () => [TonightState(measurement: _watchOnly)],
      );
    });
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
    final measurement = _MockMeasurement();
    when(() => measurement()).thenAnswer((_) async => const Ok(_phone));
    final cubit = TonightCubit(
      watchTargets,
      watchBedTime,
      WatchNightsSince(store),
      measurement,
      _MockAllowMicrophone(),
      _MockSaveWake(),
      _MockSaveBedTime(),
      now: () => at(1, 8),
    );
    addTearDown(cubit.close);

    await cubit.start();
    await pumpEventQueue();
    expect(cubit.state.nights, isEmpty);

    final shown = expectLater(
      cubit.stream,
      emits(TonightState(targetsKnown: true, nights: [today])),
    );
    await store.save(today);
    await shown;
  });
}
