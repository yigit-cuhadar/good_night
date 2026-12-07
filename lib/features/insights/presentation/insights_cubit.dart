import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/insights_usecases.dart';
import '../domain/period_summary.dart';

enum InsightsStatus { loading, ready, failed }

class InsightsState extends Equatable {
  const InsightsState({
    this.span = InsightsSpan.week,
    this.back = 0,
    this.status = InsightsStatus.loading,
    this.insights,
    this.oldest,
  });

  final InsightsSpan span;

  /// Whole periods before the newest, which ends today.
  final int back;
  final InsightsStatus status;

  /// The period shown: while another loads, the one before it.
  final PeriodInsights? insights;

  /// The first day of the oldest month with a night; null with none.
  final DateTime? oldest;

  /// The newest period has no newer one.
  bool get canGoNewer => back > 0;

  /// While the period before reaches the oldest month with a night.
  bool get canGoOlder => switch ((insights, oldest)) {
    (final insights?, final oldest?) => !insights.period.previous.last.isBefore(
      oldest,
    ),
    _ => false,
  };

  @override
  List<Object?> get props => [span, back, status, insights, oldest];
}

/// One period of Insights, Week or Month, stepped back and forth a whole
/// period at a time.
class InsightsCubit extends Cubit<InsightsState> {
  InsightsCubit(this._watchInsights, this._watchMonths)
    : super(const InsightsState());

  final WatchInsights _watchInsights;
  final WatchMonths _watchMonths;

  StreamSubscription<Result<PeriodInsights>>? _insights;
  StreamSubscription<List<NightMonth>>? _months;

  /// Starts following the nights, or starts again after a failure.
  Future<void> start() async {
    await _cancel();
    emit(InsightsState(span: state.span, back: state.back));
    _months = _watchMonths().listen(_onMonths, onError: _failed);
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

  /// Keeps the period shown until the next one loads, so the page does not
  /// flash.
  Future<void> _show(InsightsSpan span, int back) async {
    if (state.status == InsightsStatus.failed) return;
    await _insights?.cancel();
    emit(
      InsightsState(
        span: span,
        back: back,
        insights: state.insights,
        oldest: state.oldest,
      ),
    );
    _follow();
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
            oldest: state.oldest,
          ),
        ),
        _failed,
      ),
      onError: _failed,
    );
  }

  void _onMonths(List<NightMonth> months) {
    if (state.status == InsightsStatus.failed) return;
    final oldest = months.isEmpty
        ? null
        : DateTime.utc(months.last.year, months.last.month);
    emit(
      InsightsState(
        span: state.span,
        back: state.back,
        status: state.status,
        insights: state.insights,
        oldest: oldest,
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
    final subscriptions = [?_insights, ?_months];
    _insights = null;
    _months = null;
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
