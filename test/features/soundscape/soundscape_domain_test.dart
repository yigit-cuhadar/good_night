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

    test('a mix with a layer of another theme is custom', () {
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
    late FakeNamed named;

    setUp(() {
      sounds = FakeLibrary();
      saved = FakeSaved();
      named = FakeNamed();
    });

    Future<SoundsToPlay> get() async =>
        (await GetSavedSounds(sounds, saved, named)()).valueOrNull!;

    NamedMix mixOf(String id, SoundMix mix, int minute) => NamedMix(
      id: id,
      name: 'Mix $id',
      mix: mix,
      createdAt: DateTime.utc(2026, 12, 20, 21, minute),
    );

    test('the main theme and 45 minutes before anything is saved', () async {
      final result = await get();
      expect(result.mix, nightGarden.mix);
      expect(result.named, isNull);
      expect(result.mixes, isEmpty);
      expect(result.timer, defaultSoundTimer);
      expect(result.library, testLibrary);
    });

    test('the kept mix and timer, and the named mixes newest first', () async {
      const mix = SoundMix(
        theme: 'storm',
        layers: [SoundMixLayer(id: 'heavy_rain', volume: .3)],
      );
      final older = mixOf('a', storm.mix.adding('owl'), 1);
      final newer = mixOf('b', nightGarden.mix, 2);
      named.kept.addAll([older, newer]);
      saved.result = const Ok((mix: mix, named: null, timer: null));
      final result = await get();
      expect(result.mix, mix);
      expect(result.named, isNull);
      expect(result.mixes, [newer, older]);
      expect(result.timer, isNull);
    });

    test('opens on the named mix kept as the one open', () async {
      final mine = mixOf('a', storm.mix.adding('owl'), 1);
      named.kept.add(mine);
      saved.result = Ok((mix: storm.mix, named: 'a', timer: null));
      final result = await get();
      expect(result.mix, mine.mix);
      expect(result.named, 'a');
    });

    test('a named mix gone opens the kept mix, no named one', () async {
      saved.result = Ok((mix: storm.mix, named: 'gone', timer: null));
      final result = await get();
      expect(result.mix, storm.mix);
      expect(result.named, isNull);
    });

    test('a named mix keeps its name as the library falls it back', () async {
      named.kept.addAll([
        mixOf(
          'a',
          const SoundMix(
            theme: 'storm',
            layers: [SoundMixLayer(id: 'hail', volume: .5)],
          ),
          1,
        ),
        mixOf('b', const SoundMix(theme: 'gone', layers: []), 2),
      ]);
      final result = await get();
      expect(result.mixes.map((m) => (m.name, m.mix)), [
        ('Mix b', nightGarden.mix),
        ('Mix a', storm.mix),
      ]);
    });

    test('unreadable saves are the defaults', () async {
      saved.result = const Err(UnknownFailure('x'));
      named.failure = const Err(UnknownFailure('x'));
      final result = await get();
      expect(result.mix, nightGarden.mix);
      expect(result.mixes, isEmpty);
    });

    test('fails without the library', () async {
      sounds.result = const Err(UnknownFailure('x'));
      expect((await GetSavedSounds(sounds, saved, named)()).isOk, isFalse);
    });
  });

  test('KeepMix keeps the mix and the named mix it is', () async {
    final saved = FakeSaved();
    await KeepMix(saved)((mix: storm.mix, named: 'a'));
    expect(saved.mixes, [storm.mix]);
    expect(saved.named, ['a']);
  });

  group('named mixes', () {
    late FakeNamed named;

    setUp(() => named = FakeNamed());

    test('Save mix keeps the mix under its name trimmed', () async {
      final saved = await SaveNamedMix(named)((
        name: '  Rain and owls ',
        mix: storm.mix,
      ));
      expect(saved.valueOrNull!.name, 'Rain and owls');
      expect(named.kept.single.mix, storm.mix);
    });

    test('a name empty or too long is no name; one used is', () async {
      final save = SaveNamedMix(named);
      for (final bad in ['', '   ', 'x' * 25]) {
        expect(
          (await save((name: bad, mix: storm.mix))).failureOrNull,
          isA<ValidationFailure>(),
        );
      }
      expect((await save((name: 'x' * 24, mix: storm.mix))).isOk, isTrue);
      expect((await save((name: 'x' * 24, mix: storm.mix))).isOk, isTrue);
      expect(named.kept, hasLength(2));
    });

    test('Save mix fails once the named mixes are full', () async {
      final save = SaveNamedMix(named);
      for (var i = 0; i < NamedMix.maxCount; i++) {
        expect((await save((name: 'Mix $i', mix: storm.mix))).isOk, isTrue);
      }
      expect(
        (await save((name: 'One more', mix: storm.mix))).failureOrNull,
        isA<NamedMixesFull>(),
      );
      expect(named.kept, hasLength(NamedMix.maxCount));
    });

    test('KeepNamedMix writes a renamed mix trimmed, not a bad name, nor '
        'one gone', () async {
      final mix = NamedMix(
        id: 'a',
        name: ' Rain ',
        mix: storm.mix,
        createdAt: DateTime.utc(2026),
      );
      expect((await KeepNamedMix(named)(mix)).isOk, isTrue);
      expect(named.kept, isEmpty);
      named.kept.add(mix);
      expect((await KeepNamedMix(named)(mix)).isOk, isTrue);
      expect(named.kept.single.name, 'Rain');
      expect(
        (await KeepNamedMix(named)(mix.copyWith(name: ' '))).failureOrNull,
        isA<ValidationFailure>(),
      );
    });

    test('RestoreNamedMix keeps it again, not past the cap', () async {
      final mix = NamedMix(
        id: 'back',
        name: 'Back',
        mix: storm.mix,
        createdAt: DateTime.utc(2026),
      );
      expect((await RestoreNamedMix(named)(mix)).isOk, isTrue);
      expect(named.kept, [mix]);
      named.kept.clear();
      for (var i = 0; i < NamedMix.maxCount; i++) {
        await named.create('Mix $i', storm.mix);
      }
      expect(
        (await RestoreNamedMix(named)(mix)).failureOrNull,
        isA<NamedMixesFull>(),
      );
      expect(named.kept.where((m) => m.id == 'back'), isEmpty);
    });

    test('WatchNamedMixes gives them as the library has them', () async {
      named.kept.add(
        NamedMix(
          id: 'a',
          name: 'Hail',
          mix: const SoundMix(
            theme: 'storm',
            layers: [SoundMixLayer(id: 'hail', volume: .5)],
          ),
          createdAt: DateTime.utc(2026),
        ),
      );
      final first = await WatchNamedMixes(FakeLibrary(), named)().first;
      expect(first.single.mix, storm.mix);
    });

    test('DeleteNamedMix deletes it', () async {
      await DeleteNamedMix(named)('a');
      expect(named.deleted, ['a']);
    });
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
      expect(
        (await UpdateSoundLibrary(sounds, FakeSaved(), FakeNamed())()).isOk,
        isTrue,
      );
      expect(sounds.settled, isEmpty);
    });

    test('settles on the main theme, the kept mix and every named mix as '
        'the newer library knows them', () async {
      final sounds = FakeLibrary()..next = const Ok(testLibrary);
      final saved = FakeSaved()
        ..result = const Ok((
          mix: SoundMix(
            theme: 'snowfall',
            layers: [SoundMixLayer(id: 'soft_snow', volume: .7)],
          ),
          named: null,
          timer: null,
        ));
      final named = FakeNamed()
        ..kept.addAll([
          NamedMix(
            id: 'a',
            name: 'Hail',
            // Gone from the newer library: its theme's mix instead.
            mix: const SoundMix(
              theme: 'storm',
              layers: [SoundMixLayer(id: 'hail', volume: .5)],
            ),
            createdAt: DateTime.utc(2026),
          ),
          NamedMix(
            id: 'b',
            name: 'Owls',
            mix: nightGarden.mix.adding('owl'),
            createdAt: DateTime.utc(2026, 2),
          ),
        ]);
      await UpdateSoundLibrary(sounds, saved, named)();
      expect(
        sounds.settled.single,
        const SoundFiles(
          layers: {
            'garden_pad',
            'crickets',
            'owl',
            'soft_snow',
            'near_thunder',
          },
          scenes: {'snowfall'},
        ),
      );
    });

    test('named mixes that cannot be read settle nothing', () async {
      final sounds = FakeLibrary()..next = const Ok(testLibrary);
      final named = FakeNamed()..failure = const Err(UnknownFailure('x'));
      expect(
        (await UpdateSoundLibrary(sounds, FakeSaved(), named)()).isOk,
        isFalse,
      );
      expect(sounds.settled, isEmpty);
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
