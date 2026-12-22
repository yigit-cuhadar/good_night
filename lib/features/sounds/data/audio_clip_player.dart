import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:audio_session/audio_session.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:forge_core/forge_core.dart';
import 'package:just_waveform/just_waveform.dart';

import '../../capture/domain/night_capture_repository.dart';
import '../domain/sound_event.dart';
import '../domain/sound_repositories.dart';

/// The audio calls [AudioClipPlayer] makes; [SoloudClipEngine] in the app.
/// Sources and voices are the engine's own handles.
abstract interface class ClipEngine {
  /// The clip's waveform.
  Future<Waveform> waveform(String file);

  /// Starts the engine; called once.
  Future<void> init();

  /// On iOS, a playback session (default mode), which sounds with the
  /// ringer off.
  Future<void> playbackSession();

  Future<Object> load(String file);
  Duration length(Object source);
  Object play(Object source, double volume);

  /// Whether the voice still plays or is paused.
  bool playing(Object voice);
  bool paused(Object voice);
  Duration position(Object voice);
  void pause(Object voice, bool paused);
  Future<void> stop(Object voice);
  Future<void> free(Object source);
}

/// Clips through a [ClipEngine], one at a time, each raised or lowered to
/// the same loudness ([loudnessGain]): the files stay as recorded.
///
/// While a night records, a clip plays through its session as it stands
/// and mutes its sound cutting ([NightCaptureRepository.setSoundsMuted])
/// until the clip pauses, ends, stops or fails, so it is not kept as a
/// night sound; otherwise it sets a playback session. Each [play] or [stop]
/// makes an earlier [play] still loading give up.
class AudioClipPlayer implements ClipPlayerRepository {
  AudioClipPlayer(this._engine, this._capture);

  final ClipEngine _engine;
  final NightCaptureRepository _capture;
  final _playback = StreamController<ClipPlayback>.broadcast();
  var _state = const ClipPlayback();
  Object? _source;
  Object? _voice;
  Timer? _ticker;
  Future<void>? _init;

  /// The latest [play] or [stop]; a [play] whose number is no longer it
  /// has been overtaken.
  var _call = 0;

  /// The clip plays in a night's session.
  var _inNight = false;

  /// This player holds the night's sounds muted.
  var _muting = false;

  static const _tick = Duration(milliseconds: 100);

  void _emit({bool? playing, Duration? position, Duration? length}) {
    final next = ClipPlayback(
      playing: playing ?? _state.playing,
      position: position ?? _state.position,
      length: length ?? _state.length,
    );
    if (next == _state) return;
    _playback.add(_state = next);
  }

  @override
  Future<Result<List<double>>> waveform(String file, int bars) =>
      guard(() async => levels(await _engine.waveform(file), bars));

  /// [bars] levels of [waveform], each the loudest pixel of its share,
  /// over the clip's loudest pixel.
  static List<double> levels(Waveform waveform, int bars) {
    final pixels = waveform.length;
    if (pixels == 0) return const [];
    final peaks = <int>[];
    for (var bar = 0; bar < bars; bar++) {
      final from = bar * pixels ~/ bars;
      final to = math.min(
        math.max((bar + 1) * pixels ~/ bars, from + 1),
        pixels,
      );
      var peak = 0;
      for (var i = from; i < to; i++) {
        peak = math.max(peak, _pixel(waveform, i));
      }
      peaks.add(peak);
    }
    final loudest = peaks.fold(0, math.max);
    return [for (final p in peaks) loudest == 0 ? 0.0 : p / loudest];
  }

  /// The loudness every clip is played at, in dBFS of [loudnessGain]'s
  /// measure.
  static const targetLoudness = -20.0;

  /// The most a clip is raised, in dB.
  static const maxGain = 36.0;

  /// The highest a clip's peak is raised to, in dBFS, so it never clips.
  static const peakCeiling = -1.0;

  /// The gain in dB that brings [waveform]'s clip to [targetLoudness], at
  /// most [maxGain] and keeping its peak at or under [peakCeiling]; 0 for
  /// a silent clip. Its loudness is the mean power of the pixels' peaks
  /// (10 ms each by default), which follows the clip's RMS a few dB above
  /// it and needs no second decode.
  static double loudnessGain(Waveform waveform) {
    final pixels = waveform.length;
    final full = waveform.flags == 0 ? 32768.0 : 128.0;
    var power = 0.0;
    var peak = 0;
    for (var i = 0; i < pixels; i++) {
      final p = _pixel(waveform, i);
      power += p * p;
      peak = math.max(peak, p);
    }
    if (peak == 0) return 0;
    double db(double ratio) => 20 * math.log(ratio) / math.ln10;
    final loudness = db(math.sqrt(power / pixels) / full);
    return math.min(
      math.min(targetLoudness - loudness, peakCeiling - db(peak / full)),
      maxGain,
    );
  }

  static int _pixel(Waveform waveform, int i) =>
      math.max(waveform.getPixelMin(i).abs(), waveform.getPixelMax(i).abs());

