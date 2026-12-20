import 'dart:async';

import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../../alarm/domain/alarm_entities.dart';
import '../../capture/domain/capture_entities.dart';
import '../../insights/domain/period_summary.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_events.dart';
import '../../onboarding/domain/onboarding.dart';
import '../../onboarding/domain/onboarding_events.dart';
import '../../subscription/domain/paywall_variant.dart';
import '../../subscription/domain/subscription_events.dart';

/// A permission the app asks for.
enum PermissionKind { microphone, notifications, health, location }

/// What came of an ask: [unknown] where the system never tells, as Apple
/// Health does not.
enum PermissionResult {
  allowed('allowed'),
  refused('refused'),
  notNow('not_now'),
  unknown('unknown');

  const PermissionResult(this.code);
  final String code;
}

/// Where a permission was asked.
enum PermissionWhere {
  onboarding('onboarding'),
  nightSetup('night_setup'),
  tonight('tonight'),
  settings('settings');

  const PermissionWhere(this.code);
  final String code;
}

/// How a night was ended: held to the end in Sleep mode, the ringing
/// screen's Hold to stop, Stop from the alarm's notification, the night's
/// 14 hours running out, or a night ended while the app was away and found
/// at launch with its alarm stopped.
enum NightEndHow {
  hold('hold'),
  alarmScreen('alarm_screen'),
  alarmNotification('alarm_notification'),
  limit('limit'),
  endedAway('ended_away');

  const NightEndHow(this.code);
  final String code;
}

/// What became of an ended night: stored, not stored (its day had a
/// night, or it was discarded), or ending failed.
enum NightEndResult {
  kept('kept'),
  notKept('not_kept'),
  failed('failed');

  const NightEndResult(this.code);
  final String code;
}

/// A night kept at launch: one a killed app left open, or an ended one
/// whose save never happened.
enum RecoveredKind { killed, unsaved }

/// Where the sounds' mixer is: the Sounds tab, Night setup's card, Sleep
/// mode's control, or onboarding's First mix (which plays nothing itself:
/// the music bed plays its mix).
enum SoundPlace {
  sounds('sounds'),
  nightSetup('night_setup'),
  sleepMode('sleep_mode'),
  firstMix('first_mix');

  const SoundPlace(this.code);
  final String code;
}

/// Where a night was deleted.
enum NightDeleteWhere { journal, report }

/// A setting changed in Settings.
enum SettingKind {
  alarmWindow('alarm_window'),
  snooze('snooze'),
  snoozeLimit('snooze_limit'),
  reminder('reminder'),
  reminderLead('reminder_lead'),
  haptics('haptics'),
  language('language');

  const SettingKind(this.code);
  final String code;
}

/// What a tapped notification was: a pushed announcement, the bedtime
/// reminder or the trial reminder.
enum NotificationKind { announcement, bedtime, trial }

/// The review prompt's answer: Yes, Not really then Write to us, or closed
/// without either.
enum ReviewReply {
  liked('liked'),
  writeToUs('write_to_us'),
  closed('closed');

  const ReviewReply(this.code);
  final String code;
}

/// The user property `premium`: in a trial, subscribed, without the
/// entitlement after onboarding (which needs it, so they had one), or
/// never entitled.
enum PremiumTier { trial, premium, lapsed, none }

