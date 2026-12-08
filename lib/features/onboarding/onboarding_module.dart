import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../music_bed/presentation/music_bed_cubit.dart';
import 'data/drift_onboarding_repository.dart';
import 'data/haptic_onboarding_moments.dart';
import 'domain/onboarding_moments.dart';
import 'domain/onboarding_repository.dart';
import 'domain/onboarding_usecases.dart';
import 'presentation/bedtime_nudge_cubit.dart';
import 'presentation/listening_step_cubit.dart';
import 'presentation/location_step_cubit.dart';
import 'presentation/onboarding_cubit.dart';
import 'presentation/onboarding_gate.dart';
import 'presentation/paywall_stage_cubit.dart';
import 'presentation/provider_sign_in_cubit.dart';
import 'presentation/sleep_plan_cubit.dart';
import 'presentation/smart_wake_cubit.dart';

/// Registers onboarding: its progress and answers in the database, the
/// router's gate and the flow's cubit. Needs `NightModule` (the database
/// and the targets), `AlarmModule` (the window), `ReminderModule`
/// (notification access), `AppSunModule` (location), `ProfileModule`
/// (consent and the profile), `HealthImportModule` (Health's step),
/// `AppHapticsModule` (the moments' haptics) and forge_auth's `AuthModule`.
class OnboardingModule implements FeatureModule {
  const OnboardingModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<OnboardingRepository>(
        () => DriftOnboardingRepository(sl()),
      )
      ..registerLazySingleton<OnboardingMoments>(
        () => HapticOnboardingMoments(sl()),
      )
      ..registerFactory(() => GetOnboarding(sl()))
      ..registerFactory(() => WatchOnboarding(sl()))
      ..registerFactory(() => SaveOnboardingStep(sl()))
      ..registerFactory(() => ReachOnboardingPaywall(sl()))
      ..registerFactory(() => CompleteOnboarding(sl()))
      ..registerFactory(() => RestoreOnboardingAnswers(sl()))
      ..registerFactory(() => GetSleepPlan(sl(), sl(), sl(), sl(), sl(), sl()))
      ..registerLazySingleton(
        () => OnboardingGate(sl()),
        dispose: (gate) => gate.dispose(),
      )
      ..registerFactory(
        () => OnboardingCubit(
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
        ),
      )
      ..registerFactory(() => ProviderSignInCubit(sl()))
      ..registerFactory(() => PaywallStageCubit(sl()))
      ..registerFactory(() => LocationStepCubit(sl(), sl(), sl()))
      ..registerFactory(
        () => SmartWakeCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl()),
      )
      ..registerFactoryParam<ListeningStepCubit, MusicBedCubit?, void>(
        (bed, _) =>
            ListeningStepCubit(sl(), sl(), sl(), sl(), sl(), sl(), bed: bed),
      )
      ..registerFactory(() => BedtimeNudgeCubit(sl(), sl(), sl(), sl(), sl()))
      ..registerFactory(() => SleepPlanCubit(sl()));
  }
}
