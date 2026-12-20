import 'package:forge_core/forge_core.dart';

import '../../capture/domain/night_capture_repository.dart';
import '../../soundscape/domain/soundscape_repositories.dart';
import '../../soundscape/domain/soundscape_usecases.dart';

/// Whether the sounds playing are the music bed's, kept for the app's run:
/// they are onboarding's and the paywall's, not shown on the lock screen.
class MusicBedPlaying {
  var playing = false;
}

/// Whether the music bed plays the sounds playing now.
class IsMusicBedPlaying {
  const IsMusicBedPlaying(this._bed);
  final MusicBedPlaying _bed;

  bool call() => _bed.playing;
}

/// Fades the bed in: the saved mix, onboarding's first mix, or the main
/// theme before one is saved (D7 C), with no timer, downloading first what
/// of it the device lacks. Not while a night records (or its session
/// cannot be read): the bed would be heard in the night and its session
/// would end the recording's.
class PlayMusicBed implements UseCase<void, NoParams> {
  const PlayMusicBed(this._sounds, this._play, this._capture, this._bed);
  final GetSavedSounds _sounds;
  final PlaySounds _play;
  final NightCaptureRepository _capture;
  final MusicBedPlaying _bed;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final night = (await _capture.session()).valueOrNull?.running ?? true;
    if (night) return const Ok(null);
    final sounds = await _sounds();
    if (sounds case Err(:final failure)) return Err(failure);
    _bed.playing = true;
    final played = await _play((mix: sounds.valueOrNull!.mix, timer: null));
    if (played is Err) _bed.playing = false;
    return played;
  }
}

/// Fades the bed out and stops it.
class StopMusicBed implements UseCase<void, NoParams> {
  const StopMusicBed(this._player, this._bed);
  final SoundscapePlayer _player;
  final MusicBedPlaying _bed;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final stopped = await _player.stop();
    _bed.playing = false;
    return stopped;
  }
}
