import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/night/presentation/sleep_settings_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockWatchTargets extends Mock implements WatchSleepTargets {}

class _MockWatchBedTime extends Mock implements WatchTargetBedTime {}

class _MockSave extends Mock implements SaveSleepTargets {}

void main() {
  late _MockWatchTargets watchTargets;
  late _MockWatchBedTime watchBedTime;
  late _MockSave save;
  late StreamController<UserTargets> targets;
  late StreamController<int> beds;
  const failure = UnknownFailure('disk');
  const early = UserTargets(goalMinutes: 8 * 60, wakeTime: 6 * 60);
  const longer = UserTargets(goalMinutes: 9 * 60, wakeTime: 7 * 60);

  setUpAll(() => registerFallbackValue(defaultTargets));

  setUp(() {
    watchTargets = _MockWatchTargets();
    watchBedTime = _MockWatchBedTime();
    save = _MockSave();
    targets = StreamController<UserTargets>();
    beds = StreamController<int>();
    when(() => watchTargets()).thenAnswer((_) => targets.stream);
    when(() => watchBedTime()).thenAnswer((_) => beds.stream);
    when(() => save(any())).thenAnswer((_) async => const Ok(null));
  });

  tearDown(() async {
    await targets.close();
    await beds.close();
  });

  SleepSettingsCubit build() =>
      SleepSettingsCubit(watchTargets, watchBedTime, save);

  /// Started, with the default targets and their 22:30 bed given.
  Future<void> started(SleepSettingsCubit cubit) async {
    cubit.start();
    targets.add(defaultTargets);
    beds.add(22 * 60 + 30);
    await pumpEventQueue();
  }

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'shows the stored targets and the bed they give',
    build: build,
    act: started,
    expect: () => [
      const SleepSettingsState(targets: defaultTargets),
      const SleepSettingsState(targets: defaultTargets, bedTime: 22 * 60 + 30),
    ],
  );

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'follows the targets and the bed as they change elsewhere, the smart '
    'window included',
    build: build,
    act: (cubit) async {
      await started(cubit);
      targets.add(early);
      await pumpEventQueue();
      beds.add(21 * 60 + 30);
      await pumpEventQueue();
      // The smart window moved alone.
      beds.add(21 * 60 + 40);
      await pumpEventQueue();
    },
    skip: 2,
    expect: () => [
      const SleepSettingsState(targets: early, bedTime: 22 * 60 + 30),
      const SleepSettingsState(targets: early, bedTime: 21 * 60 + 30),
      const SleepSettingsState(targets: early, bedTime: 21 * 60 + 40),
    ],
  );

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'saves a goal and a wake, each keeping the other',
    build: build,
    act: (cubit) async {
      await started(cubit);
      await cubit.setGoal(const Duration(hours: 9));
      targets.add(const UserTargets(goalMinutes: 9 * 60, wakeTime: 7 * 60));
      await pumpEventQueue();
      await cubit.setWake(6 * 60 + 15);
    },
    verify: (_) {
      verify(() => save(longer)).called(1);
      verify(
        () =>
            save(const UserTargets(goalMinutes: 9 * 60, wakeTime: 6 * 60 + 15)),
      ).called(1);
    },
  );

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'saves nothing before the targets are known, or when nothing changed',
    build: build,
    act: (cubit) async {
      cubit.start();
      await cubit.setGoal(const Duration(hours: 9));
      targets.add(defaultTargets);
      await pumpEventQueue();
      await cubit.setGoal(const Duration(hours: 8));
      await cubit.setWake(7 * 60);
    },
    verify: (_) => verifyNever(() => save(any())),
  );

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'a failed save leaves the stored targets and clears at the next pick',
    setUp: () =>
        when(() => save(longer)).thenAnswer((_) async => const Err(failure)),
    build: build,
    act: (cubit) async {
      await started(cubit);
      await cubit.setGoal(const Duration(hours: 9));
      await cubit.setWake(6 * 60);
    },
    skip: 2,
    expect: () => [
      const SleepSettingsState(
        targets: defaultTargets,
        bedTime: 22 * 60 + 30,
        failure: failure,
      ),
      const SleepSettingsState(targets: defaultTargets, bedTime: 22 * 60 + 30),
    ],
  );

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'a failed read of the targets is said; one of the bed is not',
    build: build,
    act: (cubit) async {
      cubit.start();
      beds.addError(StateError('disk'));
      await pumpEventQueue();
      targets.addError(StateError('disk'));
      await pumpEventQueue();
    },
    expect: () => [
      isA<SleepSettingsState>()
          .having((s) => s.targets, 'targets', isNull)
          .having((s) => s.failure, 'failure', isA<UnknownFailure>())
          .having((s) => s.reading, 'reading', isTrue),
    ],
  );

  blocTest<SleepSettingsCubit, SleepSettingsState>(
    'a save failing after a failed read is said as a save',
    setUp: () =>
        when(() => save(longer)).thenAnswer((_) async => const Err(failure)),
    build: build,
    act: (cubit) async {
      await started(cubit);
      targets.addError(StateError('disk'));
      await pumpEventQueue();
      await cubit.setGoal(const Duration(hours: 9));
    },
    skip: 3,
    expect: () => [
      const SleepSettingsState(targets: defaultTargets, bedTime: 22 * 60 + 30),
      const SleepSettingsState(
        targets: defaultTargets,
        bedTime: 22 * 60 + 30,
        failure: failure,
      ),
    ],
  );
}
