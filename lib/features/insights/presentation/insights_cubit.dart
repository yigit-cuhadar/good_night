import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/insights_usecases.dart';
import '../domain/period_summary.dart';

enum InsightsStatus { loading, ready, failed }

class InsightsState extends Equatable {
  const InsightsState({
    this.span = InsightsSpan.week,
    this.back = 0,
    this.status = InsightsStatus.loading,
    this.insights,
    this.firstDayKnown = false,
    this.firstDay,
  });

  final InsightsSpan span;

  /// Whole periods before the newest, which ends today.
  final int back;
  final InsightsStatus status;

  /// The period shown: while another of the same span loads, the one
  /// before it.
  final PeriodInsights? insights;

  /// Whether [firstDay] has been read yet.
  final bool firstDayKnown;

  /// The day of the oldest night Insights counts; null with none.
  final DateTime? firstDay;

  /// The newest period has no newer one.
  bool get canGoNewer => back > 0;

  /// While the period before holds or follows the oldest counted night.
  bool get canGoOlder => switch ((insights, firstDay)) {
    (final insights?, final firstDay?) =>
      !insights.period.previous.last.isBefore(firstDay),
    _ => false,
  };

  /// The newest period with no counted night before it: the user's first,
  /// still gathering its nights. Null until [firstDay] is known.
  bool? get isFirstPeriod => firstDayKnown ? back == 0 && !canGoOlder : null;

  @override
  List<Object?> get props => [
    span,
    back,
    status,
    insights,
    firstDayKnown,
    firstDay,
  ];
}

/// One period of Insights, Week or Month, stepped back and forth a whole
/// period at a time.
class InsightsCubit extends Cubit<InsightsState> {
  InsightsCubit(this._watchInsights, this._watchFirstDay)
    : super(const InsightsState());

  final WatchInsights _watchInsights;
  final WatchFirstInsightsDay _watchFirstDay;

  StreamSubscription<Result<PeriodInsights>>? _insights;
  StreamSubscription<DateTime?>? _firstDay;

  /// Starts following the nights, or starts again after a failure.
  Future<void> start() async {
    await _cancel();
    emit(InsightsState(span: state.span, back: state.back));
    _firstDay = _watchFirstDay().listen(_onFirstDay, onError: _failed);
    _follow();
  }

  /// The newest period of [span].
  Future<void> showSpan(InsightsSpan span) =>
      span == state.span ? Future.value() : _show(span, 0);

  /// Ignored until the period shown has loaded.
  Future<void> older() =>
      state.status == InsightsStatus.ready && state.canGoOlder
      ? _show(state.span, state.back + 1)
      : Future.value();

  Future<void> newer() =>
      state.status == InsightsStatus.ready && state.canGoNewer
      ? _show(state.span, state.back - 1)
      : Future.value();

  /// Keeps the period shown until the next one of the same span loads, so
  /// the page does not flash; another span's numbers would read wrong
  /// under the new span's words. The new period is the state before
  /// anything awaits, so a second step in the same event starts from it.
  Future<void> _show(InsightsSpan span, int back) async {
    if (state.status == InsightsStatus.failed) return;
    final superseded = _insights;
    _insights = null;
    emit(
      InsightsState(
        span: span,
        back: back,
        insights: span == state.span ? state.insights : null,
        firstDayKnown: state.firstDayKnown,
        firstDay: state.firstDay,
      ),
    );
    _follow();
    await superseded?.cancel();
  }

  void _follow() {
    _insights = _watchInsights(state.span, back: state.back).listen(
      (result) => result.fold(
        (insights) => emit(
          InsightsState(
            span: state.span,
            back: state.back,
            status: InsightsStatus.ready,
            insights: insights,
            firstDayKnown: state.firstDayKnown,
            firstDay: state.firstDay,
          ),
        ),
        _failed,
      ),
      onError: _failed,
    );
  }

  void _onFirstDay(DateTime? firstDay) {
    if (state.status == InsightsStatus.failed) return;
    emit(
      InsightsState(
        span: state.span,
        back: state.back,
        status: state.status,
        insights: state.insights,
        firstDayKnown: true,
        firstDay: firstDay,
      ),
    );
  }

  /// Stops following the store: the failure stays until [start] again.
  void _failed(Object error) {
    unawaited(_cancel());
    emit(
      InsightsState(
        span: state.span,
        back: state.back,
        status: InsightsStatus.failed,
      ),
    );
  }

  Future<void> _cancel() async {
    final subscriptions = [?_insights, ?_firstDay];
    _insights = null;
    _firstDay = null;
    for (final subscription in subscriptions) {
      await subscription.cancel();
    }
  }

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
