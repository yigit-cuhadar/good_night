import 'dart:async';

import 'package:forge_auth/forge_auth.dart';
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
import 'presentation/main_sounds_cubit.dart';
import 'presentation/onboarding_cubit.dart';
import 'presentation/onboarding_gate.dart';
import 'presentation/paywall_stage_cubit.dart';
import 'presentation/plan_lines_cubit.dart';
import 'presentation/profile_retry_trigger.dart';
import 'presentation/provider_sign_in_cubit.dart';
import 'presentation/sleep_plan_cubit.dart';
import 'presentation/smart_wake_cubit.dart';

/// Registers onboarding: its progress and answers in the database, the
/// router's gate and the flow's cubit. Needs `NightModule` (the database
/// and the targets), `AlarmModule` (the window), `ReminderModule`
/// (notification access), `AppSunModule` (location), `ProfileModule`
/// (consent and the profile), `HealthImportModule` (Health's step),
/// `AppHapticsModule` (the moments' haptics), forge_auth's `AuthModule`
/// and `AnalyticsModule` (its events).
/// A profile write still due is retried once someone is signed in and at
/// every return to the foreground ([ProfileRetryTrigger]).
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
      // The soundscape's use cases, registered by SoundscapeModule.
      ..registerFactory(() => MainSoundsCubit(sl(), sl()))
      ..registerFactory(() => GetOnboarding(sl()))
      ..registerFactory(() => WatchOnboarding(sl()))
      ..registerFactory(() => SaveOnboardingStep(sl()))
      ..registerFactory(() => KeepOnboarding(sl()))
      ..registerFactory(() => ReachOnboardingPaywall(sl()))
      ..registerFactory(() => CompleteOnboarding(sl(), sl()))
      ..registerFactory(() => MarkTrialStepSeen(sl()))
      ..registerFactory(() => RestoreOnboardingAnswers(sl()))
      ..registerFactory(() => RetryProfile(sl(), sl(), sl()))
      ..registerLazySingleton(
        () => ProfileRetryTrigger(sl(), sl()),
        dispose: (trigger) => trigger.dispose(),
      )
      ..registerFactory(() => GetSleepPlan(sl(), sl(), sl(), sl(), sl(), sl()))
      ..registerFactory(() => GetMeasurement(sl(), sl()))
      ..registerFactory(() => GetPlanLines(sl(), sl(), sl(), sl()))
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
          sl(),
          sl(),
          sl(),
          sl(),
          sl<OnboardingGate>().consentUnread,
        ),
      )
      ..registerFactory(() => ProviderSignInCubit(sl()))
      ..registerFactory(() => PaywallStageCubit(sl(), sl(), sl(), sl()))
      ..registerFactory(() => LocationStepCubit(sl(), sl(), sl(), sl()))
      ..registerFactory(
        () => SmartWakeCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()),
      )
      ..registerFactoryParam<ListeningStepCubit, MusicBedCubit?, void>(
        (bed, _) =>
            ListeningStepCubit(sl(), sl(), sl(), sl(), sl(), sl(), bed: bed),
      )
      ..registerFactory(
        () => BedtimeNudgeCubit(sl(), sl(), sl(), sl(), sl(), sl()),
      )
      ..registerFactory(() => SleepPlanCubit(sl()))
      ..registerFactory(() => PlanLinesCubit(sl()));
    unawaited(_start(sl));
  }

  static Future<void> _start(GetIt sl) async {
    await sl<WatchAuthUser>()().firstWhere((user) => user != null);
    sl<ProfileRetryTrigger>().start();
  }
}
