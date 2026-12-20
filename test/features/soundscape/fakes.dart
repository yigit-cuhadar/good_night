import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_repositories.dart';
import 'package:good_night/features/training/domain/training_entities.dart';
import 'package:good_night/features/training/domain/training_repositories.dart';

const nightGarden = SoundTheme(
  id: 'night_garden',
  name: 'Night garden',
  layers: [
    SoundMixLayer(id: 'garden_pad', volume: .8),
    SoundMixLayer(id: 'crickets', volume: .4),
  ],
  inactive: ['owl'],
);

const storm = SoundTheme(
  id: 'storm',
  name: 'Storm',
  layers: [SoundMixLayer(id: 'near_thunder', volume: .6)],
  inactive: ['heavy_rain'],
);

const snowfall = SoundTheme(
  id: 'snowfall',
  name: 'Snowfall',
  layers: [SoundMixLayer(id: 'soft_snow', volume: .7)],
  hasScene: true,
);

const testLibrary = SoundLibrary(
  layers: [
    SoundLayerInfo(id: 'garden_pad', name: 'Garden pad'),
    SoundLayerInfo(id: 'crickets', name: 'Crickets'),
    SoundLayerInfo(id: 'owl', name: 'Owl'),
    SoundLayerInfo(id: 'near_thunder', name: 'Near thunder'),
    SoundLayerInfo(id: 'heavy_rain', name: 'Heavy rain'),
    SoundLayerInfo(id: 'soft_snow', name: 'Soft snow'),
  ],
  themes: [nightGarden, storm, snowfall],
  main: 'night_garden',
);

/// Every layer and scene of [testLibrary].
const everything = SoundFiles(
  layers: {
    'garden_pad',
    'crickets',
    'owl',
    'near_thunder',
    'heavy_rain',
    'soft_snow',
  },
  scenes: {'snowfall'},
);

/// The library with [onDevice] on the device; [download] adds what it is
/// asked for to it once its controller, kept in [downloads], closes.
class FakeLibrary implements SoundLibraryRepository {
  Result<SoundLibrary> result = const Ok(testLibrary);
  SoundFiles onDeviceFiles = everything;
  Result<String?> scene = const Ok(null);
  final downloads = <({SoundFiles files, StreamController<double> progress})>[];

  @override
  Future<Result<SoundLibrary>> library() async => result;

  @override
  Future<Result<SoundFiles>> onDevice() async => Ok(onDeviceFiles);

  @override
  Stream<double> download(SoundFiles files) {
    final progress = StreamController<double>();
    downloads.add((files: files, progress: progress));
    return progress.stream.transform(
      StreamTransformer.fromHandlers(
        handleDone: (sink) {
          onDeviceFiles = onDeviceFiles.and(files);
          sink.close();
        },
      ),
    );
  }

  /// Lands the download [i]: its last progress, then done.
  Future<void> land([int i = 0]) async {
    downloads[i].progress.add(1);
    await downloads[i].progress.close();
  }

  Future<void> fail([int i = 0]) async {
    downloads[i].progress.addError(const NetworkFailure('offline'));
    await downloads[i].progress.close();
  }

  @override
  Future<Result<String?>> scenePicture(String theme) async => scene;

  /// The library a newer catalog brings; [settled] records each settle.
  Result<SoundLibrary?> next = const Ok(null);
  final settled = <SoundFiles>[];

  @override
  Future<Result<SoundLibrary?>> update() async => next;

  @override
  Future<Result<void>> settle(SoundFiles files) async {
    settled.add(files);
    return const Ok(null);
  }
}

class FakeSaved implements SavedSoundsRepository {
  Result<SavedSounds> result = const Ok((
    mix: null,
    named: null,
    timer: defaultSoundTimer,
  ));
  final mixes = <SoundMix>[];
  final named = <String?>[];
  final timers = <Duration?>[];
  Result<void> saveResult = const Ok(null);

  @override
  Future<Result<SavedSounds>> saved() async => result;

  @override
  Future<Result<void>> saveMix(SoundMix mix, {String? named}) async {
    mixes.add(mix);
    this.named.add(named);
    return saveResult;
  }

  @override
  Future<Result<void>> saveTimer(Duration? timer) async {
    timers.add(timer);
    return saveResult;
  }
}

/// Named mixes kept in [kept], newest first; [made] counts the ids given.
/// [changed] tells [watch] that [kept] changed, as each write here does.
class FakeNamed implements NamedMixRepository {
  final kept = <NamedMix>[];
  Result<void>? failure;
  var made = 0;
  final _changes = StreamController<void>.broadcast(sync: true);

  /// Each update that found its mix, in order.
  final puts = <NamedMix>[];
  final deleted = <String>[];

  List<NamedMix> get _newestFirst =>
      [...kept]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

  void changed() => _changes.add(null);

  @override
  Future<Result<List<NamedMix>>> mixes() async => switch (failure) {
    Err(:final failure) => Err(failure),
    _ => Ok(_newestFirst),
  };

  /// Listens to [changed] from the start, as drift does, so none is
  /// missed while the first is handled.
  @override
  Stream<List<NamedMix>> watch() {
    late final StreamController<List<NamedMix>> out;
    StreamSubscription<void>? changes;
    out = StreamController(
      onListen: () {
        out.add(_newestFirst);
        changes = _changes.stream.listen((_) => out.add(_newestFirst));
      },
      onCancel: () => changes?.cancel(),
    );
    return out.stream;
  }

  @override
  Future<Result<NamedMix>> create(String name, SoundMix mix) async {
    if (failure case Err(:final failure)) return Err(failure);
    made++;
    final named = NamedMix(
      id: 'mix$made'.padRight(20, '0'),
      name: name,
      mix: mix,
      createdAt: DateTime.utc(2026, 12, 20, 21, made),
    );
    kept.add(named);
    changed();
    return Ok(named);
  }

  @override
  Future<Result<void>> update(NamedMix mix) async {
    if (failure case Err(:final failure)) return Err(failure);
    final at = kept.indexWhere((m) => m.id == mix.id);
    if (at < 0) return const Ok(null);
    puts.add(mix);
    kept[at] = mix;
    changed();
    return const Ok(null);
  }

  @override
  Future<Result<void>> restore(NamedMix mix) async {
    if (failure case Err(:final failure)) return Err(failure);
    kept
      ..removeWhere((m) => m.id == mix.id)
      ..add(mix);
    changed();
    return const Ok(null);
  }

  @override
  Future<Result<void>> delete(String id) async {
    if (failure case Err(:final failure)) return Err(failure);
    deleted.add(id);
    kept.removeWhere((m) => m.id == id);
    changed();
    return const Ok(null);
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
  Future<Result<void>> setNightLevel(bool records) =>
      _call('setNightLevel $records');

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

/// The device's network: [now] at first, then what [kinds] tells.
class FakeNetwork implements NetworkRepository {
  NetworkKind now = NetworkKind.none;
  final kinds = StreamController<NetworkKind>.broadcast();

  @override
  Future<Result<NetworkKind>> kind() async => Ok(now);

  @override
  Stream<NetworkKind> changes() => kinds.stream;
}
