import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../../core/database/app_database.dart';
import 'data/drift_first_night_repository.dart';
import 'data/drift_night_repository.dart';
import 'data/drift_sleep_targets_repository.dart';
import 'data/telemetry_night_events.dart';
import 'domain/night_events.dart';
import 'domain/night_repository.dart';
import 'domain/night_usecases.dart';
import 'domain/sleep_targets_repository.dart';
import 'presentation/sleep_settings_cubit.dart';

/// Registers the device's database, the night store and its analytics
/// events (over the [Telemetry] `bootstrap` registers), the sleep targets,
/// their use cases and Settings' Sleep section, which needs `AlarmModule`
/// for the target bed time and `DeviceModule` for the database's backup
/// exclusion; the manual nights' use cases also need the sun's `SunOfDay`,
/// and the picked tags the onboarding's answers.
class NightModule implements FeatureModule {
  const NightModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<AppDatabase>(
        () => AppDatabase.open(sl()),
        dispose: (db) => db.close(),
      )
      ..registerLazySingleton<NightRepository>(() => DriftNightRepository(sl()))
      ..registerLazySingleton<SleepTargetsRepository>(
        () => DriftSleepTargetsRepository(sl()),
      )
      ..registerLazySingleton<NightEvents>(() => TelemetryNightEvents(sl()))
      ..registerLazySingleton<FirstNightRepository>(
        () => DriftFirstNightRepository(sl()),
      )
      ..registerLazySingleton(() => RecordNightKept(sl(), sl()))
      ..registerFactory(() => AddManualNight(sl(), sl(), sl(), sl()))
      ..registerFactory(() => EditManualNight(sl(), sl(), sl()))
      ..registerFactory(() => DeleteNight(sl()))
      ..registerFactory(() => GetNight(sl()))
      ..registerFactory(() => SetNightTags(sl()))
      ..registerFactory(() => GetPickedTags(sl()))
      ..registerFactory(() => GetSleepTargets(sl()))
      ..registerFactory(() => WatchSleepTargets(sl()))
      ..registerFactory(() => SaveSleepTargets(sl()))
      ..registerFactory(() => WatchMonth(sl()))
      ..registerFactory(() => WatchMonths(sl()))
      ..registerFactory(() => SleepSettingsCubit(sl(), sl(), sl()));
  }
}
