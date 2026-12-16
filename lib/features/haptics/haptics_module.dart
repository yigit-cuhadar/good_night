import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_haptics_settings_repository.dart';
import 'domain/haptics_settings_repository.dart';
import 'domain/haptics_usecases.dart';
import 'presentation/haptics.dart';
import 'presentation/haptics_settings_cubit.dart';
import 'presentation/haptics_switch_follower.dart';

/// Registers the app's haptic moments over forge_haptics' `HapticPlayer`
/// (forge's `HapticsModule`, registered first) and Settings' Haptics switch.
class AppHapticsModule implements FeatureModule {
  const AppHapticsModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<HapticsSettingsRepository>(
        () => DriftHapticsSettingsRepository(sl()),
      )
      ..registerFactory(() => WatchHapticsOn(sl()))
      ..registerFactory(() => SaveHapticsOn(sl()))
      ..registerLazySingleton(() => Haptics(sl()))
      ..registerLazySingleton(
        () => HapticsSwitchFollower(sl(), sl()),
        dispose: (follower) => follower.stop(),
      )
      ..registerFactory(() => HapticsSettingsCubit(sl(), sl(), sl()));
  }
}