/// The app's analytics: every event, user property and screen with its
/// name and parameters, in one place (`spec/analytics.md`). Names are
/// snake_case; values are codes, never free text; flags are the strings
/// `"true"` and `"false"`. Never fails, and drops everything while
/// collection is off ([Telemetry]).
///
/// What may be sent of the user's sleep is where a night came from (its
/// source: the phone, the health store, both, or entered by hand) and a
/// summary of the nights the phone measured, only that ([nightKept]).
/// Never a value from Apple Health or Health Connect or derived from it
/// (times, stages, score, heart rate; a merged night's values included),
/// that the health store found a watch, recordings or what a clip holds,
/// sex, age, any onboarding answer (reasons, factors, the watch), tags,
/// mood, notes, bed or wake targets, the dates of nights, names or emails.
class Analytics
    implements
        OnboardingEvents,
        SubscriptionEvents,
        NightEvents,
        AccountEvents {
  const Analytics(this._telemetry);
  final Telemetry _telemetry;

  /// A screen came in front (`ScreenViews`).
  void screen(String name) =>
      unawaited(_guarded(() => _telemetry.logScreen(name)));

  // User properties; `account` is forge_analytics' AccountAnalytics'.

  Future<void> premium(PremiumTier tier) => _property('premium', tier.name);

  /// The paywall test's arm the user was shown.
  @override
  Future<void> paywallArm(PaywallVariant variant) =>
      _property('paywall_arm', variant.name);

  /// Whether the phone measures the nights (`GetMeasurement`).
  Future<void> phoneMeasure({required bool on}) =>
      _property('phone_measure', on ? 'on' : 'off');

  Future<void> reminder({required bool on}) =>
      _property('reminder', on ? 'on' : 'off');

  /// The code of the language the app shows (`AppLanguage.code`).
  Future<void> appLanguage(String code) => _property('app_language', code);

  // Onboarding.

  /// A step showed, as [loggedStep] records it, with its place in the
  /// whole flow, whichever steps are left out.
  Future<void> onboardingStep(OnboardingStep step) {
    final logged = loggedStep(step);
    return _log('onboarding_step', {
      'step': _snake(logged.name),
      'index': _loggedSteps.indexOf(logged),
    });
  }

  /// The step analytics records for [step]. Watch shows only when Health
  /// found no watch, so it counts as Your sleep so far, the step before
  /// it; the caller logs a move only when this changes, so a walk through
  /// Watch logs the same as one without it.
  static OnboardingStep loggedStep(OnboardingStep step) =>
      step == OnboardingStep.watch ? OnboardingStep.sleepSoFar : step;

  static final _loggedSteps = [
    for (final step in OnboardingStep.values)
      if (step != OnboardingStep.watch) step,
  ];

  @override
  Future<void> onboardingComplete() => _log('onboarding_complete');

  /// The trial step showed: after sign-in, before the paywall, so its
  /// place is past every step's.
  @override
  Future<void> onboardingTrialStep() =>
      _log('onboarding_step', {'step': 'trial', 'index': _loggedSteps.length});

  /// The system asked for [kind], or Not now was tapped.
  Future<void> permissionResult(
    PermissionKind kind,
    PermissionResult result,
    PermissionWhere where,
  ) => _log('permission_result', {
    'permission': kind.name,
    'result': result.code,
    'where': where.code,
  });

  // Account; `sign_up` and `login` are AccountAnalytics'.

  /// Before signing out, so it is still the user's.
  Future<void> signOut() => _log('sign_out');

  @override
  Future<void> accountDelete() => _log('account_delete');

  // Paywall. `paywall` and `plan` are the parameters
  // `dashboardConfig.paywallTest` reads.

  @override
  Future<void> paywallView({
    required PaywallContext context,
    required PaywallVariant variant,
    required PaywallOffer offer,
  }) => _log('paywall_view', {
    'context': context.name,
    paywallVariantKey: variant.name,
    'offer': offer.code,
  });

  @override
  Future<void> paywallLoadFail(PaywallContext context) =>
      _log('paywall_load_fail', {'context': context.name});

  @override
  Future<void> paywallPurchase({
    required PaywallContext context,
    required PaywallVariant variant,
    required PlanPeriod plan,
    required PaywallOffer offer,
  }) => _log('paywall_purchase', {
    paywallVariantKey: variant.name,
    'plan': plan.name,
    'context': context.name,
    'offer': offer.code,
  });

  @override
  Future<void> paywallPurchaseFail({
    required PurchaseMiss reason,
    required PaywallContext context,
    required PaywallVariant variant,
    required PlanPeriod plan,
    required PaywallOffer offer,
  }) => _log('paywall_purchase_fail', {
    'reason': reason.code,
    paywallVariantKey: variant.name,
    'plan': plan.name,
    'context': context.name,
    'offer': offer.code,
  });

  @override
  Future<void> paywallRestore(RestoreResult result, PaywallContext context) =>
      _log('paywall_restore', {'result': result.name, 'context': context.name});

  // The night.

  Future<void> nightStart({required bool alarm, required bool smartWake}) =>
      _log('night_start', {'alarm': '$alarm', 'smart_wake': '$smartWake'});

  Future<void> nightStartFail(Failure failure) =>
      _log('night_start_fail', {'reason': _failureCode(failure)});

  Future<void> nightEnd(
    NightEndHow how,
    NightEndResult result, {
    required int snoozes,
  }) => _log('night_end', {
    'how': how.code,
    'result': result.code,
    'snoozes': snoozes,
  });

  Future<void> nightRecovered(RecoveredKind kind) =>
      _log('night_recovered', {'kind': kind.name});

  /// With the [night]'s source; for a night the phone measured, also the
  /// figures its report shows, each left out when the night lacks it:
  /// the score, time asleep, time to fall asleep, the minutes awake, the
  /// deep share of its stages (as Insights counts it), and the [heard]
  /// sounds and snoring. Nothing of any other source's night: a health
  /// night's and a merged night's values come from the health store.
  @override
  Future<void> nightKept(Night night, {NightHeard? heard}) =>
      _log('night_kept', {
        'source': night.source.name,
        if (night.source == NightSource.phone) ..._phoneFigures(night, heard),
      });

  @override
  Future<void> firstNight() => _log('first_night');

  /// The figures of a phone [night]: its score when it shows one, its
  /// stage figures when it has stages (neither low signal nor short).
  static Map<String, Object> _phoneFigures(Night night, NightHeard? heard) {
    final staged = !night.lowSignal && !night.short;
    final (awake, light, deep, rem) = (
      night.awakeMinutes,
      night.lightMinutes,
      night.deepMinutes,
      night.remMinutes ?? 0,
    );
    final stages = awake != null && light != null && deep != null
        ? awake + light + deep + rem
        : 0;
    return {
      if (night.scored) 'score': night.score.total,
      if (staged) ...{
        'sleep_min': night.minutesAsleep,
        'onset_min': ?night.latencyMinutes,
        'awake_min': ?awake,
        if (stages > 0) 'deep_pct': (deep! * 100 / stages).round(),
      },
      if (heard != null) ...{'sounds': heard.sounds, 'snores': heard.snores},
    };
  }

  /// [source]: the night's; [first] the report's first open, which
  /// replays it.
  Future<void> reportOpen(NightSource source, {required bool first}) =>
      _log('report_open', {'source': source.name, 'first': '$first'});

  /// [answered]: the check-in was kept, not skipped.
  Future<void> checkIn({required bool answered}) =>
      _log('check_in', {'answered': '$answered'});

  Future<void> nightDelete(NightSource source, NightDeleteWhere where) =>
      _log('night_delete', {'source': source.name, 'where': where.name});

  // Sounds, Insights and Settings.

  /// Playback started; [theme] is the catalog theme's id the mix started
  /// from, [custom] that it holds another theme's layer, [timer] the sleep
  /// timer, null all night.
  Future<void> soundPlay({
    required String theme,
    required bool custom,
    required SoundPlace where,
    required Duration? timer,
  }) => _log('sound_play', {
    'theme': theme,
    'custom': '$custom',
    'where': where.code,
    'timer': timer == null ? 'all_night' : '${timer.inMinutes}',
  });

  /// Save mix kept a named mix; [theme] and [custom] as for [soundPlay].
  Future<void> mixSave({required String theme, required bool custom}) =>
      _log('mix_save', {'theme': theme, 'custom': '$custom'});

  Future<void> insightsSpan(InsightsSpan span) =>
      _log('insights_span', {'span': span.name});

  /// A sound's kind told in the report's questions.
  Future<void> soundLabel() => _log('sound_label');

  /// [option]: the code of the value chosen.
  Future<void> settingChange(SettingKind setting, String option) =>
      _log('setting_change', {'setting': setting.code, 'option': option});

  Future<void> dataExport() => _log('data_export');

  // Engagement.

  Future<void> notificationTap(NotificationKind kind) =>
      _log('notification_tap', {'kind': kind.name});

  /// The review prompt was shown.
  Future<void> reviewPrompt() => _log('review_prompt');

  Future<void> reviewAnswer(ReviewReply answer) =>
      _log('review_answer', {'answer': answer.code});

  /// [from]: the feedback form's source, `settings` or `rating`.
  Future<void> feedbackSend(String from) =>
      _log('feedback_send', {'from': from});

  static String _failureCode(Failure failure) => switch (failure) {
    CaptureFailure(:final reason) => _snake(reason.name),
    AlarmFailure(:final reason) => 'alarm_${_snake(reason.name)}',
    PermissionFailure() => 'permission',
    NetworkFailure() => 'network',
    _ => 'other',
  };

  /// `sleepSoFar` as `sleep_so_far`.
  static String _snake(String name) =>
      name.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');

  Future<void> _log(String name, [Map<String, Object> parameters = const {}]) =>
      _guarded(() => _telemetry.logEvent(name, parameters));

  Future<void> _property(String name, String? value) =>
      _guarded(() => _telemetry.setUserProperty(name, value));

  /// [Telemetry] never fails; this keeps a night's path safe even if it
  /// did.
  static Future<void> _guarded(Future<void> Function() call) async {
    try {
      await call();
    } on Object catch (error) {
      Log.d('analytics', 'not logged: $error');
    }
  }
}
