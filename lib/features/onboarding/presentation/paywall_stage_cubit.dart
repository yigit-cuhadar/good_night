import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../../subscription/domain/subscription_usecases.dart';
import '../domain/onboarding_events.dart';
import '../domain/onboarding_usecases.dart';

class PaywallStageState extends Equatable {
  const PaywallStageState({
    this.busy = false,
    this.failure,
    this.trialStepSeen,
  });

  final bool busy;

  /// Marking onboarding done failed; [PaywallStageCubit.finish] tries
  /// again.
  final Failure? failure;

  /// Whether the trial step was passed; null until read.
  final bool? trialStepSeen;

  @override
  List<Object?> get props => [busy, failure, trialStepSeen];
}

/// The nights the trial step tells of: the days of [selected]'s trial
/// counted from [today] ([trialChargeDay]), the plan starting after the
/// last. Null when the step does not show: outside [onboarding], once
/// [seen], before the plans are known, for a plan without a trial or with
/// a win-back offer in its place, and for a one-day trial.
int? trialStepNights({
  required bool onboarding,
  required bool seen,
  required Plan? selected,
  required DateTime today,
}) {
  if (!onboarding || seen || selected == null) return null;
  if (selected.winBack?.free != null) return null;
  final trial = selected.trial;
  if (trial == null) return null;
  final nights = trialChargeDay(trial, today);
  return nights > 1 ? nights : null;
}

/// Onboarding's paywall stage: the trial step before the paywall, kept as
/// passed once Continue is pressed ([trialStepPassed]), and [finish],
/// which marks onboarding done once the user is entitled (a trial
/// started, a restore, or an account that has the subscription already);
/// the router then goes home.
class PaywallStageCubit extends Cubit<PaywallStageState> {
  PaywallStageCubit(this._complete, this._get, this._markSeen, this._events)
    : super(const PaywallStageState());

  final CompleteOnboarding _complete;
  final GetOnboarding _get;
  final MarkTrialStepSeen _markSeen;
  final OnboardingEvents _events;
  bool _logged = false;

  /// Reads whether the trial step was passed; unreadable, it was not, so
  /// the step shows again.
  Future<void> load() async {
    final read = await _get();
    if (read case Err(:final failure)) {
      Log.e('onboarding', 'trial step not read: ${failure.message}');
    }
    if (isClosed) return;
    emit(
      _with(trialStepSeen: read.valueOrNull?.progress.trialStepSeen ?? false),
    );
  }

  /// The trial step showed: logged once, as a step of the flow.
  void trialStepShown() {
    if (_logged) return;
    _logged = true;
    unawaited(_events.onboardingTrialStep());
  }

  /// Continue on the trial step: the paywall shows, and a relaunch opens
  /// it again. Not kept, the step shows again after a relaunch.
  Future<void> trialStepPassed() async {
    if (state.trialStepSeen ?? false) return;
    emit(_with(trialStepSeen: true));
    if (await _markSeen() case Err(:final failure)) {
      Log.e('onboarding', 'trial step not kept: ${failure.message}');
    }
  }

  Future<void> finish() async {
    if (state.busy) return;
    emit(_with(busy: true));
    final done = await _complete();
    // Done, the router has gone home and closed the page.
    if (isClosed) return;
    emit(_with(failure: done.failureOrNull));
  }

  /// [state]'s trial step with the rest given.
  PaywallStageState _with({
    bool busy = false,
    Failure? failure,
    bool? trialStepSeen,
  }) => PaywallStageState(
    busy: busy,
    failure: failure,
    trialStepSeen: trialStepSeen ?? state.trialStepSeen,
  );
}
