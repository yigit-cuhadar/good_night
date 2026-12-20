import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';

import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';
import 'catalog_sound_library.dart';

/// How much louder than mixed the sounds play while a night records on
/// iOS: its play-and-record session in measurement mode plays quieter than
/// the `playback` one the mixes were balanced in. Set by ear on a phone
/// (`spec/checks.md`).
const iosNightLevel = 2.0;

/// [SoundscapePlayer] over one [SoundscapeEngine], with the library's
/// files on the device: a layer not downloaded fails to play
/// ([NotFoundFailure]). The engine knows layers only; the player keeps the theme they
/// were picked from. [nightLevel] is the engine's level while a night
/// records.
class EngineSoundscapePlayer implements SoundscapePlayer {
  EngineSoundscapePlayer(
    this._engine,
    this._library, {
    required this._nightLevel,
  }) {
    _engine.states.listen(_follow);
  }

  final SoundscapeEngine _engine;
  final CatalogSoundLibrary _library;
  final double _nightLevel;
  final _playbacks = StreamController<SoundPlayback>.broadcast();
  var _playback = const SoundPlayback();
  SoundMix? _mix;

  @override
  SoundPlayback get playback => _playback;

  @override
  Stream<SoundPlayback> get playbacks => _playbacks.stream;

  @override
  Future<Result<void>> play(SoundMix mix, Duration? timer) async {
    final layers = await guard(() => _library.layers(mix));
    if (layers case Err(:final failure)) return Err(failure);
    final timed = await _engine.setTimer(timer);
    if (timed case Err(:final failure)) return Err(failure);
    _mix = mix;
    final played = await _engine.play(layers.valueOrNull!);
    // Not played: the engine's mix is still the one before.
    if (played is Err) _mix = _playback.mix;
    _follow(_engine.state);
    return played;
  }

  /// Layer by layer, so a change during the timer's fade does not bring
  /// the sounds back.
  @override
  Future<Result<void>> change(SoundMix mix) async {
    if (!_engine.state.isPlaying) return const Ok(null);
    final layers = await guard(() => _library.layers(mix));
    if (layers case Err(:final failure)) return Err(failure);
    final before = {for (final l in _engine.state.mix) l.id: l};
    final after = {for (final l in layers.valueOrNull!) l.id: l};
    _mix = mix;
    for (final id in before.keys) {
      if (after.containsKey(id)) continue;
      if (await _engine.remove(id) case Err(:final failure)) {
        return Err(failure);
      }
    }
    for (final layer in after.values) {
      final was = before[layer.id];
      if (was == null) {
        if (await _engine.add(layer) case Err(:final failure)) {
          return Err(failure);
        }
        continue;
      }
      if (was.volume != layer.volume) {
        if (await _engine.setVolume(layer.id, layer.volume) case Err(
          :final failure,
        )) {
          return Err(failure);
        }
      }
      if (was.gapScale != layer.gapScale) {
        if (await _engine.setGapScale(layer.id, layer.gapScale) case Err(
          :final failure,
        )) {
          return Err(failure);
        }
      }
    }
    _follow(_engine.state);
    return const Ok(null);
  }

  @override
  Future<Result<void>> setTimer(Duration? timer) => _engine.setTimer(timer);

  @override
  Future<Result<void>> stop() => _engine.stop();

  @override
  Future<Result<void>> setNightLevel(bool records) =>
      _engine.setLevel(records ? _nightLevel : 1);

  void _follow(SoundscapeState state) {
    final next = SoundPlayback(
      status: switch (state.status) {
        SoundscapeStatus.stopped => SoundPlaybackStatus.stopped,
        SoundscapeStatus.playing => SoundPlaybackStatus.playing,
        SoundscapeStatus.fadingOut => SoundPlaybackStatus.fadingOut,
      },
      mix: _mix,
      endsAt: state.endsAt,
    );
    if (next == _playback) return;
    _playback = next;
    _playbacks.add(next);
  }
}
