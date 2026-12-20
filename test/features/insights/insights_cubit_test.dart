import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';

import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/alarm/domain/alarm_plan.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/insights/domain/insights_usecases.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/insights/presentation/insights_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _WatchInsights extends Mock implements WatchInsights {}

class _WatchFirstDay extends Mock implements WatchFirstInsightsDay {}

class _WatchBedTime extends Mock implements WatchTargetBedTime {}

DateTime _d(int month, int day) => DateTime.utc(2026, month, day);

const _targets = UserTargets(goalMinutes: 480, wakeTime: 7 * 60);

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

final telemetry = RecordingTelemetry();

void main() {
  late _WatchInsights watchInsights;
  late _WatchFirstDay watchFirstDay;
  late _WatchBedTime watchBedTime;
  late StreamController<DateTime?> firstDay;
  late StreamController<int> bedTime;
  late StreamController<Result<PeriodInsights>> month;

  setUpAll(() => registerFallbackValue(InsightsSpan.week));

  setUp(() {
    watchInsights = _WatchInsights();
    watchFirstDay = _WatchFirstDay();
    watchBedTime = _WatchBedTime();
    firstDay = StreamController.broadcast();
    bedTime = StreamController.broadcast();
    month = StreamController.broadcast();
    when(() => watchFirstDay()).thenAnswer((_) => firstDay.stream);
    when(() => watchBedTime()).thenAnswer((_) => bedTime.stream);
    when(() => watchInsights(InsightsSpan.week, back: 0))
        .thenAnswer((_) => Stream.value(Ok(_week)));
    when(() => watchInsights(InsightsSpan.week, back: 1))
        .thenAnswer((_) => Stream.value(Ok(_weekBefore)));
    when(() => watchInsights(InsightsSpan.month, back: 0))
        .thenAnswer((_) => Stream.value(Ok(_month)));
  });

  tearDown(() {
    firstDay.close();
    bedTime.close();
    month.close();
  });

  InsightsCubit build() => InsightsCubit(
    watchInsights,
    watchFirstDay,
    watchBedTime,
    Analytics(telemetry),
  );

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
        expect(InsightsState().canGoOlder, isFalse);
        expect(InsightsState(insights: _week).canGoOlder, isFalse);
      },
    );

    test('the first period is the newest with nothing before it', () {
      expect(InsightsState().isFirstPeriod, isNull);
      expect(InsightsState(firstDayKnown: true).isFirstPeriod, isTrue);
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
      expect(InsightsState().canGoNewer, isFalse);
      expect(InsightsState(back: 2).canGoNewer, isTrue);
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
      InsightsState(),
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
        shownBack: 0,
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
        shownBack: 1,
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
    'while the newer period loads, the period row keeps the shown one\'s '
    'arrows: back to the newest from the first week still steps newer and '
    'is not the first period',
    build: () {
      when(() => watchInsights(InsightsSpan.week, back: 0))
          .thenAnswer((_) => month.stream);
      return build();
    },
    seed: () => InsightsState(
      back: 1,
      status: InsightsStatus.ready,
      insights: _weekBefore,
      firstDayKnown: true,
      firstDay: _d(11, 24),
    ),
    act: (cubit) => cubit.newer(),
    expect: () => [
      InsightsState(
        insights: _weekBefore,
        firstDayKnown: true,
        firstDay: _d(11, 24),
        shownBack: 1,
      ),
    ],
    verify: (cubit) {
      final loading = cubit.state;
      expect(loading.status, InsightsStatus.loading);
      expect(loading.insights, _weekBefore);
      expect(loading.canGoNewer, isTrue);
      expect(loading.isFirstPeriod, isFalse);
    },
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
      InsightsState(),
      InsightsState(status: InsightsStatus.failed),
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
      InsightsState(),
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
    expect: () => [InsightsState(span: InsightsSpan.month)],
  );

  test('the bed time is the computed one until it is read', () {
    expect(InsightsState().bedTime, defaultTargetBedTime);
    expect(defaultTargetBedTime, 22 * 60 + 30);
  });

  blocTest<InsightsCubit, InsightsState>(
    'follows the target bed time and keeps it while stepping and failing',
    build: () {
      when(() => watchInsights(InsightsSpan.month, back: 0))
          .thenAnswer((_) => Stream.value(const Err(UnknownFailure('disk'))));
      return build();
    },
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      bedTime.add(22 * 60 + 15);
      await pumpEventQueue();
      await cubit.showSpan(InsightsSpan.month);
      await pumpEventQueue();
    },
    expect: () => [
      InsightsState(),
      InsightsState(status: InsightsStatus.ready, insights: _week),
      InsightsState(
        status: InsightsStatus.ready,
        insights: _week,
        bedTime: 22 * 60 + 15,
      ),
      InsightsState(span: InsightsSpan.month, bedTime: 22 * 60 + 15),
      InsightsState(
        span: InsightsSpan.month,
        status: InsightsStatus.failed,
        bedTime: 22 * 60 + 15,
      ),
    ],
  );

  blocTest<InsightsCubit, InsightsState>(
    'an unreadable bed time keeps the one shown',
    build: build,
    act: (cubit) async {
      await cubit.start();
      await pumpEventQueue();
      bedTime.addError(const UnknownFailure('disk'));
      await pumpEventQueue();
    },
    verify: (cubit) {
      expect(cubit.state.status, InsightsStatus.ready);
      expect(cubit.state.bedTime, defaultTargetBedTime);
    },
  );
}
