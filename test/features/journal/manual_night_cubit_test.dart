import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/journal/presentation/manual_night_cubit.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';
import '../night/night_fixtures.dart';

class _Add extends Mock implements AddManualNight {}

class _Edit extends Mock implements EditManualNight {}

class _Delete extends Mock implements DeleteNight {}

class _GetNight extends Mock implements GetNight {}

class _GetTargets extends Mock implements GetSleepTargets {}

class _GetBedTime extends Mock implements GetTargetBedTime {}

void main() {
  // Sunday 13 December, 08:12 on the device's clock.
  final now = DateTime(2026, 12, 13, 8, 12);
  final today = DateTime(2026, 12, 13);
  const notFound = Err<Night>(NotFoundFailure('No night on this day'));

  late _Add add;
  late _Edit edit;
  late _Delete delete;
  late _GetNight getNight;
  late _GetTargets getTargets;
  late _GetBedTime getBedTime;
  late RecordingTelemetry telemetry;

  setUpAll(() {
    registerFallbackValue(DateTime(0));
    registerFallbackValue((bed: DateTime(0), wake: DateTime(0)));
    registerFallbackValue((
      day: DateTime(0),
      bed: DateTime(0),
      wake: DateTime(0),
    ));
  });

  setUp(() {
    add = _Add();
    edit = _Edit();
    delete = _Delete();
    getNight = _GetNight();
    getTargets = _GetTargets();
    when(() => getTargets()).thenAnswer((_) async => const Ok(defaultTargets));
    getBedTime = _GetBedTime();
    telemetry = RecordingTelemetry();
    // A 45-minute window, so not the default bed time.
    when(() => getBedTime()).thenAnswer((_) async => const Ok(22 * 60 + 15));
    when(() => getNight(any())).thenAnswer((_) async => notFound);
  });

  ManualNightCubit build({Night? night}) => ManualNightCubit(
    add,
    edit,
    delete,
    getNight,
    getTargets,
    getBedTime,
    Analytics(telemetry),
    night: night,
    now: () => now,
  );

  ManualNightState adding({
    DateTime? day,
    int bed = 22 * 60 + 15,
    int wake = 7 * 60,
    ManualNightStatus status = ManualNightStatus.editing,
    NightInvalid? invalid,
    Night? taken,
    bool failed = false,
  }) => ManualNightState(
    status: status,
    day: day ?? today,
    bedMinute: bed,
    wakeMinute: wake,
    timesInvalid: invalid,
    taken: taken,
    failed: failed,
  );

  group('adding', () {
    blocTest<ManualNightCubit, ManualNightState>(
      'starts on today with the target bed and wake times, 8 h 45 in bed',
      build: build,
      act: (cubit) => cubit.start(),
      expect: () => [adding()],
      verify: (cubit) {
        expect(cubit.state.canSave, isTrue);
        expect(cubit.state.inBed, const Duration(hours: 8, minutes: 45));
        expect(cubit.state.times.bed, DateTime(2026, 12, 12, 22, 15));
        expect(cubit.state.times.wake, DateTime(2026, 12, 13, 7));
      },
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'an unreadable bed time is the default one, 22:30',
      setUp: () =>
          when(() => getBedTime())
              .thenAnswer((_) async => const Err(UnknownFailure('x'))),
      build: build,
      act: (cubit) => cubit.start(),
      expect: () => [adding(bed: 22 * 60 + 30)],
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'a bed before noon is the same morning, so 08:00 is after a 07:00 wake',
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.setBed(8 * 60);
      },
      skip: 1,
      expect: () => [
        adding(bed: 8 * 60, invalid: NightInvalid.wakeNotAfterBed),
      ],
      verify: (cubit) => expect(cubit.state.canSave, isFalse),
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'a bed from noon is the evening before, and over 16 h is too long',
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.setBed(12 * 60);
      },
      skip: 1,
      expect: () => [adding(bed: 12 * 60, invalid: NightInvalid.tooLong)],
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'a wake later than now is in the future',
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.setWake(9 * 60);
      },
      skip: 1,
      expect: () => [adding(wake: 9 * 60, invalid: NightInvalid.inFuture)],
    );

    final tuesday = manualNight(DateTime.utc(2026, 12, 8));
    blocTest<ManualNightCubit, ManualNightState>(
      'a day that holds a night shows that night under the date',
      build: build,
      setUp: () =>
          when(() => getNight(DateTime.utc(2026, 12, 8)))
              .thenAnswer((_) async => Ok(tuesday)),
      act: (cubit) async {
        await cubit.start();
        await cubit.setDay(DateTime(2026, 12, 8));
      },
      skip: 1,
      expect: () => [
        adding(day: DateTime(2026, 12, 8)),
        adding(day: DateTime(2026, 12, 8), taken: tuesday),
      ],
      verify: (cubit) => expect(cubit.state.canSave, isFalse),
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'Add night saves the times and closes',
      build: build,
      setUp: () => when(() => add(any()))
          .thenAnswer((_) async => Ok(manualNight(DateTime.utc(2026, 12, 13)))),
      act: (cubit) async {
        await cubit.start();
        await cubit.save();
      },
      skip: 1,
      expect: () => [
        adding(status: ManualNightStatus.saving),
        adding(status: ManualNightStatus.saved),
      ],
      verify: (_) => verify(
        () => add((
          bed: DateTime(2026, 12, 12, 22, 15),
          wake: DateTime(2026, 12, 13, 7),
        )),
      ).called(1),
    );

    final sunday = manualNight(DateTime.utc(2026, 12, 13));
    blocTest<ManualNightCubit, ManualNightState>(
      'a day taken meanwhile comes back from the use case under the date',
      build: build,
      setUp: () {
        when(() => add(any())).thenAnswer((_) async {
          when(() => getNight(any())).thenAnswer((_) async => Ok(sunday));
          return Err(NightInvalid.dayTaken.failure);
        });
      },
      act: (cubit) async {
        await cubit.start();
        await cubit.save();
      },
      skip: 2,
      expect: () => [adding(), adding(taken: sunday)],
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'another failure keeps the sheet open and says so',
      build: build,
      setUp: () =>
          when(() => add(any()))
              .thenAnswer((_) async => const Err(UnknownFailure('disk'))),
      act: (cubit) async {
        await cubit.start();
        await cubit.save();
      },
      skip: 2,
      expect: () => [adding(failed: true)],
    );
  });

  group('editing', () {
    // Woke Wednesday 9 December at 07:00 after going to bed at 23:00.
    final night = manualNight(DateTime.utc(2026, 12, 9));
    ManualNightState editing({
      DateTime? day,
      int wake = 7 * 60,
      ManualNightStatus status = ManualNightStatus.editing,
      bool failed = false,
    }) => ManualNightState(
      status: status,
      editing: night,
      day: day ?? DateTime(2026, 12, 9),
      bedMinute: 23 * 60,
      wakeMinute: wake,
      failed: failed,
    );

    blocTest<ManualNightCubit, ManualNightState>(
      "starts filled with the night's times; its own day is not taken",
      build: () => build(night: night),
      act: (cubit) => cubit.start(),
      expect: () => [editing()],
      verify: (_) {
        verifyNever(() => getTargets());
        verifyNever(() => getBedTime());
        verifyNever(() => getNight(any()));
      },
    );

    final tuesday = manualNight(DateTime.utc(2026, 12, 8));
    final lookup = Completer<Result<Night>>();
    blocTest<ManualNightCubit, ManualNightState>(
      'back on its own day, a lookup still running for another is dropped',
      build: () => build(night: night),
      setUp: () =>
          when(() => getNight(DateTime.utc(2026, 12, 8)))
              .thenAnswer((_) => lookup.future),
      act: (cubit) async {
        await cubit.start();
        final away = cubit.setDay(DateTime(2026, 12, 8));
        await cubit.setDay(DateTime(2026, 12, 9));
        lookup.complete(Ok(tuesday));
        await away;
      },
      skip: 1,
      expect: () => [editing(day: DateTime(2026, 12, 8)), editing()],
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'Save gives the night its new times',
      build: () => build(night: night),
      setUp: () => when(() => edit(any())).thenAnswer((_) async => Ok(night)),
      act: (cubit) async {
        await cubit.start();
        await cubit.setWake(6 * 60 + 40);
        await cubit.save();
      },
      skip: 2,
      expect: () => [
        editing(wake: 400, status: ManualNightStatus.saving),
        editing(wake: 400, status: ManualNightStatus.saved),
      ],
      verify: (_) => verify(
        () => edit((
          day: DateTime.utc(2026, 12, 9),
          bed: DateTime(2026, 12, 8, 23),
          wake: DateTime(2026, 12, 9, 6, 40),
        )),
      ).called(1),
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'Delete night deletes its day and closes',
      build: () => build(night: night),
      setUp: () =>
          when(() => delete(any())).thenAnswer((_) async => const Ok(null)),
      act: (cubit) async {
        await cubit.start();
        await cubit.delete();
      },
      skip: 1,
      expect: () => [
        editing(status: ManualNightStatus.saving),
        editing(status: ManualNightStatus.deleted),
      ],
      verify: (_) => verify(() => delete(DateTime.utc(2026, 12, 9))).called(1),
    );

    blocTest<ManualNightCubit, ManualNightState>(
      'a failed delete keeps the sheet open and says so',
      build: () => build(night: night),
      setUp: () =>
          when(() => delete(any()))
              .thenAnswer((_) async => const Err(UnknownFailure('disk'))),
      act: (cubit) async {
        await cubit.start();
        await cubit.delete();
      },
      skip: 2,
      expect: () => [editing(failed: true)],
      verify: (_) => expect(telemetry.events, isEmpty),
    );

    test(
      'a deleted night is logged once, as manual, from the journal',
      () async {
        when(() => delete(any())).thenAnswer((_) async => const Ok(null));
        final cubit = build(night: night);
        await cubit.start();
        await cubit.delete();
        await pumpEventQueue();
        expect(telemetry.of('night_delete'), [
          {'source': 'manual', 'where': 'journal'},
        ]);
        expect(telemetry.events, hasLength(1));
        await cubit.close();
      },
    );
  });
}
