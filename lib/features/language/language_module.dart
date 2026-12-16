import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_language_settings_repository.dart';
import 'domain/language_settings_repository.dart';
import 'domain/language_usecases.dart';
import 'presentation/language_follower.dart';
import 'presentation/language_settings_cubit.dart';

/// Settings › Language, and the app following the language picked.
class LanguageModule implements FeatureModule {
  const LanguageModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<LanguageSettingsRepository>(
        () => DriftLanguageSettingsRepository(sl()),
      )
      ..registerFactory(() => WatchLanguage(sl()))
      ..registerFactory(() => SaveLanguage(sl()))
      ..registerLazySingleton(
        () => LanguageFollower(sl()),
        dispose: (follower) => follower.stop(),
      )
      ..registerFactory(() => LanguageSettingsCubit(sl(), sl(), sl()));
  }
}
