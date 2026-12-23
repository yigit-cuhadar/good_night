import 'dart:async';

import 'package:battery_plus/battery_plus.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/battery_charging_repository.dart';
import 'data/drift_tonight_tags_repository.dart';
import 'domain/charging_repository.dart';
import 'domain/replaced_night.dart';
import 'domain/tonight_tags_repository.dart';
import 'domain/tracked_night_usecases.dart';

/// Registers the tracked night over capture, the night store, the sun and
/// the alarm, which register first. Once at registration, finds the
/// night to check in on after an alarm stopped from its notification
/// ([CheckInAfterAlarm], which the router waits for through
/// [LaunchCheckIn]), and otherwise keeps the nights whose logs have no
/// stored night ([RecordRecoveredNights]). `bootstrap` has the binding
/// ready for path_provider.
class TrackedNightModule implements FeatureModule {
  const TrackedNightModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<ChargingRepository>(
        () => BatteryChargingRepository(Battery()),
      )
      ..registerLazySingleton<TonightTagsRepository>(
        () => DriftTonightTagsRepository(sl()),
      )
      ..registerFactory(() => StartNight(sl(), sl(), sl(), sl(), sl(), sl()))
      ..registerFactory(() => AlarmNotificationsRefused(sl()))
      ..registerFactory(() => AskAlarmNotifications(sl(), sl()))
      ..registerFactory(() => GetNightStart(sl()))
      ..registerFactory(() => MuteNightSounds(sl()))
      ..registerFactory(
        () => DropReplacedNight(sl(), sl(), sl(), sl(), sl(), sl()),
      )
      ..registerFactory(
        () => EndNight(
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
        ),
      )
      ..registerFactory(() => DiscardNight(sl(), sl(), sl()))
      ..registerFactory(() => SmartWake(sl(), sl()))
      ..registerFactory(
        () => RecordRecoveredNights(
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
        ),
      )
      ..registerFactory(
        () => CheckInAfterAlarm(sl(), sl(), sl(), sl(), sl(), sl()),
      )
      ..registerFactory(() => CheckInNight(sl()))
      ..registerFactory(() => MarkReportSeen(sl()))
      ..registerFactory(() => WatchNightsSince(sl()))
      ..registerFactory(() => WatchCharging(sl()));
    sl.registerSingleton(LaunchCheckIn(_launch(sl(), sl())));
  }

  static Future<DateTime?> _launch(
    CheckInAfterAlarm checkIn,
    RecordRecoveredNights record,
  ) async {
    final checked = await checkIn();
    if (checked.failureOrNull case final failure?) {
      // Such as a night capture still listening (alreadyRunning).
      Log.e('tracked night', 'launch check-in failed: ${failure.message}');
    }
    final day = checked.valueOrNull;
    // It recovered the nights itself when it found one.
    if (day == null) unawaited(_recover(record));
    return day;
  }

  static Future<void> _recover(RecordRecoveredNights record) async {
    final result = await record();
    if (result.failureOrNull case final failure?) {
      Log.e('tracked night', 'nights not recovered: ${failure.message}');
    }
    for (final ended in result.valueOrNull ?? const []) {
      Log.d('tracked night', 'Recovered the night of ${ended.night.day}');
    }
  }
}

/// The day of the night to check in on before anything else at launch;
/// null for none.
class LaunchCheckIn {
  const LaunchCheckIn(this.day);
  final Future<DateTime?> day;
}
