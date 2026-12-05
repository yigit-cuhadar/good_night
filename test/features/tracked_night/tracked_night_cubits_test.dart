import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:good_night/features/tracked_night/presentation/check_in_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/night_report_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/night_setup_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/sleep_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'night_logs.dart';

class _MockWatchCharging extends Mock implements WatchCharging {}

class _MockStartNight extends Mock implements StartNight {}

class _MockGetNightStart extends Mock implements GetNightStart {}

class _MockEndNight extends Mock implements EndNight {}

class _MockDiscardNight extends Mock implements DiscardNight {}

class _MockCheckInNight extends Mock implements CheckInNight {}

class _MockWatchNights extends Mock implements WatchNightsSince {}

class _MockMarkReportSeen extends Mock implements MarkReportSeen {}

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final night = manualNight(day);
  final now = DateTime(2026, 12, 6, 7);

  setUpAll(() {
    registerFallbackValue((day: day, mood: 3, note: null as String?));
    registerFallbackValue(day);
  });

  group('NightSetupCubit', () {
    late _MockWatchCharging watchCharging;
    late _MockStartNight startNight;

    setUp(() {
      watchCharging = _MockWatchCharging();
      startNight = _MockStartNight();
    });

    blocTest<NightSetupCubit, NightSetupState>(
      'follows the charger',
      setUp: () =>
          when(() => watchCharging())
              .thenAnswer((_) => Stream.fromIterable([false, true])),
      build: () => NightSetupCubit(watchCharging, startNight),
      act: (cubit) => cubit.watchCharger(),
      expect: () => [
        const NightSetupState(),
        const NightSetupState(charging: true),
      ],
    );

    blocTest<NightSetupCubit, NightSetupState>(
      'starts the night',
      setUp: () =>
          when(() => startNight()).thenAnswer((_) async => const Ok(null)),
      build: () => NightSetupCubit(watchCharging, startNight),
      act: (cubit) => cubit.start(),
      expect: () => [
        const NightSetupState(status: NightSetupStatus.starting),
        const NightSetupState(status: NightSetupStatus.started),
      ],
    );

    const denied = CaptureFailure(CaptureFailureReason.microphoneDenied);
    blocTest<NightSetupCubit, NightSetupState>(
      'a refused microphone fails with its reason',
      setUp: () =>
          when(() => startNight()).thenAnswer((_) async => const Err(denied)),
      build: () => NightSetupCubit(watchCharging, startNight),
      act: (cubit) => cubit.start(),
      expect: () => [
        const NightSetupState(status: NightSetupStatus.starting),
        const NightSetupState(status: NightSetupStatus.failed, failure: denied),
      ],
    );
  });

  group('SleepCubit', () {
    late _MockGetNightStart getNightStart;
    late _MockEndNight endNight;
    late _MockDiscardNight discardNight;
    final ending = Future.value(Ok<EndedNight>(EndedNight(night, saved: true)));

    setUp(() {
      getNightStart = _MockGetNightStart();
      endNight = _MockEndNight();
      discardNight = _MockDiscardNight();
      when(() => endNight()).thenAnswer((_) => ending);
    });

    SleepCubit build() =>
        SleepCubit(getNightStart, endNight, discardNight, now: () => now);

    void startedAgo(Duration ago) =>
        when(() => getNightStart())
            .thenAnswer((_) async => Ok(now.subtract(ago)));

    blocTest<SleepCubit, SleepState>(
      'a held night ends and analyses behind the check-in',
      setUp: () => startedAgo(const Duration(hours: 7)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
      },
      expect: () => [
        SleepState(startedAt: now.subtract(const Duration(hours: 7))),
        SleepState(
          phase: SleepPhase.ended,
          startedAt: now.subtract(const Duration(hours: 7)),
          endedAt: now,
          ending: ending,
        ),
      ],
      verify: (_) => verify(() => endNight()).called(1),
    );

    blocTest<SleepCubit, SleepState>(
      'a night under 20 minutes asks first and can go on',
      setUp: () => startedAgo(const Duration(minutes: 12)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        cubit.resume();
      },
      skip: 1,
      expect: () => [
        isA<SleepState>().having(
          (s) => s.phase,
          'phase',
          SleepPhase.confirmShort,
        ),
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.asleep),
      ],
      verify: (_) => verifyNever(() => endNight()),
    );

    blocTest<SleepCubit, SleepState>(
      'a kept short night ends',
      setUp: () => startedAgo(const Duration(minutes: 12)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        cubit.keep();
      },
      skip: 2,
      expect: () => [
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.ended),
      ],
    );

    blocTest<SleepCubit, SleepState>(
      'a discarded short night is deleted',
      setUp: () {
        startedAgo(const Duration(minutes: 12));
        when(() => discardNight()).thenAnswer((_) async => const Ok(null));
      },
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        await cubit.discard();
      },
      skip: 2,
      expect: () => [
        isA<SleepState>().having(
          (s) => s.phase,
          'phase',
          SleepPhase.discarding,
        ),
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.discarded),
      ],
      verify: (_) => verifyNever(() => endNight()),
    );

    blocTest<SleepCubit, SleepState>(
      'a failed discard goes back to the night and says so',
      setUp: () {
        startedAgo(const Duration(minutes: 12));
        when(() => discardNight())
            .thenAnswer((_) async => const Err(UnknownFailure('x')));
      },
      build: build,
      act: (cubit) async {
        await cubit.start();
        await cubit.held();
        await cubit.discard();
      },
      skip: 3,
      expect: () => [
        SleepState(
          startedAt: now.subtract(const Duration(minutes: 12)),
          discardFailed: true,
        ),
      ],
      verify: (_) => verifyNever(() => endNight()),
    );

    blocTest<SleepCubit, SleepState>(
      'a hold reads the start again when the first read failed',
      setUp: () =>
          when(() => getNightStart())
              .thenAnswer((_) async => const Err(UnknownFailure('x'))),
      build: build,
      act: (cubit) async {
        await cubit.start();
        startedAgo(const Duration(minutes: 12));
        await cubit.held();
      },
      expect: () => [
        SleepState(startedAt: now.subtract(const Duration(minutes: 12))),
        SleepState(
          phase: SleepPhase.confirmShort,
          startedAt: now.subtract(const Duration(minutes: 12)),
        ),
      ],
      verify: (_) => verifyNever(() => endNight()),
    );

    blocTest<SleepCubit, SleepState>(
      'a session that ended by itself ends the night',
      setUp: () => startedAgo(const Duration(hours: 14)),
      build: build,
      act: (cubit) async {
        await cubit.start();
        when(() => getNightStart()).thenAnswer((_) async => const Ok(null));
        await cubit.check();
      },
      skip: 1,
      expect: () => [
        isA<SleepState>().having((s) => s.phase, 'phase', SleepPhase.ended),
      ],
    );
  });

  group('CheckInCubit', () {
    late _MockCheckInNight checkIn;

    setUp(() {
      checkIn = _MockCheckInNight();
      when(() => checkIn(any())).thenAnswer(
        (call) async => Ok(
          night.withCheckIn(
            mood: (call.positionalArguments.single as CheckIn).mood,
            note: 'late',
            updatedAt: now,
          ),
        ),
      );
    });

    blocTest<CheckInCubit, CheckInState>(
      'edits at once and checks in once the night is kept',
      build: () =>
          CheckInCubit(() async => Ok(EndedNight(night, saved: true)), checkIn),
      act: (cubit) async {
        await cubit.start();
        cubit
          ..setMood(4)
          ..setNote('late');
        await cubit.submit();
      },
      skip: 3,
      expect: () => [
        const CheckInState(status: CheckInStatus.saving, mood: 4, note: 'late'),
        isA<CheckInState>()
            .having((s) => s.status, 'status', CheckInStatus.done)
            .having((s) => s.ended?.night.mood, 'mood', 4)
            .having((s) => s.ended?.saved, 'saved', isTrue),
      ],
      verify: (_) =>
          verify(() => checkIn((day: day, mood: 4, note: 'late'))).called(1),
    );

    blocTest<CheckInCubit, CheckInState>(
      'skipping reports the night without answers',
      build: () =>
          CheckInCubit(() async => Ok(EndedNight(night, saved: true)), checkIn),
      act: (cubit) async {
        await cubit.start();
        await cubit.skip();
      },
      skip: 2,
      expect: () => [
        CheckInState(
          status: CheckInStatus.done,
          ended: EndedNight(night, saved: true),
        ),
      ],
      verify: (_) => verifyNever(() => checkIn(any())),
    );

    blocTest<CheckInCubit, CheckInState>(
      'a night not kept carries its answers to the report only',
      build: () => CheckInCubit(
        () async => Ok(EndedNight(night, saved: false)),
        checkIn,
      ),
      act: (cubit) async {
        await cubit.start();
        cubit.setMood(2);
        await cubit.submit();
      },
      skip: 3,
      expect: () => [
        isA<CheckInState>()
            .having((s) => s.ended?.night.mood, 'mood', 2)
            .having((s) => s.ended?.saved, 'saved', isFalse),
      ],
      verify: (_) => verifyNever(() => checkIn(any())),
    );

    blocTest<CheckInCubit, CheckInState>(
      'a failed analysis fails and loads again on the next tap',
      build: () {
        var calls = 0;
        return CheckInCubit(
          () async => ++calls == 1
              ? const Err(UnknownFailure('x'))
              : Ok(EndedNight(night, saved: true)),
          checkIn,
        );
      },
      act: (cubit) async {
        await cubit.start();
        await cubit.skip();
        await cubit.skip();
      },
      skip: 1,
      expect: () => [
        const CheckInState(status: CheckInStatus.saving),
        const CheckInState(status: CheckInStatus.failed),
        const CheckInState(status: CheckInStatus.saving),
        isA<CheckInState>().having(
          (s) => s.status,
          'status',
          CheckInStatus.done,
        ),
      ],
    );

    blocTest<CheckInCubit, CheckInState>(
      'a later check-in starts from the stored answers',
      build: () => CheckInCubit(
        () async => Ok(
          EndedNight(
            night.withCheckIn(mood: 5, note: 'Slept in', updatedAt: now),
            saved: true,
          ),
        ),
        checkIn,
        prefill: true,
      ),
      act: (cubit) => cubit.start(),
      expect: () => [
        isA<CheckInState>()
            .having((s) => s.status, 'status', CheckInStatus.editing)
            .having((s) => (s.mood, s.note), 'answers', (5, 'Slept in'))
            .having((s) => s.ended?.night.day, 'night', day),
      ],
    );
  });

  group('NightReportCubit', () {
    late _MockWatchNights watchNights;
    late _MockMarkReportSeen markReportSeen;
    late StreamController<List<Night>> nights;

    setUp(() {
      watchNights = _MockWatchNights();
      markReportSeen = _MockMarkReportSeen();
      nights = StreamController();
      when(() => watchNights(day)).thenAnswer((_) => nights.stream);
      when(() => markReportSeen(any())).thenAnswer((_) async => const Ok(null));
    });

    // Not awaited: a stream nobody listened to never reports it closed.
    tearDown(() => unawaited(nights.close()));

    final tracked = phoneNight();

    blocTest<NightReportCubit, NightReportState>(
      'a manual night does not replay',
      build: () => NightReportCubit(day, null, watchNights, markReportSeen),
      act: (cubit) async {
        cubit.start();
        nights.add([night]);
      },
      expect: () => [
        NightReportState(status: NightReportStatus.ready, night: night),
      ],
      verify: (_) => verifyNever(() => markReportSeen(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'the first opening replays once and marks the night seen',
      build: () => NightReportCubit(day, null, watchNights, markReportSeen),
      act: (cubit) async {
        cubit.start();
        nights.add([tracked]);
        await Future<void>.delayed(Duration.zero);
        nights.add([tracked.withReportSeen()]);
        await Future<void>.delayed(Duration.zero);
        cubit.replayed();
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked,
          replay: true,
        ),
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
          replay: true,
        ),
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
        ),
      ],
      verify: (_) => verify(() => markReportSeen(day)).called(1),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a seen night does not replay',
      build: () => NightReportCubit(day, null, watchNights, markReportSeen),
      act: (cubit) async {
        cubit.start();
        nights.add([tracked.withReportSeen()]);
      },
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: tracked.withReportSeen(),
        ),
      ],
      verify: (_) => verifyNever(() => markReportSeen(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a night not kept is shown as it came',
      build: () => NightReportCubit(
        day,
        EndedNight(night, saved: false),
        watchNights,
        markReportSeen,
      ),
      act: (cubit) => cubit.start(),
      expect: () => [
        NightReportState(
          status: NightReportStatus.ready,
          night: night,
          replay: true,
        ),
      ],
      verify: (_) => verifyNever(() => watchNights(any())),
    );

    blocTest<NightReportCubit, NightReportState>(
      'a day without its night is missing',
      build: () => NightReportCubit(day, null, watchNights, markReportSeen),
      act: (cubit) async {
        cubit.start();
        nights.add([manualNight(DateTime.utc(2026, 12, 7))]);
      },
      expect: () => [const NightReportState(status: NightReportStatus.missing)],
    );
  });
}
