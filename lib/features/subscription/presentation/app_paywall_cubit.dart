import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../domain/paywall_variant.dart';
import '../domain/subscription_events.dart';

/// The paywall's [PaywallCubit]. The first time its plans show it logs
/// `paywall_view` for [_context] with their variant and tells RevenueCat,
/// so an Experiment counts the view of its variant (SPEC › Feature notes ›
/// Paywall); a first load that fails logs the view without one. A purchase
/// logs `paywall_purchase` with the variant and the plan.
class AppPaywallCubit extends PaywallCubit {
  AppPaywallCubit({
    required super.getOffering,
    required super.purchasePlan,
    required super.restorePurchases,
    required this._trackImpression,
    required this._events,
    required this._context,
  });

  final TrackPaywallImpression _trackImpression;
  final SubscriptionEvents _events;
  final PaywallContext _context;
  bool _viewed = false;
  bool _shown = false;

  PaywallVariant get _variant => paywallVariantOf(state.metadata);

  @override
  Future<void> load() async {
    await super.load();
    if (isClosed) return;
    if (state.status != PaywallStatus.ready) {
      if (!_viewed) unawaited(_events.paywallView(_context, null));
      _viewed = true;
      return;
    }
    if (_shown) return;
    _viewed = _shown = true;
    unawaited(_events.paywallView(_context, _variant));
    if (await _trackImpression() case Err(:final failure)) {
      Log.d('purchases', 'Paywall impression not recorded: $failure');
    }
  }

  @override
  Future<void> purchase() async {
    final plan = state.selected;
    await super.purchase();
    if (plan != null && state.outcome == PaywallOutcome.purchased) {
      unawaited(_events.paywallPurchase(_variant, plan.period));
    }
  }
}
