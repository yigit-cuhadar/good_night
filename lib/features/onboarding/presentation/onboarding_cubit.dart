import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_sun/sun.dart';

import '../../analytics/domain/analytics.dart';
import '../../health/domain/health_averages.dart';
import '../../health/domain/health_usecases.dart';
import '../../night/domain/night_usecases.dart';
import '../../profile/domain/profile_usecases.dart';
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
    this.leadingOn = false,
    this.agreeing = false,
    this.agreeFailure,
    this.connectingHealth = false,
    this.health,
    this.consentOnly = false,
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

  /// In an account whose consent is being read ([OnboardingCubit.signedIn]);
  /// stays once the steps ended, as the router leads on.
  final bool leadingOn;

  /// Recording the consent; the flow moves on once it is.
  final bool agreeing;

  /// The consent was not recorded; the step stays.
  final Failure? agreeFailure;

  /// Asking for Health and reading it; the flow moves on once it has.
  final bool connectingHealth;

  /// Health's usual night for Your sleep so far; null without enough
  /// nights, refused or not asked yet, and the wheels are asked.
  final HealthAverages? health;

  /// The consent is all that is left ([OnboardingProgress.consentOwedBy]):
  /// agreeing ends the steps, and there is no way back to the questions.
  final bool consentOnly;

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

  bool get canGoBack =>
      !consentOnly && step != null && steps.indexOf(step!) > 0;

  OnboardingState copyWith({
    OnboardingStep? step,
    OnboardingAnswers? answers,
    bool? notificationsAllowed,
    bool? locationAllowed,
    bool? completing,
    Failure? Function()? failure,
    bool? leadingOn,
    bool? agreeing,
    Failure? Function()? agreeFailure,
    bool? connectingHealth,
    HealthAverages? Function()? health,
    bool? consentOnly,
  }) => OnboardingState(
    step: step ?? this.step,
    answers: answers ?? this.answers,
    notificationsAllowed: notificationsAllowed ?? this.notificationsAllowed,
    locationAllowed: locationAllowed ?? this.locationAllowed,
    completing: completing ?? this.completing,
    failure: failure != null ? failure() : this.failure,
    leadingOn: leadingOn ?? this.leadingOn,
    agreeing: agreeing ?? this.agreeing,
    agreeFailure: agreeFailure != null ? agreeFailure() : this.agreeFailure,
    connectingHealth: connectingHealth ?? this.connectingHealth,
    health: health != null ? health() : this.health,
    consentOnly: consentOnly ?? this.consentOnly,
  );

  @override
  List<Object?> get props => [
    step,
    answers,
    notificationsAllowed,
    locationAllowed,
    completing,
    failure,
    leadingOn,
    agreeing,
    agreeFailure,
    connectingHealth,
    health,
    consentOnly,
  ];
}

