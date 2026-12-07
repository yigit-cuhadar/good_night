import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/insights/domain/insights_usecases.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:mocktail/mocktail.dart';

import 'insights_fixtures.dart';

class _MockNights extends Mock implements NightRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

void main() {
  DateTime d(int month, int day) => DateTime.utc(2026, month, day);
  // A local time, so its date is 7 December in any zone.
  final now = DateTime(2026, 12, 7, 12);
  late _MockNights nights;
  late _MockTargets targets;

  setUp(() {
    nights = _MockNights();
    targets = _MockTargets();
    when(() => targets.get()).thenAnswer(
      (_) async => const Ok(
        SleepTargets(goalMinutes: 450, bedTime: 23 * 60, wakeTime: 7 * 60),
      ),
    );
  });

  group('WatchPeriodSummary', () {
    test('reads from 13 days before a past week ends, with the goal', () async {
      final night = [
        for (var day = 2; day <= 4; day++) insightsNight(d(11, day)),
      ];
      when(() => nights.watchSince(any()))
          .thenAnswer((_) => Stream.value(night));
      final watch = WatchPeriodSummary(nights, targets, now: () => now);

      final result = await watch(InsightsPeriod.week(d(11, 2))).first;

      verify(() => nights.watchSince(d(10, 26))).called(1);
      expect(result.valueOrNull!.goalMinutes, 450);
      expect(result.valueOrNull!.nights, hasLength(3));
    });

    test('reads a running month from its first day', () async {
      when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value([]));
      final watch = WatchPeriodSummary(nights, targets, now: () => now);

      final result = await watch(InsightsPeriod.month(2026, 12)).first;

      verify(() => nights.watchSince(d(11, 24))).called(1);
      expect(result.valueOrNull, isNull);
      expect(result.isOk, isTrue);
    });

    test('moves its day on with the clock past midnight', () async {
      final store = StreamController<List<Night>>();
      var clock = DateTime(2026, 11, 3, 23, 50);
      final watch = WatchPeriodSummary(nights, targets, now: () => clock);
      when(() => nights.watchSince(any())).thenAnswer((_) => store.stream);
      final early = [
        for (var day = 1; day <= 3; day++)
          insightsNight(d(11, day), minutesAsleep: 400),
      ];
      final summaries = watch(InsightsPeriod.week(d(11, 1)))
          .map((r) => r.valueOrNull!.debtMinutes)
          .take(2)
          .toList();

      // A night that wakes tomorrow is not yet in today's debt.
      store.add([...early, insightsNight(d(11, 4), minutesAsleep: 300)]);
      await pumpEventQueue();
      clock = DateTime(2026, 11, 4, 0, 10);
      store.add([...early, insightsNight(d(11, 4), minutesAsleep: 300)]);

      expect(await summaries, [3 * 50, 3 * 50 + 150]);
      await store.close();
    });

    test('passes on a failure to read the targets', () async {
      when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value([]));
      when(() => targets.get())
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      final watch = WatchPeriodSummary(nights, targets, now: () => now);

      final result = await watch(InsightsPeriod.week(d(11, 2))).first;

      expect(result.failureOrNull, isA<UnknownFailure>());
    });
  });
}
