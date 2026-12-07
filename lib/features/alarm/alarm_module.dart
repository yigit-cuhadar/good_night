import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_alarm_settings_repository.dart';
import 'data/in_app_alarm_repository.dart';
import 'domain/alarm_repository.dart';
import 'domain/alarm_settings_repository.dart';
import 'domain/alarm_usecases.dart';
import 'presentation/alarm_settings_cubit.dart';

/// Registers the alarm over `forge_alarm`, the alarm's settings in the
/// database (after `NightModule`) and their use cases.
class AlarmModule implements FeatureModule {
  const AlarmModule();

  /// The ringing notification's title and actions.
  static const look = AlarmLook(
    title: 'Good morning',
    snooze: 'Snooze',
    stop: 'Stop',
  );

  /// Rising over a minute, a dawn rather than a bell.
  static const tone = AlarmTone(asset: 'assets/alarm/drafts/1_dawn_chimes.wav');

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<AlarmRepository>(
        () => const InAppAlarmRepository(InAppAlarm(), look, tone),
      )
      ..registerLazySingleton<AlarmSettingsRepository>(
        () => DriftAlarmSettingsRepository(sl()),
      )
      ..registerFactory(() => GetAlarmAccess(sl()))
      ..registerFactory(() => RequestAlarmAccess(sl()))
      ..registerFactory(() => OpenAlarmSettings(sl()))
      ..registerFactory(() => AllowAlarms(sl()))
      ..registerFactory(() => ScheduleAlarm(sl()))
      ..registerFactory(() => RingAlarmNow(sl()))
      ..registerFactory(() => SnoozeAlarm(sl()))
      ..registerFactory(() => CancelAlarm(sl()))
      ..registerFactory(() => WatchAlarm(sl()))
      ..registerFactory(() => GetAlarmSettings(sl()))
      ..registerFactory(() => SaveAlarmSettings(sl()))
      ..registerFactory(() => SetNightAlarm(sl(), sl()))
      ..registerFactory(() => AlarmSettingsCubit(sl(), sl(), sl(), sl()));
  }
}
