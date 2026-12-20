import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/ios_sounds_lock_screen.dart';
import 'domain/sounds_activity_usecases.dart';
import 'domain/sounds_lock_screen.dart';
import 'presentation/sounds_lock_screen_cubit.dart';

/// Registers the sounds on the lock screen: iOS's Live Activity, nothing
/// elsewhere. Needs `SoundscapeModule` and `MusicBedModule`. The
/// [SoundsLockScreenCubit] lives for the app's run, created at launch.
class SoundsActivityModule implements FeatureModule {
  const SoundsActivityModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<SoundsLockScreen>(
        () => defaultTargetPlatform == TargetPlatform.iOS
            ? const IosSoundsLockScreen()
            : const NoSoundsLockScreen(),
      )
      ..registerFactory(() => ShowSoundsOnLockScreen(sl()))
      ..registerFactory(() => ClearSoundsLockScreen(sl()))
      ..registerFactory(() => WatchSoundsLockScreenPresses(sl()))
      ..registerFactory(() => WatchSoundsLockScreenTaps(sl()))
      ..registerFactory(() => NameSoundMix(sl()))
      ..registerLazySingleton(
        () => SoundsLockScreenCubit(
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
      );
  }
}