/// Walks the flow's steps ([onboardingSteps]) from what is known, keeping
/// the step reached and the answers so the flow resumes there. Past the
/// consent only by agreeing ([agree]); Health's step moves on through
/// [connectHealth]. Leaving Your sleep so far saves the targets, and once
/// the questions are answered the profile is saved.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(
    this._get,
    this._saveStep,
    this._keepOnboarding,
    this._reachPaywall,
    this._notificationAccess,
    this._locationAccess,
    this._currentUser,
    this._reloadUser,
    this._recordConsent,
    this._storedProfile,
    this._saveTargets,
    this._saveProfile,
    this._connectHealth,
    this._healthAverages,
    this._analytics,
    this._consentUnread, {
    this._now = DateTime.now,
  }) : super(const OnboardingState());

  final GetOnboarding _get;
  final SaveOnboardingStep _saveStep;
  final KeepOnboarding _keepOnboarding;
  final ReachOnboardingPaywall _reachPaywall;
  final GetNotificationAccess _notificationAccess;
  final GetLocationAccess _locationAccess;
  final GetCurrentUser _currentUser;
  final ReloadUser _reloadUser;
  final RecordConsent _recordConsent;
  final GetStoredProfile _storedProfile;
  final SaveSleepTargets _saveTargets;
  final SaveProfile _saveProfile;
  final ConnectHealth _connectHealth;
  final GetHealthAverages _healthAverages;
  final Analytics _analytics;

  /// The router's hold on an account at sign-in past the steps
  /// (`OnboardingGate.consentUnread`): from [load] until the flow ends.
  final ValueNotifier<bool> _consentUnread;
  final DateTime Function() _now;

  /// The guest the flow began with; a sign-in that keeps its uid linked it.
  String? _guest;

  /// The account kept as owing the consent until it is read
  /// ([accountArrived]).
  String? _arrived;

  /// The stage read by [load].
  OnboardingStage _stage = OnboardingStage.steps;

  /// A guest past the steps, at the sign-in step: the stage stays as it is
  /// when the flow ends.
  bool get pastSteps => _stage != OnboardingStage.steps;

  /// The step `onboarding_step` last recorded ([Analytics.loggedStep]).
  OnboardingStep? _logged;

  /// Resumes on the saved step, or on the next one shown when it is left
  /// out now. Unreadable, the flow starts at Welcome. A guest past the
  /// steps (signed out at the paywall, or lapsed) needs an account to
  /// subscribe: it opens on the sign-in step, its stage unchanged. So does
  /// an account there whose email is not verified yet, whose buttons open
  /// Check your email. A verified one owing the consent
  /// ([OnboardingProgress.consentOwedBy]) opens on it, whatever the stage.
  Future<void> load() async {
    final Onboarding saved;
    switch (await _get()) {
      case Ok(:final value):
        saved = value;
      case Err(:final failure):
        Log.e('onboarding', 'not read: ${failure.message}');
        saved = const Onboarding();
    }
    _stage = saved.progress.stage;
    if (pastSteps && _unverified) await _reload();
    final user = _currentUser();
    // Loaded again after a sign-out, for the new guest.
    _guest = user != null && user.isAnonymous ? user.id : null;
    _arrived = null;
    final loaded = state.copyWith(
      answers: saved.answers,
      notificationsAllowed: await _allowed(),
      // Unknown is not allowed: the step then shows.
      locationAllowed:
          (await _locationAccess()).valueOrNull == LocationAccess.allowed,
      // An account whose session ended while its consent was read leaves it.
      leadingOn: false,
    );
    final toSignIn = pastSteps && (_guest != null || _unverified);
    _consentUnread.value = toSignIn;
    // Past the steps only an account owing the consent, or a guest (the
    // router) is here: the stage is kept, so an entitlement that comes
    // back lets it in again.
    final owedBy = saved.progress.consentOwedBy;
    // Owed by another user (a stale mark), it is ignored.
    final consentOnly =
        !toSignIn && _guest == null && owedBy != null && owedBy == user?.id;
    final agreed = consentOnly && await _agreed(owedBy);
    // Another user came meanwhile: their own load is the one that counts.
    if (isClosed || _currentUser()?.id != user?.id) return;
    if (agreed) {
      // The mark cleared, the router leads on; not cleared, the step asks.
      final ended = await _end(saved.progress.step, saved.answers);
      if (ended.isOk || isClosed) return;
    }
    // A guest past the steps goes back to sign in; one signed out of the
    // account owing it before then starts over, its answers being the
    // account's.
    final step = consentOnly
        ? OnboardingStep.consent
        : toSignIn
        ? OnboardingStep.signIn
        : _guest != null && owedBy != null
        ? OnboardingStep.welcome
        : _from(loaded.steps, saved.progress.step);
    // Resumed on Your sleep so far: Health's nights are read again.
    final health = step == OnboardingStep.sleepSoFar
        ? await _readHealth()
        : null;
    emit(
      loaded.copyWith(
        step: step,
        health: () => health,
        consentOnly: consentOnly,
      ),
    );
    _logStep(step, resumed: true);
  }

  /// The next step, with [answers] when the step gave some; after the last
  /// one, the paywall. Not past the consent, which only [agree] passes.
  Future<void> next({OnboardingAnswers? answers}) async {
    if (state.step == OnboardingStep.consent) return;
    await _advance(answers);
  }

  /// The age wheel's [age] kept as the birth year, or null for "Prefer not
  /// to say"; then the next step.
  Future<void> answerAge(int? age) => next(
    answers: state.answers.copyWith(
      birthYear: () => age == null ? null : birthYearFor(age, _now().year),
    ),
  );

  /// The age the wheel shows: the one answered, or where it starts.
  int get shownAge => ageFor(state.answers.birthYear, _now().year);

  /// "Agree and continue": records the health data and analytics consent,
  /// then moves on; not recorded, the step stays with [agreeFailure].
  Future<void> agree() async {
    if (state.step != OnboardingStep.consent || state.agreeing) return;
    emit(state.copyWith(agreeing: true, agreeFailure: () => null));
    final uid = _currentUser()?.id;
    final recorded = uid == null
        ? const Err<void>(AuthFailure('Nobody is signed in'))
        : await _recordConsent(uid);
    if (recorded case Err(:final failure)) {
      emit(state.copyWith(agreeing: false, agreeFailure: () => failure));
      return;
    }
    emit(state.copyWith(agreeing: false));
    await (state.consentOnly ? _finish() : _advance(null));
  }

  /// "Allow Apple Health": asks for Health and waits for the import, as
  /// iOS never says whether reading was allowed, then reads its usual
  /// night. A watch among the nights answers the Watch step. Refused, with
  /// too few nights or failing, Your sleep so far asks the wheels.
  Future<void> connectHealth() async {
    if (state.step != OnboardingStep.health || state.connectingHealth) return;
    emit(state.copyWith(connectingHealth: true));
    if (await _connectHealth(PermissionWhere.onboarding) case Err(
      :final failure,
    )) {
      Log.e('onboarding', 'health not connected: ${failure.message}');
    }
    final health = await _readHealth();
    emit(state.copyWith(connectingHealth: false, health: () => health));
    await _advance(
      state.answers.copyWith(watchFound: health?.watchFound ?? false),
    );
  }

  Future<void> _advance(OnboardingAnswers? answers) async {
    final step = state.step;
    if (step == null || state.completing) return;
    var moved = state.copyWith(answers: answers);
    if (step == OnboardingStep.sleepSoFar) {
      moved = moved.copyWith(answers: await _keepTargets(moved.answers));
    }
    if (step == OnboardingStep.sleepSoFar || step == OnboardingStep.watch) {
      _keepProfile(moved.answers);
    }
    // Tonight's alarm asks for notifications, and the nudge again; allowed,
    // back leaves the nudge out.
    if (step == OnboardingStep.smartWake ||
        step == OnboardingStep.bedtimeNudge) {
      moved = moved.copyWith(notificationsAllowed: await _allowed());
    }
    final after = moved.steps.where((s) => s.index > step.index);
    if (after.isEmpty) {
      emit(moved);
      await _finish();
      return;
    }
    // Signed in already, by a sign-in left with back: it leads on from here,
    // once.
    final user = _currentUser();
    if (after.first == OnboardingStep.signIn &&
        user != null &&
        !user.isAnonymous &&
        !user.needsEmailVerification) {
      if (state.leadingOn) return;
      emit(moved);
      await signedIn();
      return;
    }
    await _go(moved.copyWith(step: after.first));
  }

  /// Not now on a permission's step: on, without asking.
  Future<void> notNow(PermissionKind kind) async {
    unawaited(
      _analytics.permissionResult(
        kind,
        PermissionResult.notNow,
        PermissionWhere.onboarding,
      ),
    );
    await next();
  }

  Future<void> back() async {
    final step = state.step;
    if (!state.canGoBack || state.completing) return;
    await _go(
      state.copyWith(step: state.steps.lastWhere((s) => s.index < step!.index)),
    );
  }

  /// An account took the guest's place at the sign-in step, its email
  /// perhaps not verified yet. Past the steps it is kept as owing the
  /// consent until [signedIn] has read it, so that a relaunch in between
  /// does not go home without it; in the steps a relaunch is back here.
  Future<void> accountArrived() async {
    final user = _currentUser();
    if (!_consentUnread.value ||
        user == null ||
        user.isAnonymous ||
        user.id == _arrived) {
      return;
    }
    _arrived = user.id;
    await _keep(
      OnboardingProgress(
        step: state.step!,
        stage: _stage,
        consentOwedBy: user.id,
      ),
    );
  }

  /// Signed in ("I already have an account" or the sign-in step), or
  /// already in an account; also the retry after a failure. Signed in to
  /// an existing account, the questions left are skipped and the paywall
  /// follows (Studio › D8 A); that account's profile is left as it is.
  /// The guest linked instead keeps its uid: its profile is written again,
  /// and from Welcome the questions go on, as no account had answered them
  /// or agreed to the consent. An account with no consent saved, or whose
  /// consent is read as not given gets the consent step alone first (SPEC
  /// Decisions › Consent), kept for a relaunch. True when that ended the
  /// steps, and the router leads on; false when the flow stays. Left with
  /// back while the consent is read, the flow leads on all the same. Before
  /// [load] has ended it does nothing, as [load] reads the account itself.
  Future<bool> signedIn() async {
    if (state.step == null) return false;
    await accountArrived();
    if (isClosed) return false;
    final user = _currentUser();
    final inAccount = user != null && !user.isAnonymous;
    final linked = inAccount && user.id == _guest;
    // Once in an account, the guest is gone: a retry writes nothing.
    if (inAccount) _guest = null;
    if (linked) {
      _keepProfile(state.answers);
      if (state.step != OnboardingStep.signIn) {
        // Elsewhere the user went on meanwhile, and does so from there.
        if (state.step == OnboardingStep.welcome) await _advance(null);
        return false;
      }
    }
    if (inAccount) {
      emit(state.copyWith(leadingOn: true));
      final consented = await _consented(user.id);
      // Another user came meanwhile: the answer is not theirs.
      if (isClosed || _currentUser()?.id != user.id) return false;
      if (!consented) {
        emit(
          state.copyWith(
            step: OnboardingStep.consent,
            consentOnly: true,
            leadingOn: false,
          ),
        );
        _logStep(OnboardingStep.consent, resumed: false);
        // The stage stays; the router keeps the account on the consent.
        await _keep(
          OnboardingProgress(
            step: OnboardingStep.consent,
            stage: _stage,
            consentOwedBy: user.id,
          ),
        );
        return false;
      }
    }
    return _finish();
  }

  bool get _unverified => _currentUser()?.needsEmailVerification ?? false;

  /// The email may have been verified in the browser since: Firebase only
  /// hears of it when asked. Later than this, the account arrives as at
  /// sign-in ([signedIn]).
  Future<void> _reload() async {
    try {
      await _reloadUser().timeout(_readLimit);
    } on TimeoutException {
      Log.e('onboarding', 'user not reloaded within $_readLimit');
    }
  }

  /// How long [load] waits for the network, as nothing shows meanwhile.
  static const _readLimit = Duration(seconds: 3);

  /// Unreadable (offline) goes on as given: only a stored answer of no
  /// consent holds the flow.
  Future<bool> _consented(String uid) async {
    switch (await _storedProfile(uid)) {
      case Ok(:final value):
        return value.consented;
      case Err(:final failure):
        Log.e('onboarding', 'consent not read: ${failure.message}');
        return true;
    }
  }

  /// Whether the account owing the consent has given it after all: killed
  /// before the answer was read, or on another device. Unreadable, it still
  /// owes it; offline the read can take long, and nothing shows meanwhile.
  Future<bool> _agreed(String uid) =>
      _storedProfile(uid)
          .then((read) => read.valueOrNull?.consented ?? false)
          .timeout(_readLimit, onTimeout: () => false);

  Future<void> _keep(OnboardingProgress progress) async {
    if (await _keepOnboarding(progress) case Err(:final failure)) {
      Log.e('onboarding', 'progress not kept: ${failure.message}');
    }
  }

  /// Each resume, and a move only to another step than the one last
  /// recorded: into or out of Watch, which counts as Your sleep so far,
  /// logs nothing.
  void _logStep(OnboardingStep step, {required bool resumed}) {
    final logged = Analytics.loggedStep(step);
    if (!resumed && logged == _logged) return;
    _logged = logged;
    unawaited(_analytics.onboardingStep(step));
  }

  Future<void> _go(OnboardingState moved) async {
    emit(moved);
    _logStep(moved.step!, resumed: false);
    final saved = await _saveStep((step: moved.step!, answers: moved.answers));
    if (saved case Err(:final failure)) {
      // Resuming falls back to an earlier step; the flow goes on.
      Log.e('onboarding', 'step not kept: ${failure.message}');
    }
  }

  /// Whether the steps ended.
  Future<bool> _finish() async {
    if (state.completing) return false;
    emit(state.copyWith(completing: true, failure: () => null));
    final ended = await _end(state.step!, state.answers);
    // Not kept, the flow stays, to try again.
    if (ended.isOk) _consentUnread.value = false;
    emit(
      state.copyWith(
        completing: false,
        failure: () => ended.failureOrNull,
        leadingOn: ended.isOk && state.leadingOn,
      ),
    );
    return ended.isOk;
  }

  /// A done onboarding stays done, never demoted; either write clears the
  /// consent owed.
  Future<Result<void>> _end(OnboardingStep step, OnboardingAnswers answers) =>
      pastSteps
      ? _keepOnboarding(OnboardingProgress(step: step, stage: _stage))
      : _reachPaywall((step: step, answers: answers));

  /// Saves the targets the usual bed and wake give, the wheels' start
  /// when not picked; not saved, the defaults stay and the flow goes on.
  Future<OnboardingAnswers> _keepTargets(OnboardingAnswers answers) async {
    final bed = offeredBed(answers.bedMinute ?? defaultBed);
    final wake = offeredWake(answers.wakeMinute ?? defaultWake);
    final saved = await _saveTargets(
      targetsFrom(bedMinute: bed, wakeMinute: wake),
    );
    if (saved case Err(:final failure)) {
      Log.e('onboarding', 'targets not kept: ${failure.message}');
    }
    return answers.copyWith(bedMinute: bed, wakeMinute: wake);
  }

  /// Saves the profile once the questions have made it, without holding
  /// the flow: offline, the write waits for the network. Not saved, the
  /// answers stay on the device and the write is retried
  /// (`ProfileRetryTrigger`).
  void _keepProfile(OnboardingAnswers answers) {
    final profile = answers.profile;
    final uid = _currentUser()?.id;
    if (profile == null || uid == null) return;
    unawaited(
      _saveProfile((uid: uid, profile: profile)).then((saved) {
        if (saved case Err(:final failure)) {
          Log.e('onboarding', 'profile not kept: ${failure.message}');
        }
      }),
    );
  }

  /// Null when unreadable, as without enough nights.
  Future<HealthAverages?> _readHealth() async {
    switch (await _healthAverages()) {
      case Ok(:final value):
        return value;
      case Err(:final failure):
        Log.e('onboarding', 'health not read: ${failure.message}');
        return null;
    }
  }

  /// Unknown is not allowed: the nudge then shows.
  Future<bool> _allowed() async =>
      (await _notificationAccess(const NoParams())).valueOrNull ?? false;

  static OnboardingStep _from(List<OnboardingStep> steps, OnboardingStep at) =>
      steps.firstWhere((s) => s.index >= at.index, orElse: () => steps.last);
}
