import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../../../core/l10n/l10n.dart';
import '../../onboarding/domain/onboarding.dart';
import '../../onboarding/domain/onboarding_usecases.dart';
import '../../onboarding/domain/sleep_plan.dart';
import '../../reminder/domain/reminder_settings.dart';
import '../../reminder/domain/reminder_usecases.dart';
import '../domain/analytics.dart';

/// Keeps the user properties `premium`, `phone_measure`, `reminder` and
/// `app_language` in step with their sources, each set when it changes.
/// What measures is derived, never stored, so it is read again at start,
/// when onboarding's stage moves and at each [resume] (the microphone may
/// have been allowed or refused in the system's Settings); so are the
/// notifications the reminder needs and the phone's language, which the
/// app follows unless one is picked.
/// `account` is forge_analytics' `AccountAnalytics`, and `paywall_arm` the
/// paywall's, which loads the offering.
class AnalyticsSession {
  AnalyticsSession({
    required this._entitlement,
    required this._onboarding,
    required this._measurement,
    required WatchReminderSettings watchReminder,
    required this._notificationAccess,
    required this._analytics,
  }) {
    _subscriptions = [
      _entitlement.stream.listen((_) => _premiumChanged()),
      watchReminder().listen((settings) {
        _reminderSettings = settings;
        unawaited(_readReminder());
      }, onError: (Object _) {}),
    ];
    _onboarding.addListener(_stageChanged);
    pickedLanguage.addListener(_languageChanged);
    _premiumChanged();
    _languageChanged();
    unawaited(_readMeasurement());
  }

  final EntitlementCubit _entitlement;
  final ValueListenable<OnboardingStage?> _onboarding;
  final GetMeasurement _measurement;
  final GetNotificationAccess _notificationAccess;
  final Analytics _analytics;
  late final List<StreamSubscription<Object?>> _subscriptions;

  PremiumTier? _tier;
  bool? _phoneMeasures;
  ReminderSettings? _reminderSettings;
  bool? _reminder;
  String? _languageCode;

  /// Back in the foreground: what may have changed outside the app.
  void resume() {
    _languageChanged();
    unawaited(_readMeasurement());
    unawaited(_readReminder());
  }

  void _stageChanged() {
    _premiumChanged();
    unawaited(_readMeasurement());
  }

  /// Unknown while the store or onboarding's stage has not answered.
  void _premiumChanged() {
    final stage = _onboarding.value;
    final tier = switch (_entitlement.state) {
      EntitlementUnknown() => null,
      EntitlementActive(:final entitlement) =>
        entitlement.isInTrial ? PremiumTier.trial : PremiumTier.premium,
      EntitlementInactive() when stage == null => null,
      EntitlementInactive() =>
        stage == OnboardingStage.done ? PremiumTier.lapsed : PremiumTier.none,
    };
    if (tier == null) return;
    _set(_tier, tier, (tier) {
      _tier = tier;
      return _analytics.premium(tier);
    });
  }

  Future<void> _readMeasurement() async {
    final measured = (await _measurement()).valueOrNull?.measured;
    if (measured == null) return;
    _set(
      _phoneMeasures,
      measured == Measured.phone || measured == Measured.watchAndPhone,
      (on) {
        _phoneMeasures = on;
        return _analytics.phoneMeasure(on: on);
      },
    );
  }

  /// On as the reminder rings: switched on, or never switched, with
  /// notifications allowed.
  Future<void> _readReminder() async {
    final settings = _reminderSettings;
    if (settings == null) return;
    final allowed = (await _notificationAccess(const NoParams())).valueOrNull;
    if (allowed == null) return;
    _set(_reminder, allowed && settings.onWhen(allowed: allowed), (on) {
      _reminder = on;
      return _analytics.reminder(on: on);
    });
  }

  void _languageChanged() =>
      _set(_languageCode, languageCodeOf(currentLocale()), (code) {
        _languageCode = code;
        return _analytics.appLanguage(code);
      });

  static void _set<T>(T? before, T now, Future<void> Function(T) apply) {
    if (before != now) unawaited(apply(now));
  }

  Future<void> cancel() async {
    _onboarding.removeListener(_stageChanged);
    pickedLanguage.removeListener(_languageChanged);
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
  }
}
