import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/device_sun_repository.dart';
import 'domain/sun_repository.dart';
import 'domain/sun_usecases.dart';
import 'presentation/sun_cubit.dart';

/// Registers the sun over forge_sun's `Locator` (forge's `SunModule`,
/// registered first).
class AppSunModule implements FeatureModule {
  const AppSunModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<SunRepository>(() => DeviceSunRepository(sl()))
      ..registerFactory(() => LocateSky(sl()))
      ..registerLazySingleton(() => SunCubit(sl()));
  }
}
