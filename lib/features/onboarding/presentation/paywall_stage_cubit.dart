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

/// What the trial step tells: the trial's [nights], counted from tonight
/// as night 1, and the night its reminder comes ([trialReminderDay]; null
/// for a trial too short for one).
typedef TrialStory = ({int nights, int? reminderNight});

/// The trial step's story of [selected]'s trial started [today], its
/// nights being the days to the charge ([trialChargeDay]). Null when the
/// step does not show: outside [onboarding], once [seen], before the plans
/// are known, for a plan without a trial or with a win-back offer in its
/// place, and for a one-day trial.
TrialStory? trialStory({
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
  if (nights <= 1) return null;
  // Day d's night is night d + 1, tonight (day 0) being the first.
  final reminderDay = trialReminderDay(trial, today);
  return (
    nights: nights,
    reminderNight: reminderDay == null ? null : reminderDay + 1,
  );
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
    _seen(read.valueOrNull?.progress.trialStepSeen ?? false);
  }

  /// The trial step showed: logged once, as a step of the flow.
  void trialStepShown() {
    if (_logged) return;
    _logged = true;
    unawaited(_events.onboardingTrialStep());
  }

  /// The trial step's button: the paywall shows, and a relaunch opens it
  /// again. Not kept, the step shows again after a relaunch.
  Future<void> trialStepPassed() async {
    if (state.trialStepSeen ?? false) return;
    _seen(true);
    if (await _markSeen() case Err(:final failure)) {
      Log.e('onboarding', 'trial step not kept: ${failure.message}');
    }
  }

  Future<void> finish() async {
    if (state.busy) return;
    emit(PaywallStageState(busy: true, trialStepSeen: state.trialStepSeen));
    final done = await _complete();
    // Done, the router has gone home and closed the page.
    if (isClosed) return;
    emit(
      PaywallStageState(
        failure: done.failureOrNull,
        trialStepSeen: state.trialStepSeen,
      ),
    );
  }

  /// [seen] as the trial step's, a finish under way and its failure kept.
  void _seen(bool seen) => emit(
    PaywallStageState(
      busy: state.busy,
      failure: state.failure,
      trialStepSeen: seen,
    ),
  );
}
