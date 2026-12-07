import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/insights/domain/insights_usecases.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/insights/presentation/insights_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _WatchInsights extends Mock implements WatchInsights {}

class _WatchFirstDay extends Mock implements WatchFirstInsightsDay {}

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
  late _WatchFirstDay watchFirstDay;
  late StreamController<DateTime?> firstDay;
  late StreamController<Result<PeriodInsights>> month;

  setUpAll(() => registerFallbackValue(InsightsSpan.week));

  setUp(() {
    watchInsights = _WatchInsights();
    watchFirstDay = _WatchFirstDay();
    firstDay = StreamController.broadcast();
    month = StreamController.broadcast();
    when(() => watchFirstDay()).thenAnswer((_) => firstDay.stream);
    when(() => watchInsights(InsightsSpan.week, back: 0))
        .thenAnswer((_) => Stream.value(Ok(_week)));
    when(() => watchInsights(InsightsSpan.week, back: 1))
        .thenAnswer((_) => Stream.value(Ok(_weekBefore)));
    when(() => watchInsights(InsightsSpan.month, back: 0))
        .thenAnswer((_) => Stream.value(Ok(_month)));
  });

  tearDown(() {
    firstDay.close();
    month.close();
  });

  InsightsCubit build() => InsightsCubit(watchInsights, watchFirstDay);

  group('InsightsState', () {
    test(
      'goes older while the period before reaches the first counted night',
      () {
        InsightsState state(DateTime first) => InsightsState(
          status: InsightsStatus.ready,
          insights: _week,
          firstDay: first,
        );
        expect(state(_d(11, 30)).canGoOlder, isTrue);
        expect(state(_d(12, 1)).canGoOlder, isFalse);
        expect(const InsightsState().canGoOlder, isFalse);
        expect(InsightsState(insights: _week).canGoOlder, isFalse);
      },
    );

    test('the first period is the newest with nothing before it', () {
      expect(const InsightsState().isFirstPeriod, isNull);
      expect(const InsightsState(firstDayKnown: true).isFirstPeriod, isTrue);
      final first = InsightsState(
        insights: _week,
        firstDayKnown: true,
        firstDay: _d(12, 1),
      );
      expect(first.isFirstPeriod, isTrue);
      final past = InsightsState(
        back: 1,
        insights: _weekBefore,
        firstDayKnown: true,
        firstDay: _d(11, 24),
      );
      expect(past.canGoOlder, isFalse);
      expect(past.isFirstPeriod, isFalse);
      final later = InsightsState(
        insights: _week,
        firstDayKnown: true,
        firstDay: _d(11, 1),
      );
      expect(later.isFirstPeriod, isFalse);
    });

    test('goes newer only from an older period', () {
      expect(const InsightsState().canGoNewer, isFalse);
      expect(const InsightsState(back: 2).canGoNewer, isTrue);
    });
  });

  blocTest<InsightsCubit, InsightsState>(
    'starts on the newest week and learns the first counted night',
    build: build,
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      firstDay.add(_d(11, 1));
    },
    expect: () => [
      const InsightsState(),
      InsightsState(status: InsightsStatus.ready, insights: _week),
      InsightsState(
        status: InsightsStatus.ready,
        insights: _week,
        firstDayKnown: true,
        firstDay: _d(11, 1),
      ),
    ],
  );

  blocTest<InsightsCubit, InsightsState>(
    'steps back a week, keeping the shown one while it loads, and forward',
    build: build,
    act: (cubit) async {
      await cubit.start();
      firstDay.add(_d(11, 1));
      await pumpEventQueue();
      await cubit.older();
      await pumpEventQueue();
      await cubit.newer();
      await pumpEventQueue();
    },
    skip: 3,
    expect: () => [
      InsightsState(
        back: 1,
        insights: _week,
        firstDayKnown: true,
        firstDay: _d(11, 1),
      ),
      InsightsState(
        back: 1,
        status: InsightsStatus.ready,
        insights: _weekBefore,
        firstDayKnown: true,
        firstDay: _d(11, 1),
      ),
      InsightsState(
        insights: _weekBefore,
        firstDayKnown: true,
        firstDay: _d(11, 1),
      ),
      InsightsState(
        status: InsightsStatus.ready,
        insights: _week,
        firstDayKnown: true,
        firstDay: _d(11, 1),
      ),
    ],
  );

  blocTest<InsightsCubit, InsightsState>(
    'does not step back past the first counted night or forward past today',
    build: build,
    act: (cubit) async {
      await cubit.start();
      firstDay.add(_d(12, 1));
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
      firstDay.add(_d(11, 1));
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
      firstDay.add(_d(11, 1));
      await cubit.showSpan(InsightsSpan.month);
      await pumpEventQueue();
    },
    expect: () => [
      const InsightsState(),
      const InsightsState(status: InsightsStatus.failed),
    ],
    verify: (_) => expect(firstDay.hasListener, isFalse),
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

  blocTest<InsightsCubit, InsightsState>(
    'two steps in one event follow only the last',
    build: () {
      when(() => watchInsights(InsightsSpan.month, back: 0))
          .thenAnswer((_) => month.stream);
      return build();
    },
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      unawaited(cubit.showSpan(InsightsSpan.month));
      unawaited(cubit.showSpan(InsightsSpan.week));
      await pumpEventQueue();
      month.add(Ok(_month));
      await pumpEventQueue();
    },
    verify: (cubit) {
      expect(cubit.state.span, InsightsSpan.week);
      expect(cubit.state.insights, _week);
      expect(month.hasListener, isFalse);
    },
  );

  blocTest<InsightsCubit, InsightsState>(
    "switching span drops the other span's period while the new one loads",
    build: () {
      when(() => watchInsights(InsightsSpan.month, back: 0))
          .thenAnswer((_) => month.stream);
      return build();
    },
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      await cubit.showSpan(InsightsSpan.month);
    },
    skip: 2,
    expect: () => [const InsightsState(span: InsightsSpan.month)],
  );
}
