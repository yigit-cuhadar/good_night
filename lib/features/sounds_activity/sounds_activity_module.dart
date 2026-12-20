import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/ios_sounds_lock_screen.dart';
import 'domain/sounds_activity_usecases.dart';
import 'domain/sounds_lock_screen.dart';
import 'presentation/sounds_lock_screen_cubit.dart';

/// Registers the sounds on the lock screen: iOS's Live Activity, nothing
/// elsewhere. Needs `SoundscapeModule` and `MusicBedModule`. On iOS only,
/// the [SoundsLockScreenCubit] lives for the app's run, created at launch
/// ([start]); elsewhere nothing follows the sounds.
class SoundsActivityModule implements FeatureModule {
  const SoundsActivityModule();

  static bool get _shows => defaultTargetPlatform == TargetPlatform.iOS;

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<SoundsLockScreen>(
        () => _shows ? const IosSoundsLockScreen() : const NoSoundsLockScreen(),
      )
      ..registerFactory(() => ShowSoundsOnLockScreen(sl()))
      ..registerFactory(() => ClearSoundsLockScreen(sl()))
      ..registerFactory(() => WatchSoundsLockScreenPresses(sl()))
      ..registerFactory(() => WatchSoundsLockScreenTaps(sl()));
    if (!_shows) return;
    sl.registerLazySingleton(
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

  /// Starts following the sounds where they show; a leftover goes.
  static void start(GetIt sl) {
    if (sl.isRegistered<SoundsLockScreenCubit>()) sl<SoundsLockScreenCubit>();
  }

  /// The app came to the front: the sounds shown again where they show.
  static void shown(GetIt sl) {
    if (sl.isRegistered<SoundsLockScreenCubit>()) {
      sl<SoundsLockScreenCubit>().shown();
    }
  }
}
