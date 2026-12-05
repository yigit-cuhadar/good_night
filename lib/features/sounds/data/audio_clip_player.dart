import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:forge_core/forge_core.dart';
import 'package:just_waveform/just_waveform.dart';

import '../domain/sound_event.dart';
import '../domain/sound_repositories.dart';

/// Clips through `audioplayers`, one player for the app, made at the first
/// clip; waveforms through `just_waveform`, cached in the folder [_cache]
/// gives.
class AudioClipPlayer implements ClipPlayerRepository {
  AudioClipPlayer({required this._cache});

  final Future<String> Function() _cache;
  final _playback = StreamController<ClipPlayback>.broadcast();
  var _state = const ClipPlayback();
  AudioPlayer? _player;

  AudioPlayer get _audio => _player ??= _create();

  AudioPlayer _create() {
    final player = AudioPlayer()..setReleaseMode(ReleaseMode.stop);
    player.onPlayerStateChanged.listen(
      (state) => _emit(playing: state == PlayerState.playing),
    );
    player.onDurationChanged.listen((length) => _emit(length: length));
    player.onPositionChanged.listen((position) => _emit(position: position));
    player.onPlayerComplete.listen(
      (_) => _emit(playing: false, position: _state.length),
    );
    return player;
  }

  void _emit({bool? playing, Duration? position, Duration? length}) {
    _state = ClipPlayback(
      playing: playing ?? _state.playing,
      position: position ?? _state.position,
      length: length ?? _state.length,
    );
    _playback.add(_state);
  }

  @override
  Future<Result<List<double>>> waveform(String file, int bars) =>
      guard(() async {
        final name = file.split('/').last;
        final out = File('${await _cache()}/$name.wave');
        if (!await out.exists()) {
          await JustWaveform.extract(
            audioInFile: File(file),
            waveOutFile: out,
          ).firstWhere((p) => p.waveform != null).timeout(_extractLimit);
        }
        return levels(await JustWaveform.parse(out), bars);
      });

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
        peak = math.max(
          peak,
          math.max(
            waveform.getPixelMin(i).abs(),
            waveform.getPixelMax(i).abs(),
          ),
        );
      }
      peaks.add(peak);
    }
    final loudest = peaks.fold(0, math.max);
    return [for (final p in peaks) loudest == 0 ? 0.0 : p / loudest];
  }

  @override
  Future<Result<void>> play(String file) => guard(() async {
    _emit(playing: false, position: Duration.zero, length: Duration.zero);
    await _audio.stop();
    await _audio.play(DeviceFileSource(file));
  });

  @override
  Future<Result<void>> pause() => guard(() => _audio.pause());

  @override
  Future<Result<void>> resume() => guard(() => _audio.resume());

  @override
  Future<Result<void>> stop() => guard(() async => _player?.stop());

  @override
  Stream<ClipPlayback> watch() => _playback.stream;

  Future<void> dispose() async {
    await _player?.dispose();
    await _playback.close();
  }
}
