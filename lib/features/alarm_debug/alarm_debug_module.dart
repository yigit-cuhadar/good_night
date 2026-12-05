import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../../core/design/design.dart';
import 'data/system_alarm_repository.dart';
import 'domain/alarm_debug_usecases.dart';
import 'domain/alarm_repository.dart';
import 'presentation/alarm_debug_cubit.dart';

/// Registers the system alarm over `forge_alarm` and its debug page.
class AlarmDebugModule implements FeatureModule {
  const AlarmDebugModule();

  /// The system alert's texts. "Snoozed" is a stand-in until the alarm
  /// feature words it.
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
      ..registerFactory(() => GetAlarmAccess(sl()))
      ..registerFactory(() => RequestAlarmAccess(sl()))
      ..registerFactory(() => ScheduleAlarm(sl()))
      ..registerFactory(() => RingAlarmNow(sl()))
      ..registerFactory(() => CancelAlarm(sl()))
      ..registerFactory(() => WatchAlarm(sl()))
      ..registerFactory(
        () => AlarmDebugCubit(
          getAlarmAccess: sl(),
          requestAlarmAccess: sl(),
          scheduleAlarm: sl(),
          ringAlarmNow: sl(),
          cancelAlarm: sl(),
          watchAlarm: sl(),
        ),
      );
  }
}
