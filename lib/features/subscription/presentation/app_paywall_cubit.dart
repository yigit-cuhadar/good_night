import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

/// The paywall's [PaywallCubit] that tells RevenueCat the first time its
/// plans show, so an Experiment counts the view of its variant (SPEC ›
/// Feature notes › Paywall); no analytics are involved.
class AppPaywallCubit extends PaywallCubit {
  AppPaywallCubit({
    required super.getOffering,
    required super.purchasePlan,
    required super.restorePurchases,
    required this._trackImpression,
  });

  final TrackPaywallImpression _trackImpression;
  bool _tracked = false;

  @override
  Future<void> load() async {
    await super.load();
    if (isClosed || _tracked || state.status != PaywallStatus.ready) return;
    _tracked = true;
    if (await _trackImpression() case Err(:final failure)) {
      Log.d('purchases', 'Paywall impression not recorded: $failure');
    }
  }
}
