import 'package:forge_core/forge_core.dart';

import '../../capture/domain/night_capture_repository.dart';
import 'soundscape.dart';
import 'soundscape_repositories.dart';

/// The mix to show or play and the timer: the saved mix, its layers the
/// library still has, or the first theme's before one is saved or when
/// the saved one cannot be read.
typedef SoundsToPlay = ({SoundLibrary library, SoundMix mix, Duration? timer});

class GetSavedSounds implements UseCase<SoundsToPlay, NoParams> {
  const GetSavedSounds(this._library, this._saved);
  final SoundLibraryRepository _library;
  final SavedSoundsRepository _saved;

  @override
  Future<Result<SoundsToPlay>> call([
    NoParams params = const NoParams(),
  ]) async {
    final library = await _library.library();
    if (library case Err(:final failure)) return Err(failure);
    final sounds = library.valueOrNull!;
    final saved = await _saved.saved();
    if (saved case Err(:final failure)) {
      Log.e('soundscape', 'Saved sounds not read', failure);
    }
    final (:mix, :timer) =
        saved.valueOrNull ?? (mix: null, timer: defaultSoundTimer);
    return Ok((
      library: sounds,
      mix: mix == null ? sounds.defaultTheme.mix : sounds.known(mix),
      timer: timer,
    ));
  }
}

class SaveMix implements UseCase<void, SoundMix> {
  const SaveMix(this._saved);
  final SavedSoundsRepository _saved;

  @override
  Future<Result<void>> call(SoundMix params) => _saved.saveMix(params);
}

/// Keeps the timer for the next time and applies it to the sounds
/// playing, counted from now.
class SetSoundTimer implements UseCase<void, Duration?> {
  const SetSoundTimer(this._player, this._saved);
  final SoundscapePlayer _player;
  final SavedSoundsRepository _saved;

  @override
  Future<Result<void>> call(Duration? params) async {
    final saved = await _saved.saveTimer(params);
    if (saved case Err(:final failure)) {
      Log.e('soundscape', 'Timer not saved', failure);
    }
    return _player.setTimer(params);
  }
}

typedef PlayParams = ({SoundMix mix, Duration? timer});

class PlaySounds implements UseCase<void, PlayParams> {
  const PlaySounds(this._player);
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call(PlayParams params) =>
      _player.play(params.mix, params.timer);
}

/// Turns the sounds playing into [SoundMix] at once; nothing when stopped.
class ChangeSounds implements UseCase<void, SoundMix> {
  const ChangeSounds(this._player);
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call(SoundMix params) => _player.change(params);
}

class StopSounds implements UseCase<void, NoParams> {
  const StopSounds(this._player);
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _player.stop();
}

/// What the sounds are doing now, then on every change.
class WatchSounds {
  const WatchSounds(this._player);
  final SoundscapePlayer _player;

  SoundPlayback get now => _player.playback;

  Stream<SoundPlayback> call() => _player.playbacks;
}

/// Mutes the running night's sound cutting while the sounds play, fade
/// included, so they are not kept as the night's sounds; cutting starts
/// again once they have faded out. Run on every start and stop of the
/// sounds, and once a night has started, as starting a night drops the
/// holds taken before it.
class HoldNightSoundsWhilePlaying implements UseCase<void, NoParams> {
  const HoldNightSoundsWhilePlaying(this._player, this._capture);
  final SoundscapePlayer _player;
  final NightCaptureRepository _capture;

  static const holder = #soundscape;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    if (!_player.playback.playing) {
      return _capture.setSoundsMuted(holder, false);
    }
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    return _capture.setSoundsMuted(holder, session.valueOrNull!.running);
  }
}
