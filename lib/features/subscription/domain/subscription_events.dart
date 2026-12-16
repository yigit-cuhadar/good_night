import 'package:forge_purchases/forge_purchases.dart';

import 'paywall_variant.dart';

/// Why the paywall shows: as onboarding's last stage, or because the
/// subscription ended.
enum PaywallContext { onboarding, ended }

/// The offer on a paywall plan: the trial the store gives this user, the
/// win-back for a lapsed subscriber, or none.
enum PaywallOffer {
  trial('trial'),
  winBack('win_back'),
  none('none');

  const PaywallOffer(this.code);
  final String code;

  static PaywallOffer of(Plan plan) => plan.winBack != null
      ? winBack
      : plan.trial != null
      ? trial
      : none;
}

/// A restore on the paywall: the entitlement found, none found, or failed.
enum RestoreResult { restored, nothing, failed }

/// The paywall's analytics events, which the admin panel's Dashboard counts
/// (`spec/analytics.md`): its funnel, and its paywall test by
/// [PaywallVariant]. Each names the [PaywallContext] it shows in.
abstract interface class SubscriptionEvents {
  /// `paywall_view`: the plans showed, in [variant], the picked plan with
  /// [offer].
  Future<void> paywallView({
    required PaywallContext context,
    required PaywallVariant variant,
    required PaywallOffer offer,
  });

  /// `paywall_load_fail`: the plans could not be loaded.
  Future<void> paywallLoadFail(PaywallContext context);

  /// `paywall_purchase`: [plan] was bought, or its trial started.
  Future<void> paywallPurchase({
    required PaywallContext context,
    required PaywallVariant variant,
    required PlanPeriod plan,
    required PaywallOffer offer,
  });

  /// `paywall_purchase_fail`: a purchase of [plan] ended without the
  /// entitlement, for [reason].
  Future<void> paywallPurchaseFail({
    required PurchaseMiss reason,
    required PaywallContext context,
    required PaywallVariant variant,
    required PlanPeriod plan,
    required PaywallOffer offer,
  });

  /// `paywall_restore`.
  Future<void> paywallRestore(RestoreResult result, PaywallContext context);

  /// The user property `paywall_arm`: the [variant] shown.
  Future<void> paywallArm(PaywallVariant variant);
}
