import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';
import 'package:get_it/get_it.dart';

import 'data/soundscape_music_bed.dart';
import 'domain/music_bed_repository.dart';
import 'domain/music_bed_usecases.dart';
import 'presentation/music_bed_cubit.dart';

/// Registers onboarding's music bed over `forge_soundscape` (after
/// `CaptureModule`). The onboarding flow creates one [MusicBedCubit] for
/// all its steps; its paywall creates another, which keeps the mute.
class MusicBedModule implements FeatureModule {
  const MusicBedModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<MusicBedRepository>(
        () => SoundscapeMusicBed(
          SoundscapeEngine(session: MusicBedSession(const IosBedAudio(), sl())),
        ),
      )
      ..registerFactory(() => PlayMusicBed(sl(), sl()))
      ..registerFactory(() => StopMusicBed(sl()))
      ..registerLazySingleton(MusicBedMute.new)
      ..registerFactory(() => MusicBedCubit(sl(), sl(), sl()));
  }
}
