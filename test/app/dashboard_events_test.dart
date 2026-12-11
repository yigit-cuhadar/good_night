import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/night/data/telemetry_night_events.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/onboarding/data/telemetry_onboarding_events.dart';
import 'package:good_night/features/subscription/data/telemetry_subscription_events.dart';
import 'package:good_night/features/subscription/domain/paywall_variant.dart';
import 'package:good_night/features/subscription/domain/subscription_events.dart';
import 'package:mocktail/mocktail.dart';

class _MockTelemetry extends Mock implements Telemetry {}

/// The names the admin panel's Dashboard counts (SPEC › Feature notes ›
/// Admin panel).
void main() {
  late _MockTelemetry telemetry;

  setUp(() {
    telemetry = _MockTelemetry();
    when(() => telemetry.logEvent(any())).thenAnswer((_) async {});
    when(() => telemetry.logEvent(any(), any())).thenAnswer((_) async {});
  });

  test('onboarding_complete', () async {
    await TelemetryOnboardingEvents(telemetry).onboardingComplete();
    verify(() => telemetry.logEvent('onboarding_complete')).called(1);
  });

  test('paywall_view with its context and the variant shown, as '
      'paywallTest reads it', () async {
    final events = TelemetrySubscriptionEvents(telemetry);
    await events.paywallView(PaywallContext.onboarding, PaywallVariant.shield);
    await events.paywallView(PaywallContext.ended, null);
    verify(
      () => telemetry.logEvent('paywall_view', {
        'context': 'onboarding',
        'paywall': 'shield',
      }),
    ).called(1);
    verify(() => telemetry.logEvent('paywall_view', {'context': 'ended'}))
        .called(1);
  });

  test('paywall_purchase with the variant and the plan', () async {
    await TelemetrySubscriptionEvents(telemetry)
        .paywallPurchase(PaywallVariant.timeline, PlanPeriod.monthly);
    verify(
      () => telemetry.logEvent('paywall_purchase', {
        'paywall': 'timeline',
        'plan': 'monthly',
      }),
    ).called(1);
  });

  test('night_kept with its source, and first_night', () async {
    final events = TelemetryNightEvents(telemetry);
    for (final source in NightSource.values) {
      await events.nightKept(source);
      verify(() => telemetry.logEvent('night_kept', {'source': source.name}))
          .called(1);
    }
    await events.firstNight();
    verify(() => telemetry.logEvent('first_night')).called(1);
  });
}
