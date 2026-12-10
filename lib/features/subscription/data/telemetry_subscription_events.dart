import 'package:forge_core/forge_core.dart';

import '../domain/subscription_events.dart';

/// The paywall's event, logged through [Telemetry].
class TelemetrySubscriptionEvents implements SubscriptionEvents {
  const TelemetrySubscriptionEvents(this._telemetry);

  final Telemetry _telemetry;

  @override
  Future<void> paywallView(PaywallContext context) =>
      _telemetry.logEvent('paywall_view', {'context': context.name});
}
