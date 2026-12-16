import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/analytics/presentation/analytics_session.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/domain/sleep_plan.dart';
import 'package:good_night/features/reminder/domain/reminder_settings.dart';
import 'package:good_night/features/reminder/domain/reminder_usecases.dart';
import 'package:mocktail/mocktail.dart';

import 'recording_telemetry.dart';

class _MockEntitlement extends MockCubit<EntitlementState>
    implements EntitlementCubit {}

class _MockMeasurement extends Mock implements GetMeasurement {}

class _MockWatchReminder extends Mock implements WatchReminderSettings {}

class _MockAccess extends Mock implements GetNotificationAccess {}

void main() {
  late RecordingTelemetry telemetry;
  late _MockEntitlement entitlement;
  late StreamController<EntitlementState> entitlements;
  late ValueNotifier<OnboardingStage?> stage;
  late _MockMeasurement measurement;
  late StreamController<ReminderSettings> reminders;
  late _MockWatchReminder watchReminder;
  late _MockAccess access;

  setUpAll(() => registerFallbackValue(const NoParams()));

  void measured(Measured by) =>
      when(() => measurement())
          .thenAnswer((_) async => Ok((watch: PlanWatch.none, measured: by)));

  setUp(() {
    telemetry = RecordingTelemetry();
    entitlement = _MockEntitlement();
    entitlements = StreamController.broadcast();
    whenListen(
      entitlement,
      entitlements.stream,
      initialState: const EntitlementUnknown(),
    );
    stage = ValueNotifier(OnboardingStage.steps);
    measurement = _MockMeasurement();
    measured(Measured.phone);
    reminders = StreamController.broadcast();
    watchReminder = _MockWatchReminder();
    when(() => watchReminder()).thenAnswer((_) => reminders.stream);
    access = _MockAccess();
    when(() => access(any())).thenAnswer((_) async => const Ok(true));
    pickedLanguage.value = null;
  });

  AnalyticsSession start() {
    final session = AnalyticsSession(
      entitlement: entitlement,
      onboarding: stage,
      measurement: measurement,
      watchReminder: watchReminder,
      notificationAccess: access,
      analytics: Analytics(telemetry),
    );
    addTearDown(session.cancel);
    return session;
  }

  test('premium follows the entitlement and onboarding: trial, premium, '
      'lapsed once onboarding was done, none before', () async {
    start();
    await pumpEventQueue();
    expect(telemetry.properties.containsKey('premium'), isFalse);
    entitlements.add(const EntitlementInactive());
    when(() => entitlement.state).thenReturn(const EntitlementInactive());
    await pumpEventQueue();
    expect(telemetry.properties['premium'], 'none');
    stage.value = OnboardingStage.done;
    await pumpEventQueue();
    expect(telemetry.properties['premium'], 'lapsed');
    for (final (trial, tier) in [(true, 'trial'), (false, 'premium')]) {
      final active = EntitlementActive(
        Entitlement(isActive: true, isInTrial: trial),
      );
      when(() => entitlement.state).thenReturn(active);
      entitlements.add(active);
      await pumpEventQueue();
      expect(telemetry.properties['premium'], tier);
    }
  });

  test('phone_measure is read at start and again on resume', () async {
    final session = start();
    await pumpEventQueue();
    expect(telemetry.properties['phone_measure'], 'on');
    measured(Measured.watch);
    session.resume();
    await pumpEventQueue();
    expect(telemetry.properties['phone_measure'], 'off');
  });

  test('reminder is on as it rings: switched on, or never switched with '
      'notifications allowed', () async {
    final session = start();
    reminders.add(const ReminderSettings());
    await pumpEventQueue();
    expect(telemetry.properties['reminder'], 'on');
    when(() => access(any())).thenAnswer((_) async => const Ok(false));
    session.resume();
    await pumpEventQueue();
    expect(telemetry.properties['reminder'], 'off');
  });

  test('app_language is the language shown, set again when picked', () async {
    start();
    expect(telemetry.properties['app_language'], 'en');
    pickedLanguage.value = 'zh-Hant';
    await pumpEventQueue();
    expect(telemetry.properties['app_language'], 'zh-Hant');
    pickedLanguage.value = null;
  });

  test('a property is set only when it changes', () async {
    final session = start();
    await pumpEventQueue();
    session.resume();
    await pumpEventQueue();
    reminders.add(const ReminderSettings(on: true));
    await pumpEventQueue();
    reminders.add(const ReminderSettings(on: true));
    session.resume();
    await pumpEventQueue();
    expect(telemetry.propertiesSet..sort(), [
      'app_language',
      'phone_measure',
      'reminder',
    ]);
  });
}
