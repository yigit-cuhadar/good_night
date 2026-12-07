import 'package:good_night/features/night/domain/sleep_targets.dart';

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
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
    when(() => targets.watch()).thenAnswer(
      (_) =>
          Stream.value(const UserTargets(goalMinutes: 450, wakeTime: 7 * 60)),
    );
  });

  group('WatchInsights', () {
    test('reads a week from 13 days before the previous one ends', () async {
      final night = [
        for (var day = 1; day <= 3; day++) insightsNight(d(12, day)),
      ];
      when(() => nights.watchSince(any()))
          .thenAnswer((_) => Stream.value(night));
      final watch = WatchInsights(nights, targets, now: () => now);

      final result = await watch(InsightsSpan.week).first;

      // The previous week ends on 30 November; its debt starts 17 November.
      verify(() => nights.watchSince(d(11, 17))).called(1);
      final insights = result.valueOrNull!;
      expect(insights.period, InsightsPeriod(d(12, 1), d(12, 7)));
      expect(insights.targets.goalMinutes, 450);
      expect(insights.summary!.nights, hasLength(3));
    });

    test('reads a month stepped back from the previous one', () async {
      when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value([]));
      final watch = WatchInsights(nights, targets, now: () => now);

      final result = await watch(InsightsSpan.month, back: 1).first;

      // 9 Oct - 7 Nov, after 9 Sep - 8 Oct.
      verify(() => nights.watchSince(d(9, 9))).called(1);
      expect(result.valueOrNull!.period, InsightsPeriod(d(10, 9), d(11, 7)));
      expect(result.valueOrNull!.summary, isNull);
      expect(result.valueOrNull!.nightsToGo, 3);
    });

    test('moves the period on with the clock past midnight', () async {
      final store = StreamController<List<Night>>();
      var clock = DateTime(2026, 11, 3, 23, 50);
      final watch = WatchInsights(nights, targets, now: () => clock);
      when(() => nights.watchSince(any())).thenAnswer((_) => store.stream);
      final periods = watch(InsightsSpan.week)
          .map((r) => r.valueOrNull!.period.last)
          .take(2)
          .toList();

      store.add([]);
      await pumpEventQueue();
      clock = DateTime(2026, 11, 4, 0, 10);
      store.add([]);

      expect(await periods, [d(11, 3), d(11, 4)]);
      await store.close();
    });

    test('moves the period on at midnight with no night written', () async {
      final store = StreamController<List<Night>>();
      var clock = DateTime(2026, 11, 3, 23, 59, 59, 900);
      final watch = WatchInsights(nights, targets, now: () => clock);
      when(() => nights.watchSince(any())).thenAnswer((_) => store.stream);
      final periods = watch(InsightsSpan.week)
          .map((r) => r.valueOrNull!.period.last)
          .take(2)
          .toList();

      store.add([]);
      await pumpEventQueue();
      clock = DateTime(2026, 11, 4, 0, 0, 0, 10);

      expect(await periods, [d(11, 3), d(11, 4)]);
      await store.close();
    });

    test('catches up on a day missed while the timer slept', () async {
      final store = StreamController<List<Night>>();
      var clock = DateTime(2026, 11, 3, 12);
      final watch = WatchInsights(
        nights,
        targets,
        now: () => clock,
        checkEvery: const Duration(milliseconds: 50),
      );
      when(() => nights.watchSince(any())).thenAnswer((_) => store.stream);
      final periods = watch(InsightsSpan.week)
          .map((r) => r.valueOrNull!.period.last)
          .take(2)
          .toList();

      store.add([]);
      await pumpEventQueue();
      // Long before the timer's midnight: the device slept, or moved east.
      clock = DateTime(2026, 11, 4, 9);

      expect(await periods, [d(11, 3), d(11, 4)]);
      await store.close();
    });

    test('sends nothing more while the day stays the same', () async {
      final store = StreamController<List<Night>>();
      final watch = WatchInsights(
        nights,
        targets,
        now: () => DateTime(2026, 11, 3, 12),
        checkEvery: const Duration(milliseconds: 20),
      );
      when(() => nights.watchSince(any())).thenAnswer((_) => store.stream);
      var sent = 0;
      final subscription = watch(InsightsSpan.week).listen((_) => sent++);

      store.add([]);
      await Future<void>.delayed(const Duration(milliseconds: 150));

      expect(sent, 1);
      await subscription.cancel();
      await store.close();
    });

    test('passes on a failure to read the targets', () async {
      when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value([]));
      when(() => targets.watch())
          .thenAnswer((_) => Stream.error(StateError('disk')));
      final watch = WatchInsights(nights, targets, now: () => now);

      final result = await watch(InsightsSpan.week).first;

      expect(result.failureOrNull, isA<UnknownFailure>());
    });

    test('counts again against new targets', () async {
      final goals = StreamController<UserTargets>();
      when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value([]));
      when(() => targets.watch()).thenAnswer((_) => goals.stream);
      final watch = WatchInsights(nights, targets, now: () => now);
      final seen = <int>[];
      final subscription = watch(InsightsSpan.week)
          .listen((r) => seen.add(r.valueOrNull!.targets.goalMinutes));

      goals.add(const UserTargets(goalMinutes: 450, wakeTime: 7 * 60));
      await pumpEventQueue();
      goals.add(const UserTargets(goalMinutes: 8 * 60, wakeTime: 7 * 60));
      await pumpEventQueue();

      expect(seen, [450, 480]);
      await subscription.cancel();
      await goals.close();
    });
  });

  test('WatchFirstInsightsDay passes on the first scored day', () async {
    when(() => nights.watchFirstScoredDay())
        .thenAnswer((_) => Stream.value(d(11, 2)));

    expect(await WatchFirstInsightsDay(nights)().first, d(11, 2));
  });
}