  @override
  Future<Result<void>> play(String file) => guard(() async {
    final call = ++_call;
    bool current() => call == _call;
    await _end();
    if (!current()) return;
    _emit(playing: false, position: Duration.zero, length: Duration.zero);
    try {
      // A clip whose loudness cannot be read plays as recorded.
      final gain = await _engine
          .waveform(file)
          .then(loudnessGain, onError: (_) => 0.0);
      if (!current()) return;
      // A session that cannot be read may be a night: left alone.
      final night = (await _capture.session()).valueOrNull?.running ?? true;
      if (!current()) return;
      if (night) {
        // Held from here, so whatever ends this play releases it.
        _inNight = true;
        await _mute();
      } else {
        await _engine.playbackSession();
      }
      if (!current()) return;
      await (_init ??= _engine.init().catchError((Object e) {
        _init = null;
        throw e;
      }));
      if (!current()) return;
      final source = await _engine.load(file);
      if (!current()) {
        await _engine.free(source);
        return;
      }
      _source = source;
      _voice = _engine.play(source, math.pow(10, gain / 20).toDouble());
      _emit(playing: true, length: _engine.length(source));
      _ticker = Timer.periodic(_tick, (_) => _poll());
    } catch (_) {
      if (current()) await _end();
      rethrow;
    }
  });

  void _poll() {
    final voice = _voice;
    if (voice == null) return;
    if (!_engine.playing(voice)) {
      // It ended.
      unawaited(_end());
      _emit(playing: false, position: _state.length);
      return;
    }
    if (!_engine.paused(voice)) _emit(position: _engine.position(voice));
  }

  @override
  Future<Result<void>> pause() => guard(() async {
    final voice = _voice;
    if (voice == null || !_engine.playing(voice)) return;
    _engine.pause(voice, true);
    _emit(playing: false);
    await _unmute();
  });

  @override
  Future<Result<void>> resume() => guard(() async {
    final voice = _voice;
    if (voice == null || !_engine.playing(voice)) return;
    if (_inNight) {
      await _mute();
      // Paused again, stopped or overtaken meanwhile.
      if (!_muting || voice != _voice) return;
    }
    _engine.pause(voice, false);
    _emit(playing: true);
  });

  @override
  Future<Result<void>> stop() => guard(() async {
    _call++;
    await _end();
    _emit(playing: false);
  });

  Future<void> _mute() async {
    _muting = true;
    await _capture.setSoundsMuted(this, true);
  }

  Future<void> _unmute() async {
    if (!_muting) return;
    _muting = false;
    await _capture.setSoundsMuted(this, false);
  }

  /// Stops the clip, if any, frees it and releases the night's sounds.
  Future<void> _end() async {
    _ticker?.cancel();
    _ticker = null;
    final (voice, source, muting) = (_voice, _source, _muting);
    _voice = null;
    _source = null;
    _inNight = false;
    _muting = false;
    if (voice != null) await _engine.stop(voice);
    if (source != null) await _engine.free(source);
    if (muting) await _capture.setSoundsMuted(this, false);
  }

  @override
  Stream<ClipPlayback> watch() => _playback.stream;

  Future<void> dispose() async {
    _call++;
    await _end();
    await _playback.close();
  }
}

/// `flutter_soloud`, which takes volumes over 1 (`audioplayers` did not);
/// waveforms from `just_waveform`, cached in the folder [_cache] gives.
/// `flutter_soloud` leaves the iOS audio session alone.
class SoloudClipEngine implements ClipEngine {
  SoloudClipEngine({required this._cache});

  final Future<String> Function() _cache;

  static SoLoud get _soloud => SoLoud.instance;

  static const _extractLimit = Duration(seconds: 10);

  @override
  Future<Waveform> waveform(String file) async {
    final name = file.split('/').last;
    final out = File('${await _cache()}/$name.wave');
    if (!await out.exists()) {
      await JustWaveform.extract(
        audioInFile: File(file),
        waveOutFile: out,
      ).firstWhere((p) => p.waveform != null).timeout(_extractLimit);
    }
    return JustWaveform.parse(out);
  }

  @override
  Future<void> init() async {
    // Another part of the app may have started it; starting it again
    // would stop everything it plays.
    if (!_soloud.isInitialized) await _soloud.init();
  }

  @override
  Future<void> playbackSession() async {
    if (!Platform.isIOS) return;
    final session = AVAudioSession();
    await session.setCategory(
      AVAudioSessionCategory.playback,
      AVAudioSessionCategoryOptions.none,
      AVAudioSessionMode.defaultMode,
    );
    await session.setActive(true);
  }

  @override
  Future<Object> load(String file) => _soloud.loadFile(file);

  @override
  Duration length(Object source) => _soloud.getLength(source as AudioSource);

  @override
  Object play(Object source, double volume) =>
      _soloud.play(source as AudioSource, volume: volume) as Object;

  @override
  bool playing(Object voice) =>
      _soloud.getIsValidVoiceHandle(voice as SoundHandle);

  @override
  bool paused(Object voice) => _soloud.getPause(voice as SoundHandle);

  @override
  Duration position(Object voice) => _soloud.getPosition(voice as SoundHandle);

  @override
  void pause(Object voice, bool paused) =>
      _soloud.setPause(voice as SoundHandle, paused);

  @override
  Future<void> stop(Object voice) => _soloud.stop(voice as SoundHandle);

  @override
  Future<void> free(Object source) =>
      _soloud.disposeSource(source as AudioSource);
}
