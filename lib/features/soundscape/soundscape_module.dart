import 'package:flutter/services.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_night_plays_repository.dart';
import 'data/drift_saved_sounds_repository.dart';
import 'data/engine_soundscape_player.dart';
import 'data/sound_manifest.dart';
import 'data/soundscape_audio_session.dart';
import 'domain/soundscape_repositories.dart';
import 'domain/soundscape_usecases.dart';
import 'presentation/night_sounds_hold.dart';
import 'presentation/sound_mix_cubit.dart';

/// Registers the soundscapes (after `CaptureModule`): one player for the
/// Sounds tab, onboarding's music bed and the night, the library from the
/// manifest and the mix saved in the `settings` table.
class SoundscapeModule implements FeatureModule {
  const SoundscapeModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton(() => SoundManifest(rootBundle.loadString))
      ..registerLazySingleton<SoundLibraryRepository>(sl.call<SoundManifest>)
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
      ..registerFactory(() => SaveMix(sl()))
      ..registerFactory(() => SetSoundTimer(sl(), sl()))
      ..registerFactory(() => PlaySounds(sl()))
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
          firstMix: firstMix,
        ),
      );
  }
}
