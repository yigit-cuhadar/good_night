import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_sun/sun.dart';

import '../domain/onboarding.dart';
import '../domain/onboarding_usecases.dart';
import '../../sun/domain/sun_usecases.dart';

class OnboardingState extends Equatable {
  const OnboardingState({
    this.step,
    this.answers = const OnboardingAnswers(),
    this.notificationsAllowed = false,
    this.locationAllowed = false,
    this.completing = false,
    this.failure,
  });

  /// Null while loading.
  final OnboardingStep? step;
  final OnboardingAnswers answers;
  final bool notificationsAllowed;

  /// Read when the flow loads; the step's own answer does not drop it.
  final bool locationAllowed;

  /// Ending the steps for the paywall; the router then moves on.
  final bool completing;

  /// Ending the steps failed; [OnboardingCubit.signedIn] tries again and
  /// clears it.
  final Failure? failure;

  List<OnboardingStep> get steps => onboardingSteps(
    watchFound: answers.watchFound,
    notificationsAllowed: notificationsAllowed,
    locationAllowed: locationAllowed,
  );

  /// The bar's fill: the paywall after the last step counts as one more.
  double get progress {
    final all = steps;
    return (all.indexOf(step!) + 1) / (all.length + 1);
  }

  bool get canGoBack => step != null && steps.indexOf(step!) > 0;

  OnboardingState copyWith({
    OnboardingStep? step,
    OnboardingAnswers? answers,
    bool? notificationsAllowed,
    bool? locationAllowed,
    bool? completing,
    Failure? Function()? failure,
  }) => OnboardingState(
    step: step ?? this.step,
    answers: answers ?? this.answers,
    notificationsAllowed: notificationsAllowed ?? this.notificationsAllowed,
    locationAllowed: locationAllowed ?? this.locationAllowed,
    completing: completing ?? this.completing,
    failure: failure != null ? failure() : this.failure,
  );

  @override
  List<Object?> get props => [
    step,
    answers,
    notificationsAllowed,
    locationAllowed,
    completing,
    failure,
  ];
}

/// Walks the flow's steps ([onboardingSteps]) from what is known, keeping
/// the step reached and the answers so the flow resumes there.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(
    this._get,
    this._saveStep,
    this._reachPaywall,
    this._notificationAccess,
    this._locationAccess,
  ) : super(const OnboardingState());

  final GetOnboarding _get;
  final SaveOnboardingStep _saveStep;
  final ReachOnboardingPaywall _reachPaywall;
  final GetNotificationAccess _notificationAccess;
  final GetLocationAccess _locationAccess;

  /// Resumes on the saved step, or on the next one shown when it is left
  /// out now. Unreadable, the flow starts at Welcome.
  Future<void> load() async {
    final Onboarding saved;
    switch (await _get()) {
      case Ok(:final value):
        saved = value;
      case Err(:final failure):
        Log.e('onboarding', 'not read: ${failure.message}');
        saved = const Onboarding();
    }
    final loaded = state.copyWith(
      answers: saved.answers,
      notificationsAllowed: await _allowed(),
      // Unknown is not allowed: the step then shows.
      locationAllowed:
          (await _locationAccess()).valueOrNull == LocationAccess.allowed,
    );
    emit(loaded.copyWith(step: _from(loaded.steps, saved.progress.step)));
  }

  /// The next step, with [answers] when the step gave some; after the last
  /// one, the paywall.
  Future<void> next({OnboardingAnswers? answers}) async {
    final step = state.step;
    if (step == null || state.completing) return;
    var moved = state.copyWith(answers: answers);
    // Tonight's alarm asks for notifications.
    if (step == OnboardingStep.smartWake) {
      moved = moved.copyWith(notificationsAllowed: await _allowed());
    }
    final after = moved.steps.where((s) => s.index > step.index);
    if (after.isEmpty) {
      emit(moved);
      return _finish();
    }
    await _go(moved.copyWith(step: after.first));
  }

  Future<void> back() async {
    final step = state.step;
    if (!state.canGoBack || state.completing) return;
    await _go(
      state.copyWith(step: state.steps.lastWhere((s) => s.index < step!.index)),
    );
  }

  /// Signed in to an account ("I already have an account" or the sign-in
  /// step), or already in one: the questions left are skipped and the
  /// paywall follows (Studio › D8 A). Also the retry after a failure.
  Future<void> signedIn() => _finish();

  Future<void> _go(OnboardingState moved) async {
    emit(moved);
    final saved = await _saveStep((step: moved.step!, answers: moved.answers));
    if (saved case Err(:final failure)) {
      // Resuming falls back to an earlier step; the flow goes on.
      Log.e('onboarding', 'step not kept: ${failure.message}');
    }
  }

  Future<void> _finish() async {
    if (state.completing) return;
    emit(state.copyWith(completing: true, failure: () => null));
    final ended = await _reachPaywall((
      step: state.step!,
      answers: state.answers,
    ));
    emit(state.copyWith(completing: false, failure: () => ended.failureOrNull));
  }

  /// Unknown is not allowed: the nudge then shows.
  Future<bool> _allowed() async =>
      (await _notificationAccess(const NoParams())).valueOrNull ?? false;

  static OnboardingStep _from(List<OnboardingStep> steps, OnboardingStep at) =>
      steps.firstWhere((s) => s.index >= at.index, orElse: () => steps.last);
}
