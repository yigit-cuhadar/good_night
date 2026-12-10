import 'package:cloud_functions/cloud_functions.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../../app/functions_region.dart';
import '../admin_functions.dart';
import 'data/callable_sounds_repository.dart';
import 'domain/sounds_repository.dart';
import 'domain/sounds_usecases.dart';
import 'presentation/sounds_cubit.dart';

/// Registers the panel's Sounds and model page.
class SoundsModule implements FeatureModule {
  const SoundsModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<SoundsRepository>(
        () => CallableSoundsRepository(
          FirebaseFunctions.instanceFor(region: functionsRegion),
          overviewFunction: AdminFunctions.soundsOverview,
          resetFunction: AdminFunctions.soundModelReset,
        ),
      )
      ..registerFactory(() => LoadSoundsOverview(sl()))
      ..registerFactory(() => ResetSoundModel(sl()))
      ..registerFactory(
        () => SoundsCubit(loadSoundsOverview: sl(), resetSoundModel: sl()),
      );
  }
}
