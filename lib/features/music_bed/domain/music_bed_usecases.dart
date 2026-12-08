import 'package:forge_core/forge_core.dart';

import '../../capture/domain/night_capture_repository.dart';
import '../../soundscape/domain/soundscape_repositories.dart';
import '../../soundscape/domain/soundscape_usecases.dart';

/// Fades the bed in: the saved mix, onboarding's first mix, or Night
/// garden before one is saved (D7 C), with no timer. Not while a night
/// records (or its session cannot be read): the bed would be heard in the
/// night and its session would end the recording's.
class PlayMusicBed implements UseCase<void, NoParams> {
  const PlayMusicBed(this._sounds, this._player, this._capture);
  final GetSavedSounds _sounds;
  final SoundscapePlayer _player;
  final NightCaptureRepository _capture;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final night = (await _capture.session()).valueOrNull?.running ?? true;
    if (night) return const Ok(null);
    final sounds = await _sounds();
    if (sounds case Err(:final failure)) return Err(failure);
    return _player.play(sounds.valueOrNull!.mix, null);
  }
}

/// Fades the bed out and stops it.
class StopMusicBed implements UseCase<void, NoParams> {
  const StopMusicBed(this._player);
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _player.stop();
}
