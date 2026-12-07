import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/insights/domain/insights_usecases.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/insights/presentation/insights_cubit.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _WatchInsights extends Mock implements WatchInsights {}

class _WatchMonths extends Mock implements WatchMonths {}

DateTime _d(int month, int day) => DateTime.utc(2026, month, day);

const _targets = SleepTargets(
  goalMinutes: 480,
  bedTime: 23 * 60,
  wakeTime: 7 * 60,
);

/// A period without nights; only its days matter here.
PeriodInsights _insights(InsightsPeriod period) => PeriodInsights(
  period: period,
  targets: _targets,
  nights: const [],
  summary: null,
  previous: null,
);

final _week = _insights(InsightsPeriod(_d(12, 1), _d(12, 7)));
final _weekBefore = _insights(InsightsPeriod(_d(11, 24), _d(11, 30)));
final _month = _insights(InsightsPeriod(_d(11, 8), _d(12, 7)));

void main() {
  late _WatchInsights watchInsights;
  late _WatchMonths watchMonths;
  late StreamController<List<NightMonth>> months;

  setUpAll(() => registerFallbackValue(InsightsSpan.week));

  setUp(() {
    watchInsights = _WatchInsights();
    watchMonths = _WatchMonths();
    months = StreamController.broadcast();
    when(() => watchMonths()).thenAnswer((_) => months.stream);
    when(() => watchInsights(InsightsSpan.week, back: 0))
        .thenAnswer((_) => Stream.value(Ok(_week)));
    when(() => watchInsights(InsightsSpan.week, back: 1))
        .thenAnswer((_) => Stream.value(Ok(_weekBefore)));
    when(() => watchInsights(InsightsSpan.month, back: 0))
        .thenAnswer((_) => Stream.value(Ok(_month)));
  });

  tearDown(() => months.close());

  InsightsCubit build() => InsightsCubit(watchInsights, watchMonths);

  group('InsightsState', () {
    test('goes older while the period before reaches the oldest month', () {
      InsightsState state(DateTime oldest) => InsightsState(
        status: InsightsStatus.ready,
        insights: _week,
        oldest: oldest,
      );
      expect(state(_d(11, 1)).canGoOlder, isTrue);
      expect(state(_d(12, 1)).canGoOlder, isFalse);
      expect(const InsightsState().canGoOlder, isFalse);
      expect(InsightsState(insights: _week).canGoOlder, isFalse);
    });

    test('goes newer only from an older period', () {
      expect(const InsightsState().canGoNewer, isFalse);
      expect(const InsightsState(back: 2).canGoNewer, isTrue);
    });
  });

  blocTest<InsightsCubit, InsightsState>(
    'starts on the newest week and learns the oldest month',
    build: build,
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      months.add([(year: 2026, month: 12), (year: 2026, month: 11)]);
    },
    expect: () => [
      const InsightsState(),
      InsightsState(status: InsightsStatus.ready, insights: _week),
      InsightsState(
        status: InsightsStatus.ready,
        insights: _week,
        oldest: _d(11, 1),
      ),
    ],
  );

  blocTest<InsightsCubit, InsightsState>(
    'steps back a week, keeping the shown one while it loads, and forward',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add([(year: 2026, month: 11)]);
      await pumpEventQueue();
      await cubit.older();
      await pumpEventQueue();
      await cubit.newer();
      await pumpEventQueue();
    },
    skip: 3,
    expect: () => [
      InsightsState(back: 1, insights: _week, oldest: _d(11, 1)),
      InsightsState(
        back: 1,
        status: InsightsStatus.ready,
        insights: _weekBefore,
        oldest: _d(11, 1),
      ),
      InsightsState(insights: _weekBefore, oldest: _d(11, 1)),
      InsightsState(
        status: InsightsStatus.ready,
        insights: _week,
        oldest: _d(11, 1),
      ),
    ],
  );

  blocTest<InsightsCubit, InsightsState>(
    'does not step back past the oldest month or forward past today',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add([(year: 2026, month: 12)]);
      await pumpEventQueue();
      await cubit.older();
      await cubit.newer();
    },
    verify: (cubit) {
      expect(cubit.state.back, 0);
      verifyNever(() => watchInsights(any(), back: 1));
    },
  );

  blocTest<InsightsCubit, InsightsState>(
    'switching to Month shows its newest period',
    build: build,
    act: (cubit) async {
      await cubit.start();
      months.add([(year: 2026, month: 11)]);
      await pumpEventQueue();
      await cubit.older();
      await pumpEventQueue();
      expect(cubit.state.back, 1);
      await cubit.showSpan(InsightsSpan.month);
      await pumpEventQueue();
    },
    verify: (cubit) {
      expect(cubit.state.span, InsightsSpan.month);
      expect(cubit.state.back, 0);
      expect(cubit.state.insights, _month);
    },
  );

  blocTest<InsightsCubit, InsightsState>(
    'a failure stops following until started again',
    build: () {
      when(() => watchInsights(InsightsSpan.week, back: 0))
          .thenAnswer((_) => Stream.value(const Err(UnknownFailure('disk'))));
      return build();
    },
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      months.add([(year: 2026, month: 11)]);
      await cubit.showSpan(InsightsSpan.month);
      await pumpEventQueue();
    },
    expect: () => [
      const InsightsState(),
      const InsightsState(status: InsightsStatus.failed),
    ],
    verify: (_) => expect(months.hasListener, isFalse),
  );

  blocTest<InsightsCubit, InsightsState>(
    'tries again after a failure',
    build: () {
      var calls = 0;
      when(() => watchInsights(InsightsSpan.week, back: 0)).thenAnswer(
        (_) => Stream.value(
          calls++ == 0 ? const Err(UnknownFailure('disk')) : Ok(_week),
        ),
      );
      return build();
    },
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      await cubit.start();
      await pumpEventQueue();
    },
    skip: 2,
    expect: () => [
      const InsightsState(),
      InsightsState(status: InsightsStatus.ready, insights: _week),
    ],
  );
}
