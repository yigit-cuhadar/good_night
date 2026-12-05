import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../../core/design/design.dart';
import 'data/drift_alarm_settings_repository.dart';
import 'data/system_alarm_repository.dart';
import 'domain/alarm_repository.dart';
import 'domain/alarm_settings_repository.dart';
import 'domain/alarm_usecases.dart';
import 'presentation/alarm_settings_cubit.dart';

/// Registers the system alarm over `forge_alarm`, the alarm's settings in
/// the database (after `NightModule`) and their use cases.
class AlarmModule implements FeatureModule {
  const AlarmModule();

  /// The system alert's texts: the lock screen's title, its Snooze, and
  /// the Live Activity's title while snoozed.
  static final look = AlarmLook(
    title: 'Good morning',
    stop: 'Stop',
    snooze: 'Snooze',
    snoozed: 'Snoozed',
    tint: GnColors.night.accent,
  );

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<AlarmRepository>(
        () => SystemAlarmRepository(const SystemAlarm(), look),
      )
      ..registerLazySingleton<AlarmSettingsRepository>(
        () => DriftAlarmSettingsRepository(sl()),
      )
      ..registerFactory(() => GetAlarmAccess(sl()))
      ..registerFactory(() => RequestAlarmAccess(sl()))
      ..registerFactory(() => ScheduleAlarm(sl()))
      ..registerFactory(() => RingAlarmNow(sl()))
      ..registerFactory(() => SnoozeAlarm(sl()))
      ..registerFactory(() => CancelAlarm(sl()))
      ..registerFactory(() => WatchAlarm(sl()))
      ..registerFactory(() => GetAlarmSettings(sl()))
      ..registerFactory(() => SaveAlarmSettings(sl()))
      ..registerFactory(() => SetNightAlarm(sl(), sl()))
      ..registerFactory(() => AlarmSettingsCubit(sl(), sl()));
  }
}
