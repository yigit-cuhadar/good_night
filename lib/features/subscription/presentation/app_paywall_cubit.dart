import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../domain/subscription_events.dart';

/// The paywall's [PaywallCubit]: its first load logs `paywall_view` for
/// [_context], and the first time its plans show it tells RevenueCat, so
/// an Experiment counts the view of its variant (SPEC › Feature notes ›
/// Paywall).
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
  bool _tracked = false;

  @override
  Future<void> load() async {
    if (!_viewed) {
      _viewed = true;
      unawaited(_events.paywallView(_context));
    }
    await super.load();
    if (isClosed || _tracked || state.status != PaywallStatus.ready) return;
    _tracked = true;
    if (await _trackImpression() case Err(:final failure)) {
      Log.d('purchases', 'Paywall impression not recorded: $failure');
    }
  }
}
