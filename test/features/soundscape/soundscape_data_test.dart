import 'dart:async';
import 'dart:convert';

import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_remote_assets/forge_remote_assets.dart';
import 'package:forge_soundscape/forge_soundscape.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/soundscape/data/drift_night_plays_repository.dart';
import 'package:good_night/features/soundscape/data/drift_saved_sounds_repository.dart';
import 'package:good_night/features/soundscape/data/drift_settled_catalog.dart';
import 'package:good_night/features/soundscape/data/engine_soundscape_player.dart';
import 'package:good_night/features/soundscape/data/catalog_sound_library.dart';
import 'package:good_night/features/soundscape/data/soundscape_audio_session.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:mocktail/mocktail.dart';

class _MockEngine extends Mock implements SoundscapeEngine {}

class _MockCapture extends Mock implements NightCaptureRepository {}

class _FakeAudio implements PlaybackAudio {
  final calls = <String>[];

  @override
  Future<void> take() async => calls.add('take');

  @override
  Future<void> giveUp() async => calls.add('giveUp');
}

Map<String, Object> _file(String path) => {
  'path': path,
  'bytes': 100,
  'sha256': 'a' * 64,
};

final _catalogJson = {
  'version': 1,
  'main': 'night_garden',
  'layers': [
    {
      'id': 'garden_pad',
      'name': 'Garden pad',
      'kind': 'loop',
      'files': [_file('sounds/garden_pad/garden_pad_1.ogg')],
    },
    {
      'id': 'owl',
      'name': 'Owl',
      'kind': 'scatter',
      'minGapSeconds': 20,
      'maxGapSeconds': 45.5,
      'files': [_file('sounds/owl/owl_1.ogg'), _file('sounds/owl/owl_2.ogg')],
    },
    {
      'id': 'roof_rain',
      'name': 'Roof rain',
      'kind': 'loop',
      'files': [_file('sounds/roof_rain/roof_rain_1.ogg')],
    },
  ],
  'themes': [
    {
      'id': 'night_garden',
      'name': 'Night garden',
      'layers': {'garden_pad': .8},
      'inactive': ['owl', 'next_month'],
    },
    {
      'id': 'snowfall',
      'name': 'Snowfall',
      'layers': {'roof_rain': .5},
      'others': ['garden_pad'],
      'scene': _file('sounds/scenes/snowfall.png'),
    },
  ],
};

class _FakeSettled implements SettledCatalog {
  String? text;

  @override
  Future<String?> read() async => text;

  @override
  Future<void> write(String text) async => this.text = text;
}

/// The device's copies: an asset is on the device once [landed].
class _FakeAssets implements RemoteAssetRepository {
  Result<String> text = Ok(jsonEncode(_catalogJson));
  final landed = <String>{};
  final pruned = <Set<RemoteAsset>>[];
  final ensured = <List<RemoteAsset>>[];
  var reads = 0;

  @override
  Future<Result<String>> catalog(String path) async {
    reads++;
    return text;
  }

  @override
  Future<Result<String?>> localPath(RemoteAsset asset) async =>
      Ok(landed.contains(asset.path) ? '/support/${asset.path}' : null);

  /// [ensure] fails at once, as offline.
  var offline = false;

  /// [ensure] lands no byte and never ends.
  var hang = false;
  var cancelled = 0;

  @override
  Stream<AssetProgress> ensure(List<RemoteAsset> assets) {
    ensured.add(assets);
    if (hang) {
      return StreamController<AssetProgress>(onCancel: () => cancelled++)
          .stream;
    }
    if (offline) return Stream.error(const NetworkFailure('offline'));
    return _land(assets);
  }

  Stream<AssetProgress> _land(List<RemoteAsset> assets) async* {
    final total = assets.fold(0, (sum, a) => sum + a.bytes);
    yield AssetProgress(
      bytesDone: total ~/ 2,
      bytesTotal: total,
      filesDone: 0,
      filesTotal: assets.length,
    );
    landed.addAll(assets.map((a) => a.path));
    yield AssetProgress(
      bytesDone: total,
      bytesTotal: total,
      filesDone: assets.length,
      filesTotal: assets.length,
    );
  }

  @override
  Future<Result<void>> prune(Set<RemoteAsset> keep) async {
    pruned.add(keep);
    return const Ok(null);
  }
}

/// Never answers the catalog.
class _SlowCatalog extends _FakeAssets {
  _SlowCatalog(_FakeAssets _);

  @override
  Future<Result<String>> catalog(String path) =>
      Completer<Result<String>>().future;
}

