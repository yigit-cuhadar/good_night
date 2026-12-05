import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'presentation/alarm_debug_cubit.dart';

/// Registers the alarm debug page's cubit over `AlarmModule`'s use cases.
class AlarmDebugModule implements FeatureModule {
  const AlarmDebugModule();

  @override
  void register(GetIt sl) {
    sl.registerFactory(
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
