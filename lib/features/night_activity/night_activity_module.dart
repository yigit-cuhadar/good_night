import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/gn_time_format.dart';
import '../tracked_night/domain/tracked_night_usecases.dart';
import 'data/ios_night_lock_screen.dart';
import 'domain/night_activity_usecases.dart';
import 'domain/night_lock_screen.dart';

/// Registers the night's lock screen: iOS's Live Activity, nothing
/// elsewhere. Needs `TrackedNightModule`. Once at registration, removes
/// one left from a night that no longer runs (the app was ended in it):
/// recovery and check-in follow at launch.
class NightActivityModule implements FeatureModule {
  const NightActivityModule();

  /// As the phone writes times, in the app's language as it is shown.
  static String time(DateTime at) => gnFormatTime(
    TimeOfDay.fromDateTime(at),
    use24h: WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat,
  );

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<NightLockScreen>(
        () => defaultTargetPlatform == TargetPlatform.iOS
            ? const IosNightLockScreen(time: time, duration: gnFormatDuration)
            : const NoNightLockScreen(),
      )
      ..registerFactory(() => ShowNightOnLockScreen(sl()))
      ..registerFactory(() => ClearNightLockScreen(sl()))
      ..registerFactory(() => WatchNightLockScreenPresses(sl()));
    unawaited(_clearLeftover(sl(), sl()));
  }

  static Future<void> _clearLeftover(
    GetNightStart nightStart,
    ClearNightLockScreen clear,
  ) async {
    // Unknown: Sleep mode settles it if the night runs.
    if ((await nightStart()) case Ok(value: null)) {
      if ((await clear()).failureOrNull case final failure?) {
        Log.e('night activity', 'Leftover not removed: ${failure.message}');
      }
    }
  }
}
