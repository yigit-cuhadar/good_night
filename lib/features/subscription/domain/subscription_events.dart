import 'package:forge_purchases/forge_purchases.dart';

import 'paywall_variant.dart';

/// Why the paywall shows: as onboarding's last stage, or because the
/// subscription ended.
enum PaywallContext { onboarding, ended }

/// The paywall's analytics events, which the admin panel's Dashboard counts
/// (SPEC › Feature notes › Admin panel): its funnel, and its paywall test
/// by [PaywallVariant].
abstract interface class SubscriptionEvents {
  /// `paywall_view`, with its [context] and, once the plans showed, the
  /// [variant] they showed in.
  Future<void> paywallView(PaywallContext context, PaywallVariant? variant);

  /// `paywall_purchase`: [plan] was bought on the [variant] paywall.
  Future<void> paywallPurchase(PaywallVariant variant, PlanPeriod plan);
}
