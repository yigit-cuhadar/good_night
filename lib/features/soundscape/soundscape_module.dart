import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';
import 'package:forge_remote_assets/forge_remote_assets.dart';
import 'package:forge_soundscape/forge_soundscape.dart';
import 'package:get_it/get_it.dart';

import '../analytics/domain/analytics.dart';
import 'data/catalog_sound_library.dart';
import 'data/drift_named_mix_repository.dart';
import 'data/drift_night_plays_repository.dart';
import 'data/drift_saved_sounds_repository.dart';
import 'data/drift_settled_catalog.dart';
import 'data/engine_soundscape_player.dart';
import 'data/soundscape_audio_session.dart';
import 'domain/soundscape_repositories.dart';
import 'domain/soundscape_usecases.dart';
import 'presentation/night_sounds_hold.dart';
import 'presentation/sound_library_follower.dart';
import 'presentation/sound_mix_cubit.dart';

/// Registers the soundscapes (after `CaptureModule`; the training module's
/// network is read lazily): one player for the Sounds tab, onboarding's
/// music bed and the night, the library downloaded from Cloud Storage's
/// `sounds/` into Application Support's `sounds/` (left out of backups:
/// iOS by the repository, Android by `data_extraction_rules.xml`), the
/// mix to open on in the `settings` table and the named mixes in theirs.
class SoundscapeModule implements FeatureModule {
  const SoundscapeModule();

  @override
  void register(GetIt sl) {
    sl
      // One for the folder: it shares downloads and catalog reads.
      ..registerLazySingleton(
        () => CatalogSoundLibrary(
          CachedRemoteAssetRepository(
            // Storage's own retry times stay: clip restore shares them.
            // The library bounds its waits instead (stall).
            StorageAssetFiles(FirebaseStorage.instance),
            const BackupExclusion(),
            folder: 'sounds',
          ),
          DriftSettledCatalog(sl()),
          sl(),
          sl(),
        ),
      )
      ..registerLazySingleton<SoundLibraryRepository>(
        sl.call<CatalogSoundLibrary>,
      )
      ..registerLazySingleton<SavedSoundsRepository>(
        () => DriftSavedSoundsRepository(sl()),
      )
      ..registerLazySingleton<NamedMixRepository>(
        () => DriftNamedMixRepository(sl()),
      )
      ..registerLazySingleton<SoundscapePlayer>(
        () => EngineSoundscapePlayer(
          SoundscapeEngine(
            session: SoundscapeAudioSession(platformPlaybackAudio(), sl()),
          ),
          sl(),
          nightLevel: Platform.isIOS ? iosNightLevel : 1,
        ),
      )
      ..registerFactory(() => GetSavedSounds(sl(), sl(), sl()))
      ..registerFactory(() => KeepMix(sl()))
      ..registerFactory(() => SaveNamedMix(sl()))
      ..registerFactory(() => KeepNamedMix(sl()))
      ..registerFactory(() => DeleteNamedMix(sl()))
      ..registerFactory(() => RestoreNamedMix(sl()))
      ..registerFactory(() => WatchNamedMixes(sl(), sl()))
      ..registerFactory(() => UpdateSoundLibrary(sl(), sl(), sl()))
      ..registerLazySingleton(() => SoundLibraryFollower(sl(), sl(), sl()))
      ..registerFactory(() => SetSoundTimer(sl(), sl()))
      ..registerFactory(() => PlaySounds(sl(), sl()))
      ..registerFactory(() => GetSoundsOnDevice(sl()))
      ..registerFactory(() => DownloadSounds(sl()))
      ..registerFactory(() => GetScenePicture(sl()))
      ..registerFactory(() => PrepareMainTheme(sl()))
      ..registerFactory(() => WatchConnectionBack(sl()))
      ..registerFactory(() => ChangeSounds(sl()))
      ..registerFactory(() => StopSounds(sl()))
      ..registerFactory(() => WatchSounds(sl()))
      ..registerLazySingleton<NightPlaysRepository>(
        () => DriftNightPlaysRepository(sl()),
      )
      ..registerFactory(() => HoldNightSoundsWhilePlaying(sl(), sl(), sl()))
      ..registerLazySingleton(() => NightSoundsHold(sl(), sl()))
      ..registerFactoryParam<SoundMixCubit, SoundPlace, void>(
        (place, _) => SoundMixCubit(
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          place: place,
        ),
      );
  }
}
