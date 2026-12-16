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
  late FakePlayer player;
  late RecordingTelemetry telemetry;

  setUp(() {
    telemetry = RecordingTelemetry();
    sounds = FakeLibrary();
    saved = FakeSaved();
    player = FakePlayer();
  });

  SoundMixCubit create({
    SoundPlace place = SoundPlace.sounds,
    bool firstMix = false,
  }) => SoundMixCubit(
    GetSavedSounds(sounds, saved),
    SaveMix(sounds, saved),
    SetSoundTimer(player, saved),
    PlaySounds(sounds, player),
    ChangeSounds(player),
    StopSounds(player),
    WatchSounds(player),
    GetSoundsOnDevice(sounds),
    DownloadSounds(sounds),
    GetScenePicture(sounds),
    SaveMyMix(saved),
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
      saved.result = const Ok((mix: stormMix, myMix: null, timer: null));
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
      saved.result = const Ok((mix: stormMix, myMix: null, timer: null));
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
      saved.result = Ok((mix: snowfall.mix, myMix: null, timer: null));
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
      expect(saved.mixes, isEmpty);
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

    test('First mix saves every change, a pinch once it rests', () {
      fakeAsync((async) {
        final cubit = create(firstMix: true);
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

    test('First mix saves a pinch still settling when it closes', () async {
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

    test("another theme's layer makes My mix, first and picked", () async {
      final cubit = create();
      await cubit.load();
      expect(cubit.state.myMix, isNull);
      cubit.toggleLayer('near_thunder');
      final mine = nightGarden.mix.adding('near_thunder');
      expect(cubit.state.custom, isTrue);
      expect(cubit.state.title, 'My mix');
      expect(cubit.state.chip, SoundMixState.myMixChip);
      expect(cubit.state.myMix, mine);
      // The scene stays the starting theme's.
      expect(cubit.state.mix!.theme, 'night_garden');
      // A theme chip switches without asking; My mix stays one tap away.
      cubit.pickTheme('storm');
      expect(cubit.state.mix, storm.mix);
      expect(cubit.state.myMix, mine);
      cubit.pickTheme(SoundMixState.myMixChip);
      expect(cubit.state.mix, mine);
      await cubit.save();
      expect(saved.mine.last, isTrue);
      expect(telemetry.of('mix_save'), [
        {'theme': 'night_garden', 'custom': 'true'},
      ]);
      await cubit.close();
    });

    test('My mix is stored as it changes, so its chip shows only what is '
        'stored', () async {
      final cubit = create();
      await cubit.load();
      cubit.toggleLayer('near_thunder');
      cubit.setVolume('near_thunder', .9);
      await cubit.close();
      final shown = cubit.state.myMix!;
      expect(saved.myMixes.last, shown);

      final again = create();
      await again.load();
      again
        ..toggleLayer('near_thunder')
        ..toggleLayer('heavy_rain')
        ..pickTheme('storm');
      await again.save();
      expect(saved.myMixes.last, again.state.myMix);
      expect(saved.mixes.last, storm.mix);
      await again.close();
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

    test('a saved My mix comes back on its chip', () async {
      final mine = storm.mix.adding('owl');
      saved.result = Ok((mix: storm.mix, myMix: mine, timer: null));
      final cubit = create();
      await cubit.load();
      expect(cubit.state.chip, 'storm');
      expect(cubit.state.myMix, mine);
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

    test('Save mix saves and tells, each time', () async {
      final cubit = create();
      await cubit.load();
      await cubit.save();
      await cubit.save();
      expect(saved.mixes, [nightGarden.mix, nightGarden.mix]);
      expect(saved.mine, [false, false]);
      expect(cubit.state.notice, SoundMixNotice.saved);
      expect(cubit.state.notices, 2);
      saved.saveResult = const Err(UnknownFailure('x'));
      await cubit.save();
      expect(cubit.state.notice, SoundMixNotice.notSaved);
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
