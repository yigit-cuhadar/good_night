import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/insights/domain/factors.dart';
import 'package:good_night/features/insights/domain/insights_usecases.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:mocktail/mocktail.dart';

import 'insights_fixtures.dart';

class _MockNights extends Mock implements NightRepository {}

class _MockTargets extends Mock implements SleepTargetsRepository {}

void main() {
  DateTime d(int month, int day) => DateTime.utc(2026, month, day);
  // Noon, so the local date is 7 December in any zone within 11 hours.
  final now = DateTime.utc(2026, 12, 7, 12);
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

    test('passes on a failure to read the targets', () async {
      when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value([]));
      when(() => targets.get())
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      final watch = WatchPeriodSummary(nights, targets, now: () => now);

      final result = await watch(InsightsPeriod.week(d(11, 2))).first;

      expect(result.failureOrNull, isA<UnknownFailure>());
    });
  });

  test('WatchFactors reads the last 90 days', () async {
    final night = [for (var i = 0; i < 10; i++) insightsNight(d(12, 7 - i))];
    when(() => nights.watchSince(any())).thenAnswer((_) => Stream.value(night));
    final watch = WatchFactors(nights, now: () => now);

    final result = await watch(
      tags: {
        for (var i = 0; i < 5; i++) d(12, 7 - i): {NightTag.lateMeal},
      },
      activity: const [],
    ).first;

    verify(() => nights.watchSince(d(9, 9))).called(1);
    expect(result.single.factor, NightTag.lateMeal);
  });
}
