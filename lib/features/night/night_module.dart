import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../../core/database/app_database.dart';
import 'data/default_sleep_targets_repository.dart';
import 'data/drift_night_repository.dart';
import 'domain/night_repository.dart';
import 'domain/night_usecases.dart';
import 'domain/sleep_targets_repository.dart';

/// Registers the device's database, the night store and its use cases;
/// the manual nights' use cases also need the sun's `SunOfDay`.
class NightModule implements FeatureModule {
  const NightModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<AppDatabase>(
        AppDatabase.open,
        dispose: (db) => db.close(),
      )
      ..registerLazySingleton<NightRepository>(() => DriftNightRepository(sl()))
      ..registerLazySingleton<SleepTargetsRepository>(
        () => const DefaultSleepTargetsRepository(),
      )
      ..registerFactory(() => AddManualNight(sl(), sl(), sl()))
      ..registerFactory(() => EditManualNight(sl(), sl(), sl()))
      ..registerFactory(() => DeleteNight(sl()))
      ..registerFactory(() => GetNight(sl()))
      ..registerFactory(() => GetSleepTargets(sl()))
      ..registerFactory(() => WatchMonth(sl()))
      ..registerFactory(() => WatchMonths(sl()));
  }
}
