import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/journal/presentation/journal_cubit.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';

import '../analytics/recording_telemetry.dart';

class _WatchMonths extends Mock implements WatchMonths {}

class _WatchMonth extends Mock implements WatchMonth {}

class _DeleteNight extends Mock implements DeleteNightAndSounds {}

/// A manual night on [day] of [score] and [minutes] asleep.
Night _night(
  DateTime day, {
  int score = 70,
  int minutes = 480,
  bool interrupted = false,
}) {
  final base = manualNight(day);
  return Night(
    day: base.day,
    start: base.start,
    startOffset: base.startOffset,
    end: base.end,
    endOffset: base.endOffset,
    source: base.source,
    minutesAsleep: minutes,
    score: SleepScore(
      total: score,
      partial: true,
      duration: 40,
      efficiency: null,
      continuity: null,
      latency: null,
      regularity: 15,
    ),
    scoreVersion: base.scoreVersion,
    interrupted: interrupted,
    updatedAt: base.updatedAt,
  );
}

final telemetry = RecordingTelemetry();

void main() {
  late _WatchMonths watchMonths;
  late _WatchMonth watchMonth;
  late _DeleteNight deleteNight;
  late StreamController<List<NightMonth>> months;
  late StreamController<List<Night>> december;
  late StreamController<List<Night>> november;

  final dec12 = _night(DateTime.utc(2026, 12, 12), score: 91, minutes: 495);
  final dec9 = _night(DateTime.utc(2026, 12, 9), score: 77, minutes: 430);
  final nov30 = _night(DateTime.utc(2026, 11, 30), score: 80, minutes: 455);

  setUp(() {
    watchMonths = _WatchMonths();
    watchMonth = _WatchMonth();
    deleteNight = _DeleteNight();
    months = StreamController();
    december = StreamController();
    november = StreamController();
    when(() => watchMonths()).thenAnswer((_) => months.stream);
    when(() => watchMonth(2026, 12)).thenAnswer((_) => december.stream);
    when(() => watchMonth(2026, 11)).thenAnswer((_) => november.stream);
  });

  JournalCubit build() =>
      JournalCubit(watchMonths, watchMonth, deleteNight, Analytics(telemetry));

  test('a month averages its scores and lengths, rounded', () {
    final month = JournalMonth(
      year: 2026,
      month: 12,
      nights: [dec12, dec9, _night(DateTime.utc(2026, 12, 2), score: 70)],
    );
    expect(month.averageScore, 79); // (91 + 77 + 70) / 3 = 79.3
    expect(month.averageLength, const Duration(minutes: 468)); // 468.3
  });

  test('an unscored night is left out of the average score', () {
    final cut = _night(DateTime.utc(2026, 12, 3), score: 20, interrupted: true);
    expect(
      JournalMonth(year: 2026, month: 12, nights: [dec12, cut]).averageScore,
      91,
    );
    expect(
      JournalMonth(year: 2026, month: 12, nights: [cut]).averageScore,
      isNull,
    );
  });

  blocTest<JournalCubit, JournalState>(
    'shows no months when there are no nights',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add(const []);
    },
    expect: () => const [
      JournalState(status: JournalStatus.loading),
      JournalState(status: JournalStatus.ready),
    ],
  );

  blocTest<JournalCubit, JournalState>(
    'shows the months newest first once each has its nights',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add(const [(year: 2026, month: 12), (year: 2026, month: 11)]);
      await pumpEventQueue();
      december.add([dec12, dec9]);
      await pumpEventQueue();
      november.add([nov30]);
    },
    expect: () => [
      const JournalState(status: JournalStatus.loading),
      JournalState(
        status: JournalStatus.ready,
        months: [
          JournalMonth(year: 2026, month: 12, nights: [dec12, dec9]),
          JournalMonth(year: 2026, month: 11, nights: [nov30]),
        ],
      ),
    ],
  );

  blocTest<JournalCubit, JournalState>(
    "follows a month's nights and drops a month that empties",
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add(const [(year: 2026, month: 12), (year: 2026, month: 11)]);
      december.add([dec12, dec9]);
      november.add([nov30]);
      await pumpEventQueue();
      december.add([dec12]);
      await pumpEventQueue();
      months.add(const [(year: 2026, month: 12)]);
    },
    skip: 2,
    expect: () => [
      JournalState(
        status: JournalStatus.ready,
        months: [
          JournalMonth(year: 2026, month: 12, nights: [dec12]),
          JournalMonth(year: 2026, month: 11, nights: [nov30]),
        ],
      ),
      JournalState(
        status: JournalStatus.ready,
        months: [
          JournalMonth(year: 2026, month: 12, nights: [dec12]),
        ],
      ),
    ],
    verify: (_) => expect(november.hasListener, isFalse),
  );

  blocTest<JournalCubit, JournalState>(
    'a failing store shows the failure',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.addError(StateError('disk'));
    },
    skip: 1,
    expect: () => const [JournalState(status: JournalStatus.failed)],
  );

  blocTest<JournalCubit, JournalState>(
    "the failure stays when another month's nights come after it",
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add(const [(year: 2026, month: 12), (year: 2026, month: 11)]);
      await pumpEventQueue();
      december.addError(StateError('disk'));
      await pumpEventQueue();
      november.add([nov30]);
      months.add(const [(year: 2026, month: 11)]);
    },
    skip: 1,
    expect: () => const [JournalState(status: JournalStatus.failed)],
    verify: (_) {
      expect(months.hasListener, isFalse);
      expect(november.hasListener, isFalse);
    },
  );

  blocTest<JournalCubit, JournalState>(
    'Try again starts over after a failure',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.addError(StateError('disk'));
      await pumpEventQueue();
      months = StreamController();
      when(() => watchMonths()).thenAnswer((_) => months.stream);
      await cubit.start();
      months.add(const []);
    },
    skip: 1,
    expect: () => const [
      JournalState(status: JournalStatus.failed),
      JournalState(status: JournalStatus.loading),
      JournalState(status: JournalStatus.ready),
    ],
  );

  blocTest<JournalCubit, JournalState>(
    'a failed delete is counted, so the page tells each one',
    build: build,
    setUp: () =>
        when(() => deleteNight(any()))
            .thenAnswer((_) async => const Err(UnknownFailure('disk'))),
    act: (cubit) async {
      await cubit.start();
      months.add(const []);
      await pumpEventQueue();
      await cubit.delete(dec9);
      await cubit.delete(dec9);
    },
    skip: 2,
    expect: () => const [
      JournalState(status: JournalStatus.ready, failedDeletes: 1),
      JournalState(status: JournalStatus.ready, failedDeletes: 2),
    ],
  );

  blocTest<JournalCubit, JournalState>(
    "delete removes the night's day",
    build: build,
    setUp: () =>
        when(() => deleteNight(any())).thenAnswer((_) async => const Ok(null)),
    act: (cubit) => cubit.delete(dec9),
    expect: () => const <JournalState>[],
    verify: (_) => verify(() => deleteNight(dec9.day)).called(1),
  );

  // A night recovered at launch, or saved from another screen, is stored
  // after the Journal has loaded.
  test('a night saved after the Journal loaded shows at once', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final store = DriftNightRepository(db);
    final cubit = JournalCubit(
      WatchMonths(store),
      WatchMonth(store),
      deleteNight,
      Analytics(telemetry),
    );
    addTearDown(cubit.close);

    await cubit.start();
    await pumpEventQueue();
    expect(cubit.state, const JournalState(status: JournalStatus.ready));

    final shown = expectLater(
      cubit.stream,
      emitsThrough(
        JournalState(
          status: JournalStatus.ready,
          months: [
            JournalMonth(year: 2026, month: 12, nights: [dec9]),
          ],
        ),
      ),
    );
    await store.save(dec9);
    await shown;
  });
}
