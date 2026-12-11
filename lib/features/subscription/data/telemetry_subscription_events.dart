import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../domain/paywall_variant.dart';
import '../domain/subscription_events.dart';

/// The paywall's events, logged through [Telemetry]; the variant goes in
/// `paywall`, the parameter `dashboardConfig.paywallTest` reads.
class TelemetrySubscriptionEvents implements SubscriptionEvents {
  const TelemetrySubscriptionEvents(this._telemetry);

  final Telemetry _telemetry;

  @override
  Future<void> paywallView(PaywallContext context, PaywallVariant? variant) =>
      _telemetry.logEvent('paywall_view', {
        'context': context.name,
        paywallVariantKey: ?variant?.name,
      });

  @override
  Future<void> paywallPurchase(PaywallVariant variant, PlanPeriod plan) =>
      _telemetry.logEvent('paywall_purchase', {
        paywallVariantKey: variant.name,
        'plan': plan.name,
      });
}
