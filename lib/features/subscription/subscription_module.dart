import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:get_it/get_it.dart';

import 'domain/subscription_usecases.dart';
import 'presentation/app_paywall_cubit.dart';
import 'presentation/entitlement_gate.dart';
import 'presentation/purchaser_session.dart';

/// The RevenueCat entitlement every GoodNight product is attached to.
const entitlementId = 'premium';

/// RevenueCat when this platform's public SDK key is passed with
/// `--dart-define=REVENUECAT_IOS_KEY=appl_…` / `REVENUECAT_ANDROID_KEY=goog_…`;
/// otherwise the fake in debug and profile builds, and no store in release
/// builds (nobody is entitled).
PurchasesBackend purchasesBackend({
  required TargetPlatform platform,
  required bool release,
  String iosKey = const String.fromEnvironment('REVENUECAT_IOS_KEY'),
  String androidKey = const String.fromEnvironment('REVENUECAT_ANDROID_KEY'),
}) {
  final key = platform == TargetPlatform.android ? androidKey : iosKey;
  if (key.isNotEmpty) {
    return RevenueCatBackend(appleApiKey: iosKey, googleApiKey: androidKey);
  }
  return release ? const UnavailableBackend() : const FakeBackend(fakePlans);
}

/// The fake store's plans until the store products exist: yearly with a
/// week's trial, as the studio draws it, and monthly without. Their prices
/// are examples (SPEC › Open).
const fakePlans = [
  Plan(
    id: 'goodnight_yearly',
    period: PlanPeriod.yearly,
    price: r'$49.99',
    priceAmount: 49.99,
    currencyCode: 'USD',
    trial: OfferPeriod(7, PeriodUnit.day),
  ),
  Plan(
    id: 'goodnight_monthly',
    period: PlanPeriod.monthly,
    price: r'$9.99',
    priceAmount: 9.99,
    currencyCode: 'USD',
  ),
];

/// Registers purchases on this build's [purchasesBackend], the session
/// keeping the store's user equal to the signed-in one, the router's
/// [EntitlementGate] and the paywall's cubit. Needs forge_auth's
/// `AuthModule`.
class SubscriptionModule implements FeatureModule {
  const SubscriptionModule();

  @override
  void register(GetIt sl) {
    PurchasesModule(
      entitlementId: entitlementId,
      backend: purchasesBackend(
        platform: defaultTargetPlatform,
        release: kReleaseMode,
      ),
    ).register(sl);
    sl
      ..registerLazySingleton(
        () => PurchaserSession(watchAuthUser: sl(), entitlement: sl()),
        dispose: (session) => session.cancel(),
      )
      ..registerLazySingleton(
        () => EntitlementGate(sl()),
        dispose: (gate) => gate.dispose(),
      )
      ..registerFactory(() => GetPaywallOffering(sl()))
      ..registerFactory(
        () => AppPaywallCubit(
          getOffering: sl<GetPaywallOffering>(),
          purchasePlan: sl(),
          restorePurchases: sl(),
          trackImpression: sl(),
        ),
      );
  }
}
