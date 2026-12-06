import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:audio_session/audio_session.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:forge_core/forge_core.dart';
import 'package:just_waveform/just_waveform.dart';

import '../domain/sound_event.dart';
import '../domain/sound_repositories.dart';

/// Clips through `flutter_soloud`, one at a time, each raised or lowered
/// to the same loudness ([loudnessGain]): the files stay as recorded.
/// `flutter_soloud` takes volumes over 1, which `audioplayers` did not.
/// Waveforms, which also give the loudness, come from `just_waveform`,
/// cached in the folder [_cache] gives.
class AudioClipPlayer implements ClipPlayerRepository {
  AudioClipPlayer({required this._cache});

  final Future<String> Function() _cache;
  final _playback = StreamController<ClipPlayback>.broadcast();
  var _state = const ClipPlayback();
  AudioSource? _source;
  SoundHandle? _handle;
  Timer? _ticker;

  static SoLoud get _soloud => SoLoud.instance;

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
      guard(() async => levels(await _wave(file), bars));

  Future<Waveform> _wave(String file) async {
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

  static const _extractLimit = Duration(seconds: 10);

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
    await _end();
    _emit(playing: false, position: Duration.zero, length: Duration.zero);
    // A clip whose loudness cannot be read plays as recorded.
    final gain = await _wave(file).then(loudnessGain, onError: (_) => 0.0);
    await _ready();
    final source = _source = await _soloud.loadFile(file);
    _handle = _soloud.play(source, volume: math.pow(10, gain / 20).toDouble());
    _emit(playing: true, length: _soloud.getLength(source));
    _ticker = Timer.periodic(_tick, (_) => _poll());
  });

  /// The engine, and on iOS a session that plays with the ringer off. A
  /// night being recorded holds play-and-record, which plays too: it is
  /// left alone.
  Future<void> _ready() async {
    if (Platform.isIOS) {
      final session = AVAudioSession();
      if (await session.category != AVAudioSessionCategory.playAndRecord) {
        await session.setCategory(AVAudioSessionCategory.playback);
        await session.setActive(true);
      }
    }
    if (!_soloud.isInitialized) await _soloud.init();
  }

  void _poll() {
    final handle = _handle;
    if (handle == null) return;
    if (!_soloud.getIsValidVoiceHandle(handle)) {
      // It ended.
      unawaited(_end());
      _emit(playing: false, position: _state.length);
      return;
    }
    if (!_soloud.getPause(handle)) {
      _emit(position: _soloud.getPosition(handle));
    }
  }

  @override
  Future<Result<void>> pause() => guard(() async {
    final handle = _handle;
    if (handle == null || !_soloud.getIsValidVoiceHandle(handle)) return;
    _soloud.setPause(handle, true);
    _emit(playing: false);
  });

  @override
  Future<Result<void>> resume() => guard(() async {
    final handle = _handle;
    if (handle == null || !_soloud.getIsValidVoiceHandle(handle)) return;
    _soloud.setPause(handle, false);
    _emit(playing: true);
  });

  @override
  Future<Result<void>> stop() => guard(() async {
    await _end();
    _emit(playing: false);
  });

  /// Stops the clip, if any, and frees it.
  Future<void> _end() async {
    _ticker?.cancel();
    _ticker = null;
    final (handle, source) = (_handle, _source);
    _handle = null;
    _source = null;
    if (handle != null) await _soloud.stop(handle);
    if (source != null) await _soloud.disposeSource(source);
  }

  @override
  Stream<ClipPlayback> watch() => _playback.stream;

  Future<void> dispose() async {
    if (_soloud.isInitialized) await _end();
    await _playback.close();
  }
}
