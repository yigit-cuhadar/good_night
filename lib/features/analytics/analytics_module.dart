import 'package:forge_account/forge_account.dart';
import 'package:forge_analytics/forge_analytics.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../night/domain/night_events.dart';
import '../onboarding/domain/onboarding_events.dart';
import '../onboarding/presentation/onboarding_gate.dart';
import '../subscription/domain/subscription_events.dart';
import 'domain/analytics.dart';
import 'presentation/analytics_session.dart';

/// Registers the app's analytics over the [Telemetry] `bootstrap`
/// registers, as each feature's events too, forge_analytics'
/// [AccountAnalytics] and the session that keeps the user properties
/// current. The session needs `SubscriptionModule` (forge_purchases'
/// entitlement), `OnboardingModule` and `ReminderModule`; the account's
/// analytics forge_auth's `AuthModule`.
class AnalyticsModule implements FeatureModule {
  const AnalyticsModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton(() => Analytics(sl()))
      ..registerLazySingleton<OnboardingEvents>(() => sl<Analytics>())
      ..registerLazySingleton<SubscriptionEvents>(() => sl<Analytics>())
      ..registerLazySingleton<NightEvents>(() => sl<Analytics>())
      ..registerLazySingleton<AccountEvents>(() => sl<Analytics>())
      ..registerLazySingleton(
        () => AccountAnalytics(watchAuthUser: sl(), telemetry: sl()),
        dispose: (analytics) => analytics.cancel(),
      )
      ..registerLazySingleton(
        () => AnalyticsSession(
          entitlement: sl(),
          onboarding: sl<OnboardingGate>(),
          measurement: sl(),
          watchReminder: sl(),
          notificationAccess: sl(),
          analytics: sl(),
        ),
        dispose: (session) => session.cancel(),
      );
  }
}
