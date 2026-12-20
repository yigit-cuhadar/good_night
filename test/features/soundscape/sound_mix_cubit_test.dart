import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_cubit.dart';

import '../analytics/recording_telemetry.dart';
import 'fakes.dart';

void main() {
  late FakeLibrary sounds;
  late FakeSaved saved;
  late FakeNamed named;
  late FakePlayer player;
  late RecordingTelemetry telemetry;

  setUp(() {
    telemetry = RecordingTelemetry();
    sounds = FakeLibrary();
    saved = FakeSaved();
    named = FakeNamed();
    player = FakePlayer();
  });

  SoundMixCubit create({
    SoundPlace place = SoundPlace.sounds,
    bool firstMix = false,
  }) => SoundMixCubit(
    GetSavedSounds(sounds, saved, named),
    KeepMix(saved),
    SetSoundTimer(player, saved),
    PlaySounds(sounds, player),
    ChangeSounds(player),
    StopSounds(player),
    WatchSounds(player),
    GetSoundsOnDevice(sounds),
    DownloadSounds(sounds),
    GetScenePicture(sounds),
    SaveNamedMix(named),
    KeepNamedMix(named),
    DeleteNamedMix(named),
    RestoreNamedMix(named),
    WatchNamedMixes(sounds, named),
    Analytics(telemetry),
    place: firstMix ? SoundPlace.firstMix : place,
  );

  const stormMix = SoundMix(
    theme: 'storm',
    layers: [SoundMixLayer(id: 'near_thunder', volume: .6)],
  );

  group('load', () {
    test('opens on the main theme and 45 minutes before a save', () async {
      final cubit = create();
      await cubit.load();
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.timer, defaultSoundTimer);
      expect(cubit.state.title, 'Night garden');
      expect(cubit.state.onDevice, everything);
      // Only the theme's own float (AS6).
      expect(cubit.state.others, ['owl']);
      await cubit.close();
    });

    test('opens on the mix playing, else the saved one', () async {
      saved.result = const Ok((mix: stormMix, named: null, timer: null));
      final cubit = create();
      await cubit.load();
      expect(cubit.state.mix, stormMix);
      expect(cubit.state.timer, isNull);
      await cubit.close();

      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.playing,
        mix: nightGarden.mix,
      );
      final again = create();
      await again.load();
      expect(again.state.mix, nightGarden.mix);
      expect(again.state.playing, isTrue);
      await again.close();
    });

    test('First mix opens on the saved mix, what the bed plays', () async {
      saved.result = const Ok((mix: stormMix, named: null, timer: null));
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.playing,
        mix: nightGarden.mix,
      );
      final cubit = create(firstMix: true);
      await cubit.load();
      expect(cubit.state.mix, stormMix);
      await cubit.close();
    });

    test('a theme from the catalog shows its downloaded picture', () async {
      sounds.scene = const Ok('/sounds/snow.png');
      saved.result = Ok((mix: snowfall.mix, named: null, timer: null));
      final cubit = create();
      await cubit.load();
      expect(cubit.state.scenePicture, '/sounds/snow.png');
      cubit.pickTheme('storm');
      await pumpEventQueue();
      expect(cubit.state.scenePicture, isNull);
      await cubit.close();
    });

    test('fails without the library', () async {
      sounds.result = const Err(UnknownFailure('x'));
      final cubit = create();
      await cubit.load();
      expect(cubit.state.failed, isTrue);
      await cubit.close();
    });
  });

  group('editing', () {
    test('a theme fills the ring and is heard at once', () async {
      final cubit = create();
      await cubit.load();
      cubit.pickTheme('storm');
      await pumpEventQueue();
      expect(cubit.state.mix, storm.mix);
      expect(player.changed, [storm.mix]);
      // Kept as the one to open on.
      expect(saved.mixes, [storm.mix]);
      expect(sounds.downloads, isEmpty);
      await cubit.close();
    });

    test('adds, balances and removes layers', () async {
      final cubit = create();
      await cubit.load();
      cubit
        ..add('owl')
        ..setVolume('owl', .8)
        ..remove('crickets');
      expect(cubit.state.mix!.layers, [
        const SoundMixLayer(id: 'garden_pad', volume: .8),
        const SoundMixLayer(id: 'owl', volume: .8),
      ]);
      expect(cubit.state.others, ['crickets']);
      await pumpEventQueue();
      expect(player.changed, hasLength(3));
      await cubit.close();
    });

    test('a change that cannot be heard is told', () async {
      final cubit = create();
      await cubit.load();
      player.result = const Err(UnknownFailure('x'));
      cubit.add('owl');
      await pumpEventQueue();
      expect(cubit.state.notice, SoundMixNotice.notPlayed);
      await cubit.close();
    });

    test('every change is kept, a pinch once it rests', () {
      fakeAsync((async) {
        final cubit = create();
        cubit.load();
        async.flushMicrotasks();
        cubit.add('owl');
        async.flushMicrotasks();
        expect(saved.mixes, hasLength(1));
        cubit
          ..setVolume('owl', .7)
          ..setVolume('owl', .9);
        async.elapse(const Duration(milliseconds: 300));
        expect(saved.mixes, hasLength(1));
        async.elapse(SoundMixCubit.saveAfter);
        expect(saved.mixes, hasLength(2));
        expect(
          saved.mixes.last.layers.last,
          const SoundMixLayer(id: 'owl', volume: .9),
        );
        cubit.close();
        async.flushMicrotasks();
      });
    });

    test('a frequency set is heard and saved at once', () async {
      final cubit = create(firstMix: true);
      await cubit.load();
      cubit
        ..add('owl')
        ..setFrequency('owl', 5);
      const owl = SoundMixLayer(id: 'owl', volume: .5, frequency: 5);
      expect(cubit.state.mix!.layers.last, owl);
      await pumpEventQueue();
      expect(player.changed.last.layers.last, owl);
      expect(saved.mixes.last.layers.last, owl);
      await cubit.close();
    });

    test('a pinch still settling is kept when it closes', () async {
      final cubit = create(firstMix: true);
      await cubit.load();
      cubit.setVolume('crickets', .2);
      await cubit.close();
      expect(
        saved.mixes.single.layers.last,
        const SoundMixLayer(id: 'crickets', volume: .2),
      );
    });
  });

  group('a theme not on the device', () {
    setUp(
      () => sounds.onDeviceFiles = nightGarden.mix.layers.fold(
        const SoundFiles(),
        (files, l) => files.and(SoundFiles(layers: {l.id})),
      ),
    );

    test('shows its glyph, fills as it downloads, then switches', () async {
      final cubit = create();
      await cubit.load();
      expect(cubit.state.hasChip('storm'), isFalse);
      expect(cubit.state.hasChip('night_garden'), isTrue);
      cubit.pickTheme('storm');
      await pumpEventQueue();
      // The current theme plays on.
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.themeDownloads, {'storm': 0.0});
      expect(sounds.downloads.single.files, themeFilesOf('storm'));
      sounds.downloads.single.progress.add(.5);
      await pumpEventQueue();
      expect(cubit.state.themeDownloads, {'storm': .5});
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.themeDownloads, isEmpty);
      expect(cubit.state.mix, storm.mix);
      expect(cubit.state.hasChip('storm'), isTrue);
      await cubit.close();
    });

    test('the newest pick wins; the earlier one only lands', () async {
      final cubit = create();
      await cubit.load();
      cubit
        ..pickTheme('storm')
        ..pickTheme('snowfall');
      await pumpEventQueue();
      expect(sounds.downloads, hasLength(2));
      expect(cubit.state.pendingTheme, 'snowfall');
      await sounds.land(0);
      await pumpEventQueue();
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.hasChip('storm'), isTrue);
      await sounds.land(1);
      await pumpEventQueue();
      expect(cubit.state.mix, snowfall.mix);
      await cubit.close();
    });

    test('a theme on the device picked meanwhile wins at once', () async {
      final cubit = create();
      await cubit.load();
      cubit.pickTheme('storm');
      await pumpEventQueue();
      cubit.add('owl');
      cubit.pickTheme('night_garden');
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.pendingTheme, isNull);
      await cubit.close();
    });

    test('a failed download is told and the current theme stays', () async {
      final cubit = create();
      await cubit.load();
      cubit.pickTheme('storm');
      await pumpEventQueue();
      await sounds.fail();
      await pumpEventQueue();
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.themeDownloads, isEmpty);
      expect(cubit.state.notice, SoundMixNotice.notDownloaded);
      expect(cubit.state.failedName, 'Storm');
      await cubit.retryDownload();
      await pumpEventQueue();
      expect(sounds.downloads, hasLength(2));
      await cubit.close();
    });
  });

  group('a layer not on the device', () {
    setUp(
      () => sounds.onDeviceFiles = const SoundFiles(
        layers: {'garden_pad', 'crickets'},
      ),
    );

    test('waits in the ring and joins the mix as it lands', () async {
      final cubit = create();
      await cubit.load();
      cubit.add('owl');
      expect(cubit.state.waiting, {'owl': 0.0});
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.others, isEmpty);
      sounds.downloads.single.progress.add(.3);
      await pumpEventQueue();
      expect(cubit.state.waiting, {'owl': .3});
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.waiting, isEmpty);
      expect(cubit.state.mix!.has('owl'), isTrue);
      expect(player.changed.last.has('owl'), isTrue);
      await cubit.close();
    });

    test('springs back out with the snackbar when it fails', () async {
      final cubit = create();
      await cubit.load();
      cubit.add('owl');
      await sounds.fail();
      await pumpEventQueue();
      expect(cubit.state.waiting, isEmpty);
      expect(cubit.state.others, ['owl']);
      expect(cubit.state.notice, SoundMixNotice.notDownloaded);
      expect(cubit.state.failedName, 'Owl');
      await cubit.close();
    });

    test('a waiting layer counts towards the limit', () async {
      var mix = const SoundMix(theme: 'night_garden', layers: []);
      for (var i = 0; i < SoundMix.maxLayers - 1; i++) {
        mix = mix.adding('layer_$i');
      }
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.playing,
        mix: mix,
      );
      sounds.onDeviceFiles = const SoundFiles(layers: {'crickets'});
      final cubit = create();
      await cubit.load();
      cubit.add('owl');
      expect(cubit.state.full, isTrue);
      cubit.add('crickets');
      expect(cubit.state.mix, mix);
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.mix!.has('owl'), isTrue);
      await cubit.close();
    });

    test('landing in a mix filled meanwhile, it springs back out felt as '
        'full', () async {
      var full = const SoundMix(theme: 'storm', layers: []);
      for (var i = 0; i < SoundMix.maxLayers; i++) {
        full = full.adding('layer_$i');
      }
      final cubit = create();
      await cubit.load();
      cubit.add('owl');
      // A full My mix picked from its chip replaces the ring's mix.
      cubit.emit(cubit.state.copyWith(mix: full));
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.waiting, isEmpty);
      expect(cubit.state.mix, full);
      expect(cubit.state.notice, SoundMixNotice.full);
      await cubit.close();
    });

    test('taken out while waiting, it lands without joining', () async {
      final cubit = create();
      await cubit.load();
      cubit
        ..add('owl')
        ..remove('owl');
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.mix, nightGarden.mix);
      await cubit.close();
    });
  });

  group('All sounds and My mix', () {
    test('a tap adds a layer and a second takes it out', () async {
      final cubit = create();
      await cubit.load();
      cubit.toggleLayer('heavy_rain');
      expect(cubit.state.mix!.has('heavy_rain'), isTrue);
      cubit.toggleLayer('heavy_rain');
      expect(cubit.state.mix, nightGarden.mix);
      await cubit.close();
    });

    test('a full mix takes nothing more', () async {
      var mix = const SoundMix(theme: 'night_garden', layers: []);
      for (var i = 0; i < SoundMix.maxLayers; i++) {
        mix = mix.adding('layer_$i');
      }
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.playing,
        mix: mix,
      );
      final cubit = create();
      await cubit.load();
      expect(cubit.state.full, isTrue);
      cubit.toggleLayer('owl');
      expect(cubit.state.mix, mix);
      expect(sounds.downloads, isEmpty);
      await cubit.close();
    });

    test("another theme's layer stays under its starting theme", () async {
      final cubit = create();
      await cubit.load();
      cubit.toggleLayer('near_thunder');
      expect(cubit.state.title, 'Night garden');
      expect(cubit.state.chip, 'night_garden');
      expect(cubit.state.named, isNull);
      expect(saved.mixes.last, nightGarden.mix.adding('near_thunder'));
      expect(saved.named.last, isNull);
      // Another chip drops the edits.
      cubit
        ..pickTheme('storm')
        ..pickTheme('night_garden');
      expect(cubit.state.mix, nightGarden.mix);
      await cubit.close();
    });

    test('closing stops only its own downloads', () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'garden_pad'});
      final one = create();
      final two = create();
      await one.load();
      await two.load();
      one.add('owl');
      two.add('owl');
      await pumpEventQueue();
      await one.close();
      expect(sounds.downloads[0].progress.hasListener, isFalse);
      expect(sounds.downloads[1].progress.hasListener, isTrue);
      await sounds.land(1);
      await pumpEventQueue();
      expect(two.state.mix!.has('owl'), isTrue);
      await two.close();
    });
  });

  group('named mixes', () {
    final rain = NamedMix(
      id: 'rain',
      name: 'Rain and owls',
      mix: storm.mix.adding('owl'),
      createdAt: DateTime.utc(2026, 12, 20, 21),
    );

    test(
      'Save mix keeps the mix under a name, first, picked and logged',
      () async {
        named.kept.add(rain);
        final cubit = create();
        await cubit.load();
        expect(cubit.state.mixes, [rain]);
        cubit.toggleLayer('near_thunder');
        await cubit.save('Thunder garden');
        final made = named.kept.last;
        expect(made.name, 'Thunder garden');
        expect(made.mix, nightGarden.mix.adding('near_thunder'));
        expect(cubit.state.mixes, [made, rain]);
        expect(cubit.state.named, made.id);
        expect(cubit.state.chip, SoundMixState.mixChip(made.id));
        expect(cubit.state.title, 'Thunder garden');
        expect(cubit.state.notice, SoundMixNotice.saved);
        await pumpEventQueue();
        expect(saved.named.last, made.id);
        expect(telemetry.of('mix_save'), [
          {'theme': 'night_garden', 'custom': 'true'},
        ]);
        await cubit.close();
      },
    );

    test(
      'Save mix with the named mixes full says so and saves nothing',
      () async {
        for (var i = 0; i < NamedMix.maxCount; i++) {
          named.kept.add(
            NamedMix(
              id: 'm$i',
              name: 'Mix $i',
              mix: storm.mix,
              createdAt: DateTime.utc(2026, 1, 1, 0, i),
            ),
          );
        }
        final cubit = create();
        await cubit.load();
        expect(cubit.state.mixesFull, isTrue);
        expect(cubit.roomToSave(), isFalse);
        expect(cubit.state.notice, SoundMixNotice.mixesFull);
        await cubit.save('One more');
        expect(named.kept, hasLength(NamedMix.maxCount));
        expect(cubit.state.notices, 2);
        await cubit.close();
      },
    );

    test('a failed save is told and tried again', () async {
      final cubit = create();
      await cubit.load();
      named.failure = const Err(UnknownFailure('x'));
      await cubit.save('Rain');
      expect(cubit.state.notice, SoundMixNotice.notSaved);
      named.failure = null;
      await cubit.retrySave();
      expect(named.kept.single.name, 'Rain');
      expect(cubit.state.notice, SoundMixNotice.saved);
      await cubit.close();
    });

    test(
      'a named mix opens on its chip and saves itself as it changes',
      () async {
        named.kept.add(rain);
        saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
        final cubit = create();
        await cubit.load();
        expect(cubit.state.chip, SoundMixState.mixChip('rain'));
        expect(cubit.state.title, 'Rain and owls');
        cubit.remove('owl');
        await pumpEventQueue();
        expect(cubit.state.namedMix!.mix, storm.mix);
        expect(named.puts.single.mix, storm.mix);
        expect(saved.mixes.last, storm.mix);
        expect(saved.named.last, 'rain');
        await cubit.close();
      },
    );

    test('a named mix picked plays, and a theme picked leaves it', () async {
      named.kept.add(rain);
      final cubit = create();
      await cubit.load();
      cubit.pickTheme(SoundMixState.mixChip('rain'));
      await pumpEventQueue();
      expect(cubit.state.mix, rain.mix);
      expect(player.changed.last, rain.mix);
      expect(saved.named.last, 'rain');
      // Picking it writes nothing of it.
      expect(named.puts, isEmpty);
      cubit.pickTheme('night_garden');
      await pumpEventQueue();
      expect(cubit.state.named, isNull);
      expect(saved.named.last, isNull);
      await cubit.close();
    });

    test('a named mix not on the device downloads its layers first', () async {
      named.kept.add(rain);
      sounds.onDeviceFiles = const SoundFiles(
        layers: {'garden_pad', 'crickets'},
      );
      final cubit = create();
      await cubit.load();
      final chip = SoundMixState.mixChip('rain');
      expect(cubit.state.hasChip(chip), isFalse);
      cubit.pickTheme(chip);
      await pumpEventQueue();
      expect(
        sounds.downloads.single.files,
        const SoundFiles(layers: {'near_thunder', 'owl'}),
      );
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.named, 'rain');
      await cubit.close();
    });

    test('rename changes the name, and a failure keeps the old one', () async {
      named.kept.add(rain);
      final cubit = create();
      await cubit.load();
      await cubit.rename('rain', ' Owls ');
      expect(cubit.state.mixes.single.name, 'Owls');
      expect(named.kept.single.name, 'Owls');
      named.failure = const Err(UnknownFailure('x'));
      await cubit.rename('rain', 'Storm');
      expect(cubit.state.mixes.single.name, 'Owls');
      expect(cubit.state.notice, SoundMixNotice.notSaved);
      await cubit.close();
    });

    test('deleting the open one falls back to its theme, and Undo takes it '
        'back', () async {
      named.kept.add(rain);
      saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
      final cubit = create();
      await cubit.load();
      await cubit.delete('rain');
      expect(named.kept, isEmpty);
      expect(cubit.state.mixes, isEmpty);
      expect(cubit.state.named, isNull);
      expect(cubit.state.mix, storm.mix);
      expect(cubit.state.notice, SoundMixNotice.deleted);
      await cubit.undoDelete();
      expect(named.kept, [rain]);
      expect(cubit.state.mixes, [rain]);
      expect(cubit.state.named, 'rain');
      expect(cubit.state.mix, rain.mix);
      await cubit.close();
    });

    test('deleting another keeps the mix open; a failure is told', () async {
      named.kept.add(rain);
      final cubit = create();
      await cubit.load();
      named.failure = const Err(UnknownFailure('x'));
      await cubit.delete('rain');
      expect(cubit.state.notice, SoundMixNotice.notDeleted);
      expect(cubit.state.mixes, [rain]);
      named.failure = null;
      await cubit.delete('rain');
      expect(cubit.state.mixes, isEmpty);
      expect(cubit.state.mix, nightGarden.mix);
      await cubit.close();
    });

    test('one deleted elsewhere while open falls back, and an edit writes '
        'nothing back', () async {
      named.kept.add(rain);
      saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
      final cubit = create();
      await cubit.load();
      await named.delete('rain');
      await pumpEventQueue();
      expect(cubit.state.mixes, isEmpty);
      expect(cubit.state.named, isNull);
      expect(cubit.state.mix, storm.mix);
      cubit.setVolume('near_thunder', .2);
      await cubit.close();
      expect(named.kept, isEmpty);
      expect(named.puts, isEmpty);
      expect(saved.named.last, isNull);
    });

    test('a rename elsewhere shows, and survives the next edit', () async {
      named.kept.add(rain);
      saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
      final cubit = create();
      await cubit.load();
      cubit.setVolume('owl', .9);
      await named.update(rain.copyWith(name: 'Renamed'));
      await pumpEventQueue();
      expect(cubit.state.title, 'Renamed');
      // The unsaved edit stays.
      expect(cubit.state.mix, rain.mix.withVolume('owl', .9));
      cubit.remove('near_thunder');
      await pumpEventQueue();
      expect(named.kept.single.name, 'Renamed');
      expect(
        named.kept.single.mix,
        rain.mix.withVolume('owl', .9).removing('near_thunder'),
      );
      await cubit.close();
    });

    test('one deleted by another mixer while that one plays its own mix '
        'changes neither the sounds nor the mix kept', () async {
      named.kept.add(rain);
      saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
      final hidden = create();
      await hidden.load();
      final other = create(place: SoundPlace.nightSetup);
      await other.load();
      other.pickTheme('night_garden');
      await other.togglePlay();
      await pumpEventQueue();
      expect(player.playback.mix, nightGarden.mix);
      final (changed, kept) = (player.changed.length, saved.mixes.length);
      await other.delete(rain.id);
      await pumpEventQueue();
      expect(hidden.state.named, isNull);
      expect(hidden.state.mix, storm.mix);
      expect(player.changed.skip(changed), isNot(contains(storm.mix)));
      expect(saved.mixes.skip(kept), isNot(contains(storm.mix)));
      await hidden.close();
      await other.close();
    });

    test("another mixer's edit to the open mix is taken and kept by the "
        'next edit here', () async {
      named.kept.add(rain);
      saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
      final here = create();
      await here.load();
      final other = create(place: SoundPlace.nightSetup);
      await other.load();
      other.remove('owl');
      await pumpEventQueue();
      expect(here.state.mix, rain.mix.removing('owl'));
      here.remove('near_thunder');
      await pumpEventQueue();
      expect(
        named.kept.single.mix,
        rain.mix.removing('owl').removing('near_thunder'),
      );
      await here.close();
      await other.close();
    });

    test(
      'an echo of an older write does not undo a newer unsaved edit',
      () async {
        named.kept.add(rain);
        saved.result = Ok((mix: rain.mix, named: rain.id, timer: null));
        final cubit = create();
        await cubit.load();
        cubit.remove('owl');
        await pumpEventQueue();
        cubit.setVolume('near_thunder', .2);
        // The older write's mix arrives again.
        named.changed();
        await pumpEventQueue();
        final newer = rain.mix.removing('owl').withVolume('near_thunder', .2);
        expect(cubit.state.mix, newer);
        await cubit.close();
        expect(named.kept.single.mix, newer);
      },
    );

    test('a mix saved elsewhere shows', () async {
      final cubit = create();
      await cubit.load();
      await named.create('From Night setup', storm.mix);
      await pumpEventQueue();
      expect(cubit.state.mixes.single.name, 'From Night setup');
      await cubit.close();
    });

    test('Undo past the cap says so and restores nothing', () async {
      named.kept.add(rain);
      final cubit = create();
      await cubit.load();
      await cubit.delete('rain');
      for (var i = 0; i < NamedMix.maxCount; i++) {
        await named.create('Mix $i', storm.mix);
      }
      await cubit.undoDelete();
      expect(cubit.state.notice, SoundMixNotice.mixesFull);
      expect(named.kept.where((m) => m.id == 'rain'), isEmpty);
      await cubit.close();
    });

    test('First mix shows no named mixes', () async {
      named.kept.add(rain);
      saved.result = Ok((mix: storm.mix, named: rain.id, timer: null));
      final cubit = create(firstMix: true);
      await cubit.load();
      expect(cubit.state.mixes, isEmpty);
      expect(cubit.state.named, isNull);
      await cubit.close();
    });

    test("a failed named mix's download names it", () async {
      named.kept.add(rain);
      sounds.onDeviceFiles = const SoundFiles();
      final cubit = create();
      await cubit.load();
      cubit.pickTheme(SoundMixState.mixChip('rain'));
      await pumpEventQueue();
      await sounds.fail();
      await pumpEventQueue();
      expect(cubit.state.failedName, 'Rain and owls');
      await cubit.close();
    });
  });

  group('the controls', () {
    test(
      'play plays the mix with the timer, logged where, and stops',
      () async {
        final cubit = create(place: SoundPlace.nightSetup);
        await cubit.load();
        await cubit.togglePlay();
        expect(player.played, [
          (mix: nightGarden.mix, timer: defaultSoundTimer),
        ]);
        expect(telemetry.of('sound_play'), [
          {
            'theme': 'night_garden',
            'custom': 'false',
            'where': 'night_setup',
            'timer': '45',
          },
        ]);
        await pumpEventQueue();
        expect(cubit.state.playing, isTrue);
        await cubit.togglePlay();
        await pumpEventQueue();
        expect(player.calls.last, 'stop');
        expect(cubit.state.playing, isFalse);
        await cubit.close();
      },
    );

    test('a mix not on the device downloads first, busy meanwhile', () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'garden_pad'});
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      await pumpEventQueue();
      expect(cubit.state.starting, isTrue);
      expect(player.played, isEmpty);
      await sounds.land();
      await pumpEventQueue();
      expect(cubit.state.starting, isFalse);
      expect(player.played, hasLength(1));
      await cubit.close();
    });

    test('a theme picked while starting plays that theme, not the one '
        'pressed', () async {
      sounds.onDeviceFiles = const SoundFiles(
        layers: {'near_thunder', 'heavy_rain', 'owl'},
      );
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      expect(cubit.state.starting, isTrue);
      cubit.pickTheme('storm');
      await pumpEventQueue();
      // Storm is on the device: its play needs no download.
      expect(sounds.downloads.single.progress.hasListener, isFalse);
      expect(player.played.single.mix, storm.mix);
      expect(cubit.state.starting, isFalse);
      await cubit.close();
    });

    test('an edit while starting downloads what the mix shown lacks, then '
        'plays it', () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'garden_pad'});
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      cubit.remove('crickets');
      await pumpEventQueue();
      expect(player.played.single.mix, nightGarden.mix.removing('crickets'));
      expect(sounds.downloads.single.progress.hasListener, isFalse);
      await cubit.close();
    });

    test('a volume change while starting lets the download go on', () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'garden_pad'});
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      await pumpEventQueue();
      for (final v in [.2, .3, .4]) {
        cubit.setVolume('garden_pad', v);
      }
      await pumpEventQueue();
      expect(sounds.downloads, hasLength(1));
      expect(sounds.downloads.single.progress.hasListener, isTrue);
      await sounds.land();
      await pumpEventQueue();
      expect(
        player.played.single.mix.layers.first,
        const SoundMixLayer(id: 'garden_pad', volume: .4),
      );
      await cubit.close();
    });

    test('an edit while the play starts plays once, then follows', () async {
      sounds.onDeviceFiles = const SoundFiles(layers: {'garden_pad'});
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      player.hold = Completer();
      await sounds.land();
      await pumpEventQueue();
      expect(player.played, hasLength(1));
      cubit
        ..setVolume('garden_pad', .3)
        ..remove('crickets');
      await cubit.togglePlay();
      await pumpEventQueue();
      expect(player.played, hasLength(1));
      expect(player.changed, isEmpty);
      player.hold!.complete();
      await pumpEventQueue();
      expect(player.played, hasLength(1));
      expect(player.changed, [cubit.state.mix]);
      await cubit.close();
    });

    test('closing while a theme lands switches and plays nothing', () async {
      sounds.onDeviceFiles = const SoundFiles(
        layers: {'garden_pad', 'crickets'},
      );
      final cubit = create();
      await cubit.load();
      cubit.pickTheme('storm');
      await pumpEventQueue();
      // The theme lands as the page closes.
      final landing = sounds.land();
      await cubit.close();
      await landing;
      await pumpEventQueue();
      expect(player.changed, isEmpty);
      expect(player.played, isEmpty);
    });

    test(
      'a play still downloading stops with its page, and plays nothing',
      () async {
        sounds.onDeviceFiles = const SoundFiles();
        final cubit = create();
        await cubit.load();
        await cubit.togglePlay();
        await pumpEventQueue();
        await cubit.close();
        expect(sounds.downloads.single.progress.hasListener, isFalse);
        expect(player.played, isEmpty);
      },
    );

    test('a failed download for play is told as one', () async {
      sounds.onDeviceFiles = const SoundFiles();
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      await pumpEventQueue();
      await sounds.fail();
      await pumpEventQueue();
      expect(cubit.state.starting, isFalse);
      expect(cubit.state.notice, SoundMixNotice.notDownloaded);
      expect(cubit.state.failedName, 'Night garden');
      await cubit.close();
    });

    test('a play that fails is told', () async {
      final cubit = create();
      await cubit.load();
      player.result = const Err(UnknownFailure('x'));
      await cubit.togglePlay();
      expect(cubit.state.notice, SoundMixNotice.notPlayed);
      await cubit.close();
    });

    test('the timer is kept and applied', () async {
      final cubit = create();
      await cubit.load();
      await cubit.setTimer(null);
      expect(cubit.state.timer, isNull);
      expect(saved.timers, [null]);
      expect(player.timers, [null]);
      await cubit.close();
    });

    test('follows when the timer ends the sounds', () async {
      final cubit = create();
      await cubit.load();
      final end = DateTime.utc(2026, 12, 7, 23, 45);
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.playing,
        mix: nightGarden.mix,
        endsAt: end,
      );
      await pumpEventQueue();
      expect(cubit.state.endsAt, end);
      player.playback = const SoundPlayback();
      await pumpEventQueue();
      expect(cubit.state.endsAt, isNull);
      expect(cubit.state.playing, isFalse);
      await cubit.close();
    });
  });

  test('thundering only while thunder is in the mix and playing', () {
    const stopped = SoundMixState(mix: stormMix);
    expect(stopped.thundering, isFalse);
    expect(
      stopped.copyWith(status: SoundPlaybackStatus.playing).thundering,
      isTrue,
    );
    expect(
      SoundMixState(
        mix: stormMix.removing('near_thunder'),
        status: SoundPlaybackStatus.playing,
      ).thundering,
      isFalse,
    );
  });
}

SoundFiles themeFilesOf(String theme) => testLibrary.themeFiles(theme);
