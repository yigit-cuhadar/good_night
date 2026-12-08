import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_soundscape/forge_soundscape.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/soundscape/data/drift_night_plays_repository.dart';
import 'package:good_night/features/soundscape/data/drift_saved_sounds_repository.dart';
import 'package:good_night/features/soundscape/data/engine_soundscape_player.dart';
import 'package:good_night/features/soundscape/data/sound_manifest.dart';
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

SoundManifest _shipped() =>
    SoundManifest((asset) => File(asset).readAsString());

void main() {
  setUpAll(
    () =>
        registerFallbackValue(MixLayer(LoopLayer('x', takes: const ['x']), 0)),
  );

  group('the shipped manifest', () {
    late SoundLibrary library;

    setUpAll(() async {
      library = (await _shipped().library()).valueOrNull!;
    });

    test('has the v1 layers and themes (Feature notes › Soundscapes)', () {
      expect(library.layers.map((l) => l.id), [
        'light_rain',
        'heavy_rain',
        'wind',
        'thunder',
        'fireplace',
        'ocean',
        'stream',
        'night_forest',
        'owl',
        'fan',
        'white_noise',
        'pink_noise',
        'brown_noise',
        'soft_piano',
        'ambient_pad',
        'kalimba',
      ]);
      expect(library.themes.map((t) => t.name), [
        'Night garden',
        'Rainy cabin',
        'Storm',
        'Fireside',
        'Forest night',
        'Ocean',
        'Noise',
      ]);
    });

    test('Night garden is ambient pad, light rain and night forest', () {
      expect(library.defaultTheme.layers.map((l) => l.id), [
        'ambient_pad',
        'light_rain',
        'night_forest',
      ]);
    });

    test(
      'every file exists, loops are OGG or FLAC, thunder has twelve',
      () async {
        final json = jsonDecode(
          await File(SoundManifest.asset).readAsString(),
        ) as Map<String, dynamic>;
        for (final layer
            in (json['layers'] as List).cast<Map<String, dynamic>>()) {
          final files = ((layer['takes'] ?? layer['shots']) as List)
              .cast<String>();
          for (final file in files) {
            expect(File(file).existsSync(), isTrue, reason: file);
            expect(file, matches(RegExp(r'\.(ogg|flac)$')));
          }
          if (layer['id'] == 'thunder') {
            expect(files.length, greaterThanOrEqualTo(12));
          }
        }
      },
    );

    test('every theme offers six others, none in its ring', () {
      for (final theme in library.themes) {
        expect(theme.others, hasLength(6), reason: theme.id);
        expect(
          theme.others.where((id) => theme.mix.has(id)),
          isEmpty,
          reason: theme.id,
        );
      }
    });

    test('gives the engine loops and scatter layers', () async {
      final layers = await _shipped().layers(
        const SoundMix(
          theme: 'storm',
          layers: [(id: 'thunder', volume: .6), (id: 'wind', volume: .5)],
        ),
      );
      expect(layers[0].layer, isA<ScatterLayer>());
      expect(
        (layers[0].layer as ScatterLayer).minGap,
        const Duration(seconds: 20),
      );
      expect(layers[1].layer, isA<LoopLayer>());
      expect(layers.map((l) => l.volume), [.6, .5]);
    });
  });

  test('a manifest with an unknown layer in a theme does not load', () async {
    final manifest = SoundManifest(
      (_) async => jsonEncode({
        'layers': [
          {
            'id': 'rain',
            'name': 'Rain',
            'takes': ['a.flac'],
          },
        ],
        'themes': [
          {
            'id': 't',
            'name': 'T',
            'layers': {'snow': 1},
            'others': <String>[],
          },
        ],
      }),
    );
    expect((await manifest.library()).isOk, isFalse);
  });

  test('a manifest that failed to read is read again', () async {
    var reads = 0;
    final manifest = SoundManifest((_) async {
      if (reads++ == 0) throw const FileSystemException('busy');
      return File(SoundManifest.asset).readAsString();
    });
    expect((await manifest.library()).isOk, isFalse);
    expect((await manifest.library()).isOk, isTrue);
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
      layers: [(id: 'thunder', volume: .6), (id: 'wind', volume: .25)],
    );

    test('nothing saved: no mix and 45 minutes', () async {
      expect((await repository.saved()).valueOrNull, (
        mix: null,
        timer: defaultSoundTimer,
      ));
    });

    test('keeps the mix and the timer apart', () async {
      await repository.saveMix(mix);
      await repository.saveTimer(null);
      expect((await repository.saved()).valueOrNull, (mix: mix, timer: null));
      await repository.saveTimer(const Duration(minutes: 15));
      expect((await repository.saved()).valueOrNull, (
        mix: mix,
        timer: const Duration(minutes: 15),
      ));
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
      layers: [(id: 'thunder', volume: .6), (id: 'wind', volume: .5)],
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
      player = EngineSoundscapePlayer(engine, _shipped());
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
        mix: [layer('thunder', .6), layer('wind', .5)],
      );
      const next = SoundMix(
        theme: 'storm',
        layers: [(id: 'thunder', volume: .3), (id: 'owl', volume: .5)],
      );
      expect((await player.change(next)).isOk, isTrue);
      verify(() => engine.remove('wind')).called(1);
      verify(() => engine.setVolume('thunder', .3)).called(1);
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