void main() {
  setUpAll(
    () =>
        registerFallbackValue(MixLayer(LoopLayer('x', takes: const ['x']), 0)),
  );

  group('CatalogSoundLibrary', () {
    late _FakeAssets assets;
    late _FakeSettled settled;
    late CatalogSoundLibrary library;

    setUp(() {
      assets = _FakeAssets();
      settled = _FakeSettled();
      library = CatalogSoundLibrary(assets, settled);
    });

    test('reads the layers, themes, inactive layers and main theme', () async {
      // An inactive layer not published yet is left out.
      final read = (await library.library()).valueOrNull!;
      expect(read.layers.map((l) => l.id), ['garden_pad', 'owl', 'roof_rain']);
      expect(read.defaultTheme.id, 'night_garden');
      expect(read.defaultTheme.layers, [(id: 'garden_pad', volume: .8)]);
      expect(read.defaultTheme.inactive, ['owl']);
      expect(read.defaultTheme.hasScene, isFalse);
      final snowfall = read.theme('snowfall')!;
      // `others` is no longer read; no `inactive` is none.
      expect(snowfall.inactive, isEmpty);
      expect(snowfall.hasScene, isTrue);
    });

    test('reads the catalog once a run and prunes to it once', () async {
      await library.library();
      await library.onDevice();
      await pumpEventQueue();
      expect(assets.reads, 1);
      expect(assets.pruned.single.map((a) => a.path), {
        'sounds/garden_pad/garden_pad_1.ogg',
        'sounds/owl/owl_1.ogg',
        'sounds/owl/owl_2.ogg',
        'sounds/roof_rain/roof_rain_1.ogg',
        'sounds/scenes/snowfall.png',
      });
    });

    test('a catalog that failed is read again, and prunes nothing', () async {
      assets.text = const Err(NetworkFailure());
      expect((await library.library()).failureOrNull, isA<NetworkFailure>());
      assets.text = Ok(jsonEncode(_catalogJson));
      expect((await library.library()).isOk, isTrue);
      await pumpEventQueue();
      expect(assets.reads, 2);
      expect(assets.pruned, hasLength(1));
    });

    test('a theme naming an unknown layer does not load', () async {
      final json = jsonDecode(jsonEncode(_catalogJson)) as Map;
      (json['themes'] as List)[0]['layers'] = {'snow': 1};
      assets.text = Ok(jsonEncode(json));
      expect((await library.library()).isOk, isFalse);
      expect(assets.pruned, isEmpty);
    });

    test('a catalog without its main theme does not load', () async {
      assets.text = Ok(jsonEncode({..._catalogJson, 'main': 'gone'}));
      expect((await library.library()).isOk, isFalse);
    });

    test('a layer is on the device once all its files are', () async {
      assets.landed.add('sounds/owl/owl_1.ogg');
      expect((await library.onDevice()).valueOrNull, const SoundFiles());
      assets.landed.addAll([
        'sounds/owl/owl_2.ogg',
        'sounds/scenes/snowfall.png',
      ]);
      expect(
        (await library.onDevice()).valueOrNull,
        const SoundFiles(layers: {'owl'}, scenes: {'snowfall'}),
      );
    });

    test('downloads the files asked for, as a share of the bytes', () async {
      final seen = await library
          .download(const SoundFiles(layers: {'owl'}, scenes: {'snowfall'}))
          .toList();
      expect(seen, [.5, 1.0]);
      expect(assets.ensured.single.map((a) => a.path), [
        'sounds/owl/owl_1.ogg',
        'sounds/owl/owl_2.ogg',
        'sounds/scenes/snowfall.png',
      ]);
    });

    test('a download of a layer it does not have fails', () async {
      expect(
        library.download(const SoundFiles(layers: {'snow'})).toList(),
        throwsA(isA<NotFoundFailure>()),
      );
    });

    test("a theme's picture once downloaded", () async {
      expect((await library.scenePicture('snowfall')).valueOrNull, isNull);
      expect((await library.scenePicture('night_garden')).valueOrNull, isNull);
      assets.landed.add('sounds/scenes/snowfall.png');
      expect(
        (await library.scenePicture('snowfall')).valueOrNull,
        '/support/sounds/scenes/snowfall.png',
      );
    });

    test('gives the engine loops and scatter layers from the device', () async {
      assets.landed.addAll([
        'sounds/garden_pad/garden_pad_1.ogg',
        'sounds/owl/owl_1.ogg',
        'sounds/owl/owl_2.ogg',
      ]);
      final layers = await library.layers(
        const SoundMix(
          theme: 'night_garden',
          layers: [(id: 'owl', volume: .6), (id: 'garden_pad', volume: .5)],
        ),
      );
      final owl = layers[0].layer as ScatterLayer;
      expect(owl.shots, [
        '/support/sounds/owl/owl_1.ogg',
        '/support/sounds/owl/owl_2.ogg',
      ]);
      expect(owl.minGap, const Duration(seconds: 20));
      expect(owl.maxGap, const Duration(milliseconds: 45500));
      expect(layers[1].layer, isA<LoopLayer>());
      expect(layers.map((l) => l.volume), [.6, .5]);
    });

    test('leaves out a layer of an unknown kind or a bad entry, and the '
        'themes needing it', () async {
      final json = jsonDecode(jsonEncode(_catalogJson)) as Map;
      (json['layers'] as List)
        ..[2]['kind'] = 'granular'
        ..add({'id': 'broken'})
        ..add('not a layer');
      (json['themes'] as List).add({'id': 'bad'});
      assets.text = Ok(jsonEncode(json));
      final read = (await library.library()).valueOrNull!;
      expect(read.layers.map((l) => l.id), ['garden_pad', 'owl']);
      // Snowfall's ring needs roof_rain.
      expect(read.themes.map((t) => t.id), ['night_garden']);
    });

    test('a download fails once no byte has landed for the stall', () {
      fakeAsync((async) {
        assets.hang = true;
        library = CatalogSoundLibrary(
          assets,
          settled,
          stall: const Duration(seconds: 20),
        );
        Object? failed;
        library
            .download(const SoundFiles(layers: {'owl'}))
            .listen(null, onError: (Object e) => failed = e);
        async.elapse(const Duration(seconds: 19));
        expect(failed, isNull);
        async.elapse(const Duration(seconds: 2));
        expect(failed, isA<NetworkFailure>());
        expect(assets.cancelled, 1);
      });
    });

    test('a download cancelled cancels its files', () async {
      assets.hang = true;
      final download = library
          .download(const SoundFiles(layers: {'owl'}))
          .listen(null);
      await pumpEventQueue();
      await download.cancel();
      expect(assets.cancelled, 1);
    });

    test('a catalog that does not come within the stall fails', () {
      fakeAsync((async) {
        final never = _FakeAssets();
        library = CatalogSoundLibrary(
          _SlowCatalog(never),
          settled,
          stall: const Duration(seconds: 20),
        );
        Result<SoundLibrary>? read;
        library.library().then((r) => read = r);
        async.elapse(const Duration(seconds: 21));
        expect(read?.failureOrNull, isA<NetworkFailure>());
      });
    });

    group('a newer catalog', () {
      // The catalog the device settled on, and a newer one moving roof_rain
      // to a new file, as a refresh behind the last run kept it.
      final newer = jsonDecode(jsonEncode(_catalogJson)) as Map;
      (newer['layers'] as List)[2]['files'] = [
        _file('sounds/roof_rain/roof_rain_2.ogg'),
      ];

      setUp(() {
        settled.text = jsonEncode(_catalogJson);
        assets
          ..text = Ok(jsonEncode(newer))
          ..landed.add('sounds/roof_rain/roof_rain_1.ogg');
      });

      test('offline after the update, the saved mix still plays from the '
          'settled one and nothing is pruned', () async {
        assets.offline = true;
        final layers = await library.layers(
          const SoundMix(
            theme: 'snowfall',
            layers: [(id: 'roof_rain', volume: .5)],
          ),
        );
        expect((layers.single.layer as LoopLayer).takes, [
          '/support/sounds/roof_rain/roof_rain_1.ogg',
        ]);
        expect((await library.update()).valueOrNull, isNotNull);
        final settling = await library.settle(
          const SoundFiles(layers: {'roof_rain'}),
        );
        expect(settling.failureOrNull, isA<NetworkFailure>());
        await pumpEventQueue();
        expect(assets.pruned, isEmpty);
        expect(settled.text, jsonEncode(_catalogJson));
      });

      test('settles once the files land, pruning only what neither '
          'catalog names', () async {
        expect(
          (await library.settle(const SoundFiles(layers: {'roof_rain'}))).isOk,
          isTrue,
        );
        expect(assets.ensured.single.map((a) => a.path), [
          'sounds/roof_rain/roof_rain_2.ogg',
        ]);
        expect(settled.text, jsonEncode(newer));
        expect(
          assets.pruned.single.map((a) => a.path),
          containsAll([
            'sounds/roof_rain/roof_rain_1.ogg',
            'sounds/roof_rain/roof_rain_2.ogg',
          ]),
        );
        // The next run plays the newer one, and prunes to it.
        final next = CatalogSoundLibrary(assets, settled);
        expect((await next.update()).valueOrNull, isNull);
        await next.library();
        await pumpEventQueue();
        expect(
          assets.pruned.last.map((a) => a.path),
          isNot(contains('sounds/roof_rain/roof_rain_1.ogg')),
        );
      });
    });

    test('a layer not on the device is not found', () async {
      expect(
        library.layers(
          const SoundMix(
            theme: 'night_garden',
            layers: [(id: 'garden_pad', volume: .5)],
          ),
        ),
        throwsA(isA<NotFoundFailure>()),
      );
    });
  });

  test('DriftNightPlaysRepository keeps open and closed spans', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final repository = DriftNightPlaysRepository(db);
    expect((await repository.get()).valueOrNull, isNull);
    final from = DateTime.utc(2026, 12, 7, 23);
    await repository.save((
      log: 'night-a.jsonl',
      spans: [
        (from: from, to: from.add(const Duration(minutes: 45))),
        (from: from.add(const Duration(hours: 2)), to: null),
      ],
    ));
    final read = (await repository.get()).valueOrNull!;
    expect(read.log, 'night-a.jsonl');
    expect(read.spans, <({DateTime from, DateTime? to})>[
      (from: from, to: from.add(const Duration(minutes: 45))),
      (from: from.add(const Duration(hours: 2)), to: null),
    ]);
  });

  group('DriftSavedSoundsRepository', () {
    late AppDatabase db;
    late DriftSavedSoundsRepository repository;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      repository = DriftSavedSoundsRepository(db);
    });

    tearDown(() => db.close());

    const mix = SoundMix(
      theme: 'storm',
      layers: [
        (id: 'near_thunder', volume: .6),
        (id: 'gale_wind', volume: .25),
      ],
    );
    const mine = SoundMix(
      theme: 'storm',
      layers: [(id: 'near_thunder', volume: .6), (id: 'owl', volume: .5)],
    );

    test('nothing saved: no mix and 45 minutes', () async {
      expect((await repository.saved()).valueOrNull, (
        mix: null,
        myMix: null,
        timer: defaultSoundTimer,
      ));
    });

    test('keeps the mix and the timer apart', () async {
      await repository.saveMix(mix, mine: false);
      await repository.saveTimer(null);
      expect((await repository.saved()).valueOrNull, (
        mix: mix,
        myMix: null,
        timer: null,
      ));
      await repository.saveTimer(const Duration(minutes: 15));
      expect((await repository.saved()).valueOrNull, (
        mix: mix,
        myMix: null,
        timer: const Duration(minutes: 15),
      ));
    });

    test('keeps My mix while a theme is saved over it', () async {
      await repository.saveMix(mine, mine: true);
      await repository.saveMix(mix, mine: false);
      expect((await repository.saved()).valueOrNull, (
        mix: mix,
        myMix: mine,
        timer: defaultSoundTimer,
      ));
    });

    test('My mix saved as it changes leaves the mix to open on', () async {
      await repository.saveMix(mix, mine: false);
      await repository.saveMyMix(mine);
      expect((await repository.saved()).valueOrNull, (
        mix: mix,
        myMix: mine,
        timer: defaultSoundTimer,
      ));
    });

    test('DriftSettledCatalog keeps the text on the device', () async {
      final settled = DriftSettledCatalog(db);
      expect(await settled.read(), isNull);
      await settled.write('{"main":"a"}');
      await settled.write('{"main":"b"}');
      expect(await settled.read(), '{"main":"b"}');
    });

    test('an unreadable row fails', () async {
      await db
          .into(db.settings)
          .insert(
            SettingsCompanion.insert(
              key: DriftSavedSoundsRepository.key,
              value: 'x',
            ),
          );
      expect((await repository.saved()).isOk, isFalse);
    });
  });

  group('EngineSoundscapePlayer', () {
    late _MockEngine engine;
    late StreamController<SoundscapeState> states;
    late SoundscapeState state;
    late EngineSoundscapePlayer player;

    MixLayer layer(String id, double volume) =>
        MixLayer(LoopLayer(id, takes: const ['x']), volume);

    const storm = SoundMix(
      theme: 'storm',
      layers: [(id: 'near_thunder', volume: .6), (id: 'gale_wind', volume: .5)],
    );

    setUp(() {
      engine = _MockEngine();
      states = StreamController.broadcast();
      state = const SoundscapeState();
      when(() => engine.states).thenAnswer((_) => states.stream);
      when(() => engine.state).thenAnswer((_) => state);
      when(() => engine.setTimer(any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => engine.play(any())).thenAnswer((i) async {
        state = SoundscapeState(
          status: SoundscapeStatus.playing,
          mix: i.positionalArguments.first as List<MixLayer>,
        );
        return const Ok(null);
      });
      when(() => engine.add(any())).thenAnswer((_) async => const Ok(null));
      when(() => engine.remove(any())).thenAnswer((_) async => const Ok(null));
      when(() => engine.setVolume(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      final assets = _FakeAssets()
        ..text = Ok(
          jsonEncode({
            'main': 'storm',
            'layers': [
              for (final id in ['near_thunder', 'gale_wind', 'owl'])
                {
                  'id': id,
                  'name': id,
                  'kind': 'loop',
                  'files': [_file('sounds/$id/1.ogg')],
                },
            ],
            'themes': [
              {
                'id': 'storm',
                'name': 'Storm',
                'layers': {'near_thunder': .6, 'gale_wind': .5},
              },
            ],
          }),
        );
      assets.landed.addAll([
        for (final id in ['near_thunder', 'gale_wind', 'owl'])
          'sounds/$id/1.ogg',
      ]);
      player = EngineSoundscapePlayer(
        engine,
        CatalogSoundLibrary(assets, _FakeSettled()),
      );
    });

    test('plays the mix with its timer, and tells its theme', () async {
      expect((await player.play(storm, null)).isOk, isTrue);
      verifyInOrder([() => engine.setTimer(null), () => engine.play(any())]);
      expect(player.playback.playing, isTrue);
      expect(player.playback.mix, storm);
    });

    test('a mix with an unknown layer plays nothing', () async {
      final result = await player.play(
        const SoundMix(theme: 'storm', layers: [(id: 'snow', volume: 1)]),
        null,
      );
      expect(result.failureOrNull, isA<NotFoundFailure>());
      verifyNever(() => engine.play(any()));
    });

    test('changes a playing mix layer by layer', () async {
      await player.play(storm, null);
      state = SoundscapeState(
        status: SoundscapeStatus.playing,
        mix: [layer('near_thunder', .6), layer('gale_wind', .5)],
      );
      const next = SoundMix(
        theme: 'storm',
        layers: [(id: 'near_thunder', volume: .3), (id: 'owl', volume: .5)],
      );
      expect((await player.change(next)).isOk, isTrue);
      verify(() => engine.remove('gale_wind')).called(1);
      verify(() => engine.setVolume('near_thunder', .3)).called(1);
      verify(() => engine.add(any())).called(1);
      verify(() => engine.play(any())).called(1);
      expect(player.playback.mix, next);
    });

    test('a change while stopped plays nothing', () async {
      expect((await player.change(storm)).isOk, isTrue);
      verifyNever(() => engine.add(any()));
      verifyNever(() => engine.play(any()));
    });

    test("follows the engine's state", () async {
      final seen = <SoundPlaybackStatus>[];
      player.playbacks.listen((p) => seen.add(p.status));
      states
        ..add(const SoundscapeState(status: SoundscapeStatus.playing))
        ..add(const SoundscapeState(status: SoundscapeStatus.fadingOut))
        ..add(const SoundscapeState());
      await pumpEventQueue();
      expect(seen, [
        SoundPlaybackStatus.playing,
        SoundPlaybackStatus.fadingOut,
        SoundPlaybackStatus.stopped,
      ]);
    });
  });

  group('SoundscapeAudioSession', () {
    late _FakeAudio audio;
    late _MockCapture capture;

    void night({required bool running}) =>
        when(() => capture.session())
            .thenAnswer((_) async => Ok(CaptureSession(running: running)));

    setUp(() {
      audio = _FakeAudio();
      capture = _MockCapture();
      night(running: false);
    });

    test('takes the session and gives it up', () async {
      final session = SoundscapeAudioSession(audio, capture);
      await session.activate();
      await session.deactivate();
      expect(audio.calls, ['take', 'giveUp']);
    });

    test('leaves the session alone while a night records', () async {
      final session = SoundscapeAudioSession(audio, capture);
      await session.activate();
      night(running: true);
      await session.deactivate();
      expect(audio.calls, ['take']);
    });

    test('leaves it alone when the night session cannot be read', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      final session = SoundscapeAudioSession(audio, capture);
      await session.activate();
      await session.deactivate();
      expect(audio.calls, isEmpty);
    });
  });
}
