import 'dart:io';

import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_health_import_state_repository.dart';
import 'data/platform_health_app_repository.dart';
import 'domain/health_import_state.dart';
import 'domain/health_usecases.dart';
import 'presentation/health_import_trigger.dart';
import 'presentation/health_settings_cubit.dart';

/// Registers the health import over forge_health's `HealthModule(readsSleep:
/// true)` and the night store, which register first, and starts it: once
/// now and at every return to the foreground ([HealthImportTrigger]).
class HealthImportModule implements FeatureModule {
  const HealthImportModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<HealthImportStateRepository>(
        () => DriftHealthImportStateRepository(sl()),
      )
      ..registerLazySingleton<HealthAppRepository>(
        () => PlatformHealthAppRepository(sl(), ios: Platform.isIOS),
      )
      // One, so its runs never overlap.
      ..registerLazySingleton(
        () => ImportHealthNights(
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
      ..registerFactory(() => WatchHealthImports(sl()))
      ..registerFactory(() => GetHealthStatus(sl(), sl(), sl()))
      ..registerFactory(() => ConnectHealth(sl(), sl(), sl(), sl(), sl()))
      ..registerFactory(() => GetHealthAverages(sl()))
      ..registerFactory(() => OpenHealthApp(sl()))
      ..registerFactory(() => GetNightVitals(sl()))
      ..registerFactory(() => ReadDayActivity(sl(), sl(), sl(), sl()))
      ..registerFactory(() => HealthSettingsCubit(sl(), sl(), sl(), sl()))
      ..registerSingleton(
        HealthImportTrigger(sl())..start(),
        dispose: (trigger) => trigger.dispose(),
      );
  }
}
