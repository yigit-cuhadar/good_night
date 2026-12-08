import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding_usecases.dart';

class PaywallStageState extends Equatable {
  const PaywallStageState({this.busy = false, this.failure});

  final bool busy;

  /// Marking onboarding done failed; [PaywallStageCubit.finish] tries
  /// again.
  final Failure? failure;

  @override
  List<Object?> get props => [busy, failure];
}

/// Onboarding's paywall stage: [finish] marks onboarding done once the
/// user is entitled (a trial started, a restore, or an account that has
/// the subscription already), and the router then goes home.
class PaywallStageCubit extends Cubit<PaywallStageState> {
  PaywallStageCubit(this._complete) : super(const PaywallStageState());

  final CompleteOnboarding _complete;

  Future<void> finish() async {
    if (state.busy) return;
    emit(const PaywallStageState(busy: true));
    final done = await _complete();
    // Done, the router has gone home and closed the page.
    if (isClosed) return;
    emit(PaywallStageState(failure: done.failureOrNull));
  }
}
