import 'package:forge_core/forge_core.dart';

import '../../capture/domain/capture_entities.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../night/domain/night.dart';
import '../../training/domain/training_entities.dart';
import '../../training/domain/training_repositories.dart';
import 'soundscape.dart';
import 'soundscape_repositories.dart';

/// The mix to show or play and the timer: the saved mix as the library
/// has it ([SoundLibrary.known]), or the main theme's before one is saved
/// or when the saved one cannot be read; and My mix, while the library
/// still makes it one.
typedef SoundsToPlay = ({
  SoundLibrary library,
  SoundMix mix,
  SoundMix? myMix,
  Duration? timer,
});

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
    final (:mix, :myMix, :timer) =
        saved.valueOrNull ?? (mix: null, myMix: null, timer: defaultSoundTimer);
    final mine = myMix == null ? null : sounds.known(myMix);
    return Ok((
      library: sounds,
      mix: mix == null ? sounds.defaultTheme.mix : sounds.known(mix),
      myMix: mine != null && sounds.isCustom(mine) ? mine : null,
      timer: timer,
    ));
  }
}

/// Keeps the mix to open on next time, as My mix too when it is custom
/// (AS5 A).
class SaveMix implements UseCase<void, SoundMix> {
  const SaveMix(this._library, this._saved);
  final SoundLibraryRepository _library;
  final SavedSoundsRepository _saved;

  @override
  Future<Result<void>> call(SoundMix params) async {
    final library = await _library.library();
    if (library case Err(:final failure)) return Err(failure);
    return _saved.saveMix(params, mine: library.valueOrNull!.isCustom(params));
  }
}

/// Keeps My mix as it changes (AS5 A), so its chip shows only what is
/// stored; the mix to open on stays as Save mix left it.
class SaveMyMix implements UseCase<void, SoundMix> {
  const SaveMyMix(this._saved);
  final SavedSoundsRepository _saved;

  @override
  Future<Result<void>> call(SoundMix params) => _saved.saveMyMix(params);
}

/// Settles on a newer catalog once what plays offline now plays under it
/// too: the main theme, the saved mix and My mix, each as the newer
/// library knows it, are downloaded first. Ok with nothing to do.
class UpdateSoundLibrary implements UseCase<void, NoParams> {
  const UpdateSoundLibrary(this._library, this._saved);
  final SoundLibraryRepository _library;
  final SavedSoundsRepository _saved;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) async {
    final update = await _library.update();
    if (update case Err(:final failure)) return Err(failure);
    final next = update.valueOrNull;
    if (next == null) return const Ok(null);
    final saved = (await _saved.saved()).valueOrNull;
    var files = next.themeFiles(next.main);
    for (final mix in [saved?.mix, saved?.myMix].nonNulls) {
      final known = next.known(mix);
      files = files
          .and(SoundFiles.of(known))
          .and(SoundFiles(scenes: next.themeFiles(known.theme).scenes));
    }
    return _library.settle(files);
  }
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

/// Plays the mix, downloading first those of its layers not on the device:
/// once playing, nothing it plays needs the network.
class PlaySounds implements UseCase<void, PlayParams> {
  const PlaySounds(this._library, this._player);
  final SoundLibraryRepository _library;
  final SoundscapePlayer _player;

  @override
  Future<Result<void>> call(PlayParams params) async {
    final have = await _library.onDevice();
    if (have case Err(:final failure)) return Err(failure);
    final missing = SoundFiles.of(params.mix).without(have.valueOrNull!);
    if (!missing.isEmpty) {
      final landed = await downloaded(_library.download(missing));
      if (landed case Err(:final failure)) return Err(failure);
    }
    return _player.play(params.mix, params.timer);
  }
}

/// The library's files on the device.
class GetSoundsOnDevice implements UseCase<SoundFiles, NoParams> {
  const GetSoundsOnDevice(this._library);
  final SoundLibraryRepository _library;

  @override
  Future<Result<SoundFiles>> call([NoParams params = const NoParams()]) =>
      _library.onDevice();
}

/// Brings files onto the device: the share of their bytes landed, then
/// done, or a [Failure] as the stream's error.
class DownloadSounds {
  const DownloadSounds(this._library);
  final SoundLibraryRepository _library;

  Stream<double> call(SoundFiles files) => _library.download(files);
}

/// Waits for [progress] to end: Ok once every file has landed.
Future<Result<void>> downloaded(Stream<double> progress) async {
  try {
    await progress.drain<void>();
    return const Ok(null);
  } on Failure catch (failure) {
    return Err(failure);
  } catch (error) {
    return Err(UnknownFailure('$error', error));
  }
}

/// The picture a theme from the catalog brings for its scene, once on the
/// device (DL8 B); null otherwise.
class GetScenePicture implements UseCase<String?, String> {
  const GetScenePicture(this._library);
  final SoundLibraryRepository _library;

  @override
  Future<Result<String?>> call(String params) => _library.scenePicture(params);
}

/// Before the onboarding (DL1 A): reads the catalog and downloads what
/// the main theme needs and the device lacks. Closes at once, emitting
/// nothing, when it is all there; else emits 0 and then the share of the
/// bytes landed. A failure, the catalog's included, is the stream's error.
class PrepareMainTheme {
  const PrepareMainTheme(this._library);
  final SoundLibraryRepository _library;

  Stream<double> call() async* {
    final library = await _library.library();
    if (library case Err(:final failure)) throw failure;
    final have = await _library.onDevice();
    if (have case Err(:final failure)) throw failure;
    final sounds = library.valueOrNull!;
    final missing = sounds
        .themeFiles(sounds.defaultTheme.id)
        .without(have.valueOrNull!);
    if (missing.isEmpty) return;
    yield 0;
    yield* _library.download(missing);
  }
}

/// An event each time the device connects again after having no network:
/// a move from none to one, from the connection it has at the start (none
/// when that cannot be read), so a platform that tells the current one on
/// listening does not count.
class WatchConnectionBack {
  const WatchConnectionBack(this._network);
  final NetworkRepository _network;

  // Not async*: cancelling one waiting in `await for` never completes.
  Stream<void> call() => Stream.fromFuture(_network.kind()).asyncExpand((now) {
    var offline = switch (now) {
      Ok(:final value) => value == NetworkKind.none,
      Err() => true,
    };
    return _network.changes().where((kind) {
      final back = offline && kind != NetworkKind.none;
      offline = kind == NetworkKind.none;
      return back;
    });
  });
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
