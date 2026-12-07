import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/factors.dart';
import '../domain/factors_usecases.dart';

enum FactorsStatus { loading, ready, failed }

/// What the factor bars measure.
enum FactorMeasure { score, timeAsleep }

class FactorsState extends Equatable {
  const FactorsState({
    this.status = FactorsStatus.loading,
    this.summary,
    this.measure = FactorMeasure.score,
    this.open,
  });

  final FactorsStatus status;
  final FactorsSummary? summary;
  final FactorMeasure measure;

  /// The factor whose sentence is shown; null for none.
  final Factor? open;

  @override
  List<Object?> get props => [status, summary, measure, open];
}

/// Insights' Factors card: the factors of the last 90 days, whichever
/// period the page shows, measured by score or by time asleep, with the
/// sentence of the one tapped.
class FactorsCubit extends Cubit<FactorsState> {
  FactorsCubit(this._watchFactors) : super(const FactorsState());

  final WatchFactors _watchFactors;
  StreamSubscription<FactorsSummary>? _subscription;

  void start() {
    _subscription = _watchFactors().listen(
      (summary) => emit(
        FactorsState(
          status: FactorsStatus.ready,
          summary: summary,
          measure: state.measure,
          // A factor no longer ready has no sentence to show.
          open: summary.ready.any((r) => r.factor == state.open)
              ? state.open
              : null,
        ),
      ),
      onError: (Object _) => emit(
        FactorsState(status: FactorsStatus.failed, measure: state.measure),
      ),
    );
  }

  void showMeasure(FactorMeasure measure) => emit(
    FactorsState(
      status: state.status,
      summary: state.summary,
      measure: measure,
      open: state.open,
    ),
  );

  /// Shows [factor]'s sentence, or hides it when it is shown.
  void toggle(Factor factor) => emit(
    FactorsState(
      status: state.status,
      summary: state.summary,
      measure: state.measure,
      open: state.open == factor ? null : factor,
    ),
  );

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
