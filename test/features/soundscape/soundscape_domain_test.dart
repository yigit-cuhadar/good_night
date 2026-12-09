import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/soundscape/presentation/night_sounds_hold.dart';
import 'package:mocktail/mocktail.dart';

import 'package:good_night/features/training/domain/training_entities.dart';

import 'fakes.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

void main() {
  group('SoundMix', () {
    final mix = nightGarden.mix;

    test('adds a layer at half volume, once', () {
      final added = mix.adding('owl');
      expect(added.layers.last, const SoundMixLayer(id: 'owl', volume: .5));
      expect(added.adding('owl'), added);
    });

    test('holds at most maxLayers layers', () {
      var full = const SoundMix(theme: 'noise', layers: []);
      for (var i = 0; i < SoundMix.maxLayers; i++) {
        full = full.adding('layer_$i');
      }
      expect(full.adding('one_more'), full);
    });

    test('removes a layer, keeping the theme', () {
      expect(mix.removing('crickets').layers, [
        const SoundMixLayer(id: 'garden_pad', volume: .8),
      ]);
      expect(mix.removing('crickets').theme, 'night_garden');
    });

    test('holds a volume between a tenth and full', () {
      expect(mix.withVolume('crickets', 0).layers.last.volume, .1);
      expect(mix.withVolume('crickets', 2).layers.last.volume, 1);
      expect(mix.withVolume('crickets', .7).layers.last.volume, .7);
    });

    test('a theme and an added layer play at the default frequency', () {
      expect(
        mix.adding('owl').layers.map((l) => l.frequency),
        everyElement(SoundMix.defaultFrequency),
      );
    });

    test('holds a frequency between 1 and 5, keeping the volume', () {
      final owl = mix.adding('owl');
      expect(owl.withFrequency('owl', 0).layers.last.frequency, 1);
      expect(owl.withFrequency('owl', 9).layers.last.frequency, 5);
      expect(
        owl.withFrequency('owl', 4).layers.last,
        const SoundMixLayer(id: 'owl', volume: .5, frequency: 4),
      );
      expect(
        owl.withFrequency('owl', 2).withVolume('owl', .7).layers.last,
        const SoundMixLayer(id: 'owl', volume: .7, frequency: 2),
      );
    });

    test('a frequency scales the gaps, 2.5 apart at 1 to 0.4 at 5', () {
      double scale(int frequency) =>
          SoundMixLayer(id: 'owl', volume: 1, frequency: frequency).gapScale;
      expect(scale(1), closeTo(2.5, 1e-9));
      expect(scale(2), closeTo(1.581, 1e-3));
      expect(scale(3), 1);
      expect(scale(4), closeTo(.632, 1e-3));
      expect(scale(5), closeTo(.4, 1e-9));
    });
  });

  group('SoundLibrary', () {
    test("a mix naming a layer it no longer has is its theme's", () {
      const mix = SoundMix(
        theme: 'storm',
        layers: [
          SoundMixLayer(id: 'snow', volume: 1),
          SoundMixLayer(id: 'heavy_rain', volume: .3),
        ],
      );
      expect(testLibrary.known(mix), storm.mix);
    });

    test('a mix of a theme it no longer has is the main theme', () {
      const mix = SoundMix(
        theme: 'gone',
        layers: [SoundMixLayer(id: 'owl', volume: .3)],
      );
      expect(testLibrary.known(mix), nightGarden.mix);
    });

    test('keeps a known mix, another theme\'s layers included', () {
      const mix = SoundMix(
        theme: 'storm',
        layers: [
          SoundMixLayer(id: 'near_thunder', volume: .6),
          SoundMixLayer(id: 'owl', volume: .3),
        ],
      );
      expect(testLibrary.known(mix), mix);
    });

    test('a mix with a layer of another theme is custom (My mix)', () {
      expect(testLibrary.isCustom(storm.mix), isFalse);
      expect(testLibrary.isCustom(storm.mix.adding('heavy_rain')), isFalse);
      expect(testLibrary.isCustom(storm.mix.adding('owl')), isTrue);
    });

    test("a theme's files are its ring's layers and its scene", () {
      expect(
        testLibrary.themeFiles('night_garden'),
        const SoundFiles(layers: {'garden_pad', 'crickets'}),
      );
      expect(
        testLibrary.themeFiles('snowfall'),
        const SoundFiles(layers: {'soft_snow'}, scenes: {'snowfall'}),
      );
      expect(testLibrary.themeFiles('gone'), const SoundFiles());
    });

    test('a theme owns its ring and its inactive layers', () {
      expect(nightGarden.own, ['garden_pad', 'crickets', 'owl']);
      expect(nightGarden.owns('owl'), isTrue);
      expect(nightGarden.owns('heavy_rain'), isFalse);
    });
  });

  test('SoundFiles', () {
    const a = SoundFiles(layers: {'x', 'y'}, scenes: {'t'});
    const b = SoundFiles(layers: {'y'});
    expect(a.hasAll(b), isTrue);
    expect(b.hasAll(a), isFalse);
    expect(a.without(b), const SoundFiles(layers: {'x'}, scenes: {'t'}));
    expect(b.and(const SoundFiles(scenes: {'t'})).scenes, {'t'});
    expect(const SoundFiles().isEmpty, isTrue);
  });

  group('GetSavedSounds', () {
    late FakeLibrary sounds;
    late FakeSaved saved;

    setUp(() {
      sounds = FakeLibrary();
      saved = FakeSaved();
    });

    test('the main theme and 45 minutes before anything is saved', () async {
      final result = (await GetSavedSounds(sounds, saved)()).valueOrNull!;
      expect(result.mix, nightGarden.mix);
      expect(result.myMix, isNull);
      expect(result.timer, defaultSoundTimer);
      expect(result.library, testLibrary);
    });

    test('the saved mix, My mix and timer', () async {
      const mix = SoundMix(
        theme: 'storm',
        layers: [SoundMixLayer(id: 'heavy_rain', volume: .3)],
      );
      final mine = storm.mix.adding('owl');
      saved.result = Ok((mix: mix, myMix: mine, timer: null));
      final result = (await GetSavedSounds(sounds, saved)()).valueOrNull!;
      expect(result.mix, mix);
      expect(result.myMix, mine);
      expect(result.timer, isNull);
    });

    test('a My mix the library no longer makes custom is dropped', () async {
      const gone = SoundMix(
        theme: 'storm',
        layers: [
          SoundMixLayer(id: 'near_thunder', volume: .6),
          SoundMixLayer(id: 'snow', volume: .5),
        ],
      );
      saved.result = const Ok((mix: null, myMix: gone, timer: null));
      final result = (await GetSavedSounds(sounds, saved)()).valueOrNull!;
      expect(result.myMix, isNull);
    });

    test('an unreadable save is the defaults', () async {
      saved.result = const Err(UnknownFailure('x'));
      final result = (await GetSavedSounds(sounds, saved)()).valueOrNull!;
      expect(result.mix, nightGarden.mix);
    });

    test('fails without the library', () async {
      sounds.result = const Err(UnknownFailure('x'));
      expect((await GetSavedSounds(sounds, saved)()).isOk, isFalse);
    });
  });

  test('SaveMix keeps a custom mix as My mix too', () async {
    final saved = FakeSaved();
    final save = SaveMix(FakeLibrary(), saved);
    await save(storm.mix);
    await save(storm.mix.adding('owl'));
    expect(saved.mine, [false, true]);
  });

  group('PlaySounds', () {
    late FakeLibrary sounds;
    late FakePlayer player;

    setUp(() {
      sounds = FakeLibrary();
      player = FakePlayer();
    });

    test('plays a mix on the device at once', () async {
      expect(
        (await PlaySounds(sounds, player)((mix: storm.mix, timer: null))).isOk,
        isTrue,
      );
      expect(sounds.downloads, isEmpty);
      expect(player.played, [(mix: storm.mix, timer: null)]);
    });

    test('downloads the missing layers first, then plays', () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'garden_pad'});
      final played = PlaySounds(sounds, player)((
        mix: nightGarden.mix,
        timer: null,
      ));
      await pumpEventQueue();
      expect(
        sounds.downloads.single.files,
        const SoundFiles(layers: {'crickets'}),
      );
      expect(player.played, isEmpty);
      await sounds.land();
      expect((await played).isOk, isTrue);
      expect(player.played, hasLength(1));
    });

    test('a failed download plays nothing', () async {
      sounds.onDeviceFiles = const SoundFiles();
      final played = PlaySounds(sounds, player)((mix: storm.mix, timer: null));
      await pumpEventQueue();
      await sounds.fail();
      expect((await played).failureOrNull, isA<NetworkFailure>());
      expect(player.played, isEmpty);
    });
  });

  group('UpdateSoundLibrary', () {
    test('nothing to do without a newer catalog', () async {
      final sounds = FakeLibrary();
      expect((await UpdateSoundLibrary(sounds, FakeSaved())()).isOk, isTrue);
      expect(sounds.settled, isEmpty);
    });

    test('settles on the main theme, the saved mix and My mix as the newer '
        'library knows them', () async {
      final sounds = FakeLibrary()..next = const Ok(testLibrary);
      final saved = FakeSaved()
        ..result = const Ok((
          mix: SoundMix(
            theme: 'snowfall',
            layers: [SoundMixLayer(id: 'soft_snow', volume: .7)],
          ),
          // Gone from the newer library: its theme's mix instead.
          myMix: SoundMix(
            theme: 'storm',
            layers: [SoundMixLayer(id: 'hail', volume: .5)],
          ),
          timer: null,
        ));
      await UpdateSoundLibrary(sounds, saved)();
      expect(
        sounds.settled.single,
        const SoundFiles(
          layers: {'garden_pad', 'crickets', 'soft_snow', 'near_thunder'},
          scenes: {'snowfall'},
        ),
      );
    });
  });

  group('WatchConnectionBack', () {
    test(
      'counts a move from none to one, from the connection at the start',
      () async {
        final network = FakeNetwork()..now = NetworkKind.none;
        final seen = <void>[];
        final watching = WatchConnectionBack(network)().listen(seen.add);
        await pumpEventQueue();
        network.kinds.add(NetworkKind.unmetered);
        await pumpEventQueue();
        expect(seen, hasLength(1));
        network.kinds
          ..add(NetworkKind.unmetered)
          ..add(NetworkKind.cellular);
        await pumpEventQueue();
        expect(seen, hasLength(1));
        await watching.cancel();
      },
    );

    test('online at the start, being told so is not a move', () async {
      final network = FakeNetwork()..now = NetworkKind.unmetered;
      final seen = <void>[];
      final watching = WatchConnectionBack(network)().listen(seen.add);
      await pumpEventQueue();
      network.kinds.add(NetworkKind.unmetered);
      await pumpEventQueue();
      expect(seen, isEmpty);
      network.kinds
        ..add(NetworkKind.none)
        ..add(NetworkKind.cellular);
      await pumpEventQueue();
      expect(seen, hasLength(1));
      await watching.cancel();
    });
  });

  group('PrepareMainTheme', () {
    late FakeLibrary sounds;

    setUp(() => sounds = FakeLibrary());

    test('closes at once when the main theme is on the device', () async {
      expect(await PrepareMainTheme(sounds)().toList(), isEmpty);
      expect(sounds.downloads, isEmpty);
    });

    test("downloads only the main theme's missing files", () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'crickets', 'owl'});
      final seen = <double>[];
      final done = PrepareMainTheme(sounds)().listen(seen.add).asFuture<void>();
      await pumpEventQueue();
      expect(
        sounds.downloads.single.files,
        const SoundFiles(layers: {'garden_pad'}),
      );
      sounds.downloads.single.progress.add(.4);
      await sounds.land();
      await done;
      expect(seen, [0, .4, 1]);
    });

    test('a catalog that cannot be read is its error', () async {
      sounds.result = const Err(NetworkFailure());
      expect(
        PrepareMainTheme(sounds)().toList(),
        throwsA(isA<NetworkFailure>()),
      );
    });
  });

  test('SetSoundTimer keeps it and applies it, even unsaved', () async {
    final player = FakePlayer();
    final saved = FakeSaved()..saveResult = const Err(UnknownFailure('x'));
    expect((await SetSoundTimer(player, saved)(null)).isOk, isTrue);
    expect(saved.timers, [null]);
    expect(player.timers, [null]);
  });

  group('HoldNightSoundsWhilePlaying', () {
    late FakePlayer player;
    late _MockCapture capture;
    late FakeNightPlays plays;
    late DateTime now;

    void night({required bool running, String log = 'night-a.jsonl'}) =>
        when(() => capture.session()).thenAnswer(
          (_) async =>
              Ok(CaptureSession(running: running, logPath: '/nights/$log')),
        );

    const playing = SoundPlayback(status: SoundPlaybackStatus.playing);

    setUp(() {
      player = FakePlayer();
      capture = _MockCapture();
      plays = FakeNightPlays();
      now = DateTime.utc(2026, 12, 7, 23);
      when(() => capture.setSoundsMuted(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      night(running: true);
    });

    HoldNightSoundsWhilePlaying hold() =>
        HoldNightSoundsWhilePlaying(player, capture, plays, now: () => now);

    test('keeps when sounds played in a night, span by span', () async {
      player.playback = playing;
      await hold()();
      now = now.add(const Duration(minutes: 5));
      await hold()();
      now = now.add(const Duration(minutes: 40));
      player.playback = const SoundPlayback();
      await hold()();
      now = now.add(const Duration(hours: 1));
      player.playback = playing;
      await hold()();
      expect(plays.kept?.log, 'night-a.jsonl');
      expect(plays.kept?.spans, <({DateTime from, DateTime? to})>[
        (
          from: DateTime.utc(2026, 12, 7, 23),
          to: DateTime.utc(2026, 12, 7, 23, 45),
        ),
        (from: DateTime.utc(2026, 12, 8, 0, 45), to: null),
      ]);
    });

    test("a new night's sounds replace the last night's", () async {
      plays.kept = (
        log: 'night-old.jsonl',
        spans: [(from: DateTime.utc(2026, 12, 6, 23), to: null)],
      );
      player.playback = playing;
      await hold()();
      expect(plays.kept?.log, 'night-a.jsonl');
      expect(plays.kept?.spans, <({DateTime from, DateTime? to})>[
        (from: now, to: null),
      ]);
    });

    test('keeps nothing without a night', () async {
      night(running: false);
      player.playback = playing;
      await hold()();
      expect(plays.kept, isNull);
    });

    test('mutes even when the plays cannot be read', () async {
      plays.failing = true;
      player.playback = playing;
      expect((await hold()()).isOk, isTrue);
      verify(() => capture.setSoundsMuted(#soundscape, true)).called(1);
    });

    test('mutes cutting while sounds play in a night', () async {
      player.playback = const SoundPlayback(
        status: SoundPlaybackStatus.fadingOut,
      );
      await hold()();
      verify(() => capture.setSoundsMuted(#soundscape, true)).called(1);
    });

    test('releases it once they have stopped', () async {
      await hold()();
      verify(() => capture.setSoundsMuted(#soundscape, false)).called(1);
      verifyNever(() => capture.session());
    });

    test('holds nothing without a night', () async {
      night(running: false);
      player.playback = const SoundPlayback(
        status: SoundPlaybackStatus.playing,
      );
      await hold()();
      verify(() => capture.setSoundsMuted(#soundscape, false)).called(1);
    });

    test('NightSoundsHold follows each start and stop', () async {
      NightSoundsHold(WatchSounds(player), hold()).start();
      player.playback = const SoundPlayback(
        status: SoundPlaybackStatus.playing,
      );
      await pumpEventQueue();
      player.playback = const SoundPlayback(
        status: SoundPlaybackStatus.fadingOut,
      );
      await pumpEventQueue();
      player.playback = const SoundPlayback();
      await pumpEventQueue();
      verifyInOrder([
        () => capture.setSoundsMuted(#soundscape, true),
        () => capture.setSoundsMuted(#soundscape, false),
      ]);
      verifyNever(() => capture.setSoundsMuted(any(), any()));
    });
  });
}
