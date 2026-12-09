import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';
import 'package:forge_remote_assets/forge_remote_assets.dart';
import 'package:forge_soundscape/forge_soundscape.dart';
import 'package:get_it/get_it.dart';

import 'data/catalog_sound_library.dart';
import 'data/drift_night_plays_repository.dart';
import 'data/drift_saved_sounds_repository.dart';
import 'data/engine_soundscape_player.dart';
import 'data/soundscape_audio_session.dart';
import 'domain/soundscape_repositories.dart';
import 'domain/soundscape_usecases.dart';
import 'presentation/night_sounds_hold.dart';
import 'presentation/sound_mix_cubit.dart';

/// Registers the soundscapes (after `CaptureModule`; the training module's
/// network is read lazily): one player for the Sounds tab, onboarding's
/// music bed and the night, the library downloaded from Cloud Storage's
/// `sounds/` into Application Support's `sounds/` (left out of backups:
/// iOS by the repository, Android by `data_extraction_rules.xml`), and the
/// mix saved in the `settings` table.
class SoundscapeModule implements FeatureModule {
  const SoundscapeModule();

  /// How long Storage retries a failed download before giving up: the
  /// first launch's wait for the main theme answers offline within it
  /// (DL2 B). It is the default bucket's, so the sound model's and a
  /// restored clip's downloads give up as soon and are tried again at
  /// their next turn; uploads and the training bucket keep their own.
  static const downloadRetry = Duration(seconds: 15);

  @override
  void register(GetIt sl) {
    sl
      // One for the folder: it shares downloads and catalog reads.
      ..registerLazySingleton(
        () => CatalogSoundLibrary(
          CachedRemoteAssetRepository(
            StorageAssetFiles(
              FirebaseStorage.instance..setMaxDownloadRetryTime(downloadRetry),
            ),
            const BackupExclusion(),
            folder: 'sounds',
          ),
        ),
      )
      ..registerLazySingleton<SoundLibraryRepository>(
        sl.call<CatalogSoundLibrary>,
      )
      ..registerLazySingleton<SavedSoundsRepository>(
        () => DriftSavedSoundsRepository(sl()),
      )
      ..registerLazySingleton<SoundscapePlayer>(
        () => EngineSoundscapePlayer(
          SoundscapeEngine(
            session: SoundscapeAudioSession(platformPlaybackAudio(), sl()),
          ),
          sl(),
        ),
      )
      ..registerFactory(() => GetSavedSounds(sl(), sl()))
      ..registerFactory(() => SaveMix(sl(), sl()))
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
      ..registerFactoryParam<SoundMixCubit, bool, void>(
        (firstMix, _) => SoundMixCubit(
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
          firstMix: firstMix,
        ),
      );
  }
}
