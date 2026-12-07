import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding_usecases.dart';

class PaywallPlaceholderState extends Equatable {
  const PaywallPlaceholderState({this.busy = false, this.failure});

  final bool busy;

  /// Marking onboarding done failed; Continue tries again.
  final Failure? failure;

  @override
  List<Object?> get props => [busy, failure];
}

/// The paywall's place until feature 15: Continue marks onboarding done,
/// and the router then goes home.
class PaywallPlaceholderCubit extends Cubit<PaywallPlaceholderState> {
  PaywallPlaceholderCubit(this._complete)
    : super(const PaywallPlaceholderState());

  final CompleteOnboarding _complete;

  Future<void> finish() async {
    if (state.busy) return;
    emit(const PaywallPlaceholderState(busy: true));
    final done = await _complete();
    emit(PaywallPlaceholderState(failure: done.failureOrNull));
  }
}
