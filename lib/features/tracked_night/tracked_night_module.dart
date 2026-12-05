import 'dart:async';
import 'dart:io';

import 'package:battery_plus/battery_plus.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/battery_charging_repository.dart';
import 'domain/charging_repository.dart';
import 'domain/tracked_night_usecases.dart';

/// Registers the tracked night over capture, the night store and the
/// alarm, which register first. On iOS, once at registration, keeps the nights whose
/// logs have no stored night ([RecordRecoveredNights]; `bootstrap` has the
/// binding ready for path_provider).
class TrackedNightModule implements FeatureModule {
  const TrackedNightModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<ChargingRepository>(
        () => BatteryChargingRepository(Battery()),
      )
      ..registerFactory(() => StartNight(sl(), sl(), sl()))
      ..registerFactory(() => GetNightStart(sl()))
      ..registerFactory(() => EndNight(sl(), sl(), sl(), sl()))
      ..registerFactory(() => DiscardNight(sl(), sl()))
      ..registerFactory(() => SmartWake(sl(), sl()))
      ..registerFactory(() => RecordRecoveredNights(sl(), sl(), sl()))
      ..registerFactory(() => CheckInNight(sl()))
      ..registerFactory(() => MarkReportSeen(sl()))
      ..registerFactory(() => WatchNightsSince(sl()))
      ..registerFactory(() => WatchCharging(sl()));
    // Capture is iOS only until feature 18.
    if (Platform.isIOS) unawaited(_recover(sl()));
  }

  static Future<void> _recover(RecordRecoveredNights record) async {
    final result = await record();
    for (final ended in result.valueOrNull ?? const []) {
      Log.d('tracked night', 'Recovered the night of ${ended.night.day}');
    }
  }
}
