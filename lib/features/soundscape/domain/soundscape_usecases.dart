import 'package:forge_core/forge_core.dart';

import '../../capture/domain/capture_entities.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../night/domain/night.dart';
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
/// again once they have faded out. Keeps when they played for the night
/// ([NightPlays]): a span opens as they play during a night and closes as
/// they stop. Run on every start and stop of the sounds, and once a night
/// has started, as starting a night drops the holds taken before it. A
/// span not kept does not hold the mute back.
class HoldNightSoundsWhilePlaying implements UseCase<void, NoParams> {
  const HoldNightSoundsWhilePlaying(
    this._player,
    this._capture,
    this._plays, {
    this._now = DateTime.now,
  });
  final SoundscapePlayer _player;
  final NightCaptureRepository _capture;
  final NightPlaysRepository _plays;
  final DateTime Function() _now;

  static const holder = #soundscape;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    if (!_player.playback.playing) {
      await _keep(_close);
      return _capture.setSoundsMuted(holder, false);
    }
    final session = await _capture.session();
    if (session case Err(:final failure)) return Err(failure);
    final CaptureSession(:running, :logPath) = session.valueOrNull!;
    final muted = await _capture.setSoundsMuted(holder, running);
    if (running && logPath != null) {
      await _keep((plays) => _open(plays, logName(logPath)));
    }
    return muted;
  }

  NightPlays? _open(NightPlays? plays, String log) {
    final now = _now().toUtc();
    if (plays == null || plays.log != log) {
      return (log: log, spans: [(from: now, to: null)]);
    }
    if (plays.spans case [..., (to: null, from: _)]) return null;
    return (log: log, spans: [...plays.spans, (from: now, to: null)]);
  }

  NightPlays? _close(NightPlays? plays) {
    final last = plays?.spans.lastOrNull;
    if (plays == null || last == null || last.to != null) return null;
    return (
      log: plays.log,
      spans: [
        ...plays.spans.take(plays.spans.length - 1),
        (from: last.from, to: _now().toUtc()),
      ],
    );
  }

  /// Saves what [change] makes of the kept plays; null changes nothing.
  Future<void> _keep(NightPlays? Function(NightPlays?) change) async {
    final kept = await _plays.get();
    if (kept case Err(:final failure)) {
      Log.e('soundscape', 'Night plays not read', failure);
      return;
    }
    final changed = change(kept.valueOrNull);
    if (changed == null) return;
    if (await _plays.save(changed) case Err(:final failure)) {
      Log.e('soundscape', 'Night plays not kept', failure);
    }
  }
}

/// When the sounds played during the night of the log at [path], as
/// [SoundsPlayed] spans; one still open ends at [end]. None when they did
/// not play for it or cannot be read.
Future<List<SoundsPlayed>> soundsPlayedFor(
  NightPlaysRepository plays,
  String path,
  DateTime end,
) async => switch ((await plays.get()).valueOrNull) {
  (:final log, :final spans) when log == logName(path) => [
    for (final s in spans) (from: s.from, to: s.to ?? end),
  ],
  _ => const [],
};
