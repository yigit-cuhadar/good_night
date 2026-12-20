import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'domain/music_bed_usecases.dart';
import 'presentation/music_bed_cubit.dart';

/// Registers onboarding's music bed, played by the soundscape's player
/// (after `SoundscapeModule`). The onboarding flow creates one
/// [MusicBedCubit] for all its steps; its paywall creates another, which
/// keeps the mute.
class MusicBedModule implements FeatureModule {
  const MusicBedModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton(MusicBedPlaying.new)
      ..registerFactory(() => IsMusicBedPlaying(sl()))
      ..registerFactory(() => PlayMusicBed(sl(), sl(), sl(), sl()))
      ..registerFactory(() => StopMusicBed(sl(), sl()))
      ..registerLazySingleton(MusicBedMute.new)
      ..registerFactory(() => MusicBedCubit(sl(), sl(), sl()));
  }
}
