import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:get_it/get_it.dart';

import 'data/device_trial_reminder_repository.dart';
import 'data/store_subscription_management.dart';
import 'data/telemetry_subscription_events.dart';
import 'domain/subscription_events.dart';
import 'domain/subscription_repositories.dart';
import 'domain/subscription_usecases.dart';
import 'presentation/app_paywall_cubit.dart';
import 'presentation/entitlement_gate.dart';
import 'presentation/purchaser_session.dart';
import 'presentation/subscription_settings_cubit.dart';
import 'presentation/trial_reminder_follower.dart';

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
/// week's trial and, for a lapsed subscriber, a free month's win-back offer,
/// as the studio draws them, and monthly without. Their prices are examples
/// (SPEC › Open).
const fakePlans = [
  Plan(
    id: 'goodnight_yearly',
    period: PlanPeriod.yearly,
    price: r'$39.99',
    priceAmount: 39.99,
    currencyCode: 'USD',
    trial: OfferPeriod(7, PeriodUnit.day),
    winBack: WinBackOffer.free(
      'goodnight_yearly_winback',
      OfferPeriod(1, PeriodUnit.month),
    ),
  ),
  Plan(
    id: 'goodnight_monthly',
    period: PlanPeriod.monthly,
    price: r'$7.99',
    priceAmount: 7.99,
    currencyCode: 'USD',
  ),
];

/// Registers purchases on this build's [purchasesBackend], the session
/// keeping the store's user equal to the signed-in one, the router's
/// [EntitlementGate], the paywall's cubits, the trial reminder and
/// Settings' Subscription section. Needs forge_auth's `AuthModule`,
/// `ReminderModule` (the notifications) and the [Telemetry] `bootstrap`
/// registers (the paywall's event).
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
      ..registerLazySingleton<TrialReminderRepository>(
        () => DeviceTrialReminderRepository(sl.getAsync<Notifications>()),
      )
      ..registerLazySingleton<SubscriptionManagementRepository>(
        () => StoreSubscriptionManagement(sl()),
      )
      // One for the app, so its calls run one after another.
      ..registerLazySingleton(() => SyncTrialReminder(sl()))
      ..registerLazySingleton(
        () => TrialReminderFollower(sl(), sl()),
        dispose: (follower) => follower.stop(),
      )
      ..registerFactory(() => ManageSubscription(sl()))
      ..registerFactory(() => SubscriptionSettingsCubit(sl(), sl()))
      ..registerFactory(
        () => NotificationAccessCubit(
          getAccess: sl(),
          requestAccess: sl(),
          getAsked: sl(),
          openSettings: sl(),
        ),
      )
      ..registerFactory(() => GetPaywallOffering(sl()))
      ..registerLazySingleton<SubscriptionEvents>(
        () => TelemetrySubscriptionEvents(sl()),
      )
      ..registerFactoryParam<AppPaywallCubit, PaywallContext, void>(
        (context, _) => AppPaywallCubit(
          getOffering: sl<GetPaywallOffering>(),
          purchasePlan: sl(),
          restorePurchases: sl(),
          trackImpression: sl(),
          events: sl(),
          context: context,
        ),
      );
  }
}
