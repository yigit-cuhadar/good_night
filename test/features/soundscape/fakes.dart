import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_repositories.dart';

const nightGarden = SoundTheme(
  id: 'night_garden',
  name: 'Night garden',
  layers: [(id: 'ambient_pad', volume: .85), (id: 'light_rain', volume: .45)],
  others: ['owl', 'fireplace'],
);

const storm = SoundTheme(
  id: 'storm',
  name: 'Storm',
  layers: [(id: 'thunder', volume: .6)],
  others: ['owl', 'light_rain'],
);

const testLibrary = SoundLibrary(
  layers: [
    SoundLayerInfo(id: 'ambient_pad', name: 'Ambient pad'),
    SoundLayerInfo(id: 'light_rain', name: 'Light rain'),
    SoundLayerInfo(id: 'owl', name: 'Owl'),
    SoundLayerInfo(id: 'fireplace', name: 'Fireplace'),
    SoundLayerInfo(id: 'thunder', name: 'Thunder'),
  ],
  themes: [nightGarden, storm],
);

class FakeLibrary implements SoundLibraryRepository {
  Result<SoundLibrary> result = const Ok(testLibrary);

  @override
  Future<Result<SoundLibrary>> library() async => result;
}

class FakeSaved implements SavedSoundsRepository {
  Result<SavedSounds> result = const Ok((mix: null, timer: defaultSoundTimer));
  final mixes = <SoundMix>[];
  final timers = <Duration?>[];
  Result<void> saveResult = const Ok(null);

  @override
  Future<Result<SavedSounds>> saved() async => result;

  @override
  Future<Result<void>> saveMix(SoundMix mix) async {
    mixes.add(mix);
    return saveResult;
  }

  @override
  Future<Result<void>> saveTimer(Duration? timer) async {
    timers.add(timer);
    return saveResult;
  }
}

/// Records the calls; each completes when [hold] lets it, and play and
/// stop move [playback] as the engine would.
class FakePlayer implements SoundscapePlayer {
  final calls = <String>[];
  final played = <({SoundMix mix, Duration? timer})>[];
  final changed = <SoundMix>[];
  final timers = <Duration?>[];
  Completer<void>? hold;
  Result<void> result = const Ok(null);
  final _playbacks = StreamController<SoundPlayback>.broadcast();
  var _playback = const SoundPlayback();

  @override
  SoundPlayback get playback => _playback;

  set playback(SoundPlayback next) {
    _playback = next;
    _playbacks.add(next);
  }

  @override
  Stream<SoundPlayback> get playbacks => _playbacks.stream;

  Future<Result<void>> _call(String name) async {
    calls.add(name);
    await hold?.future;
    return result;
  }

  @override
  Future<Result<void>> play(SoundMix mix, Duration? timer) async {
    played.add((mix: mix, timer: timer));
    final result = await _call('play');
    if (result is Ok) {
      playback = SoundPlayback(status: SoundPlaybackStatus.playing, mix: mix);
    }
    return result;
  }

  @override
  Future<Result<void>> change(SoundMix mix) {
    changed.add(mix);
    return _call('change');
  }

  @override
  Future<Result<void>> setTimer(Duration? timer) {
    timers.add(timer);
    return _call('setTimer');
  }

  @override
  Future<Result<void>> stop() async {
    final result = await _call('stop');
    if (result is Ok) playback = const SoundPlayback();
    return result;
  }
}

class FakeNightPlays implements NightPlaysRepository {
  NightPlays? kept;
  bool failing = false;

  @override
  Future<Result<NightPlays?>> get() async =>
      failing ? const Err(UnknownFailure('read')) : Ok(kept);

  @override
  Future<Result<void>> save(NightPlays plays) async {
    kept = plays;
    return const Ok(null);
  }
}
