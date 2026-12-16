import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../domain/paywall_variant.dart';
import '../domain/subscription_events.dart';

/// The paywall's [TrackedPaywallCubit], logging each event with [_context]
/// and the variant its offering names (`spec/analytics.md`). Once the
/// plans show to a user not entitled it logs `paywall_view`, sets
/// `paywall_arm` and tells RevenueCat, so an Experiment counts the view of
/// its variant (`spec/paywall.md`); a first load that fails logs
/// `paywall_load_fail` instead, once. Purchases, misses and restores are
/// logged as they end.
class AppPaywallCubit extends TrackedPaywallCubit {
  AppPaywallCubit({
    required super.getOffering,
    required super.purchasePlan,
    required super.restorePurchases,
    required super.isEntitled,
    required this._trackImpression,
    required this._events,
    required this._context,
  }) : super(offeringDecides: false);

  final TrackPaywallImpression _trackImpression;
  final SubscriptionEvents _events;
  final PaywallContext _context;
  bool _loadFailed = false;

  PaywallVariant get _variant => paywallVariantOf(state.metadata);

  @override
  void viewed(String? offeringId) {
    final variant = _variant;
    unawaited(
      _events.paywallView(
        context: _context,
        variant: variant,
        offer: _offerOf(state.selected),
      ),
    );
    unawaited(_events.paywallArm(variant));
    unawaited(_impression());
  }

  Future<void> _impression() async {
    if (await _trackImpression() case Err(:final failure)) {
      Log.d('purchases', 'Paywall impression not recorded: $failure');
    }
  }

  @override
  void offeringFailed(Failure failure) {
    if (_loadFailed) return;
    _loadFailed = true;
    unawaited(_events.paywallLoadFail(_context));
  }

  @override
  void purchased(Plan plan) => unawaited(
    _events.paywallPurchase(
      context: _context,
      variant: _variant,
      plan: plan.period,
      offer: PaywallOffer.of(plan),
    ),
  );

  @override
  void purchaseMissed(Plan plan, PurchaseMiss reason) => unawaited(
    _events.paywallPurchaseFail(
      reason: reason,
      context: _context,
      variant: _variant,
      plan: plan.period,
      offer: PaywallOffer.of(plan),
    ),
  );

  @override
  void restored({required bool entitled}) => unawaited(
    _events.paywallRestore(
      entitled ? RestoreResult.restored : RestoreResult.nothing,
      _context,
    ),
  );

  @override
  void restoreFailed(Failure failure) =>
      unawaited(_events.paywallRestore(RestoreResult.failed, _context));

  static PaywallOffer _offerOf(Plan? plan) =>
      plan == null ? PaywallOffer.none : PaywallOffer.of(plan);
}
