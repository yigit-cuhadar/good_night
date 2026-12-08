import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:good_night/features/soundscape/presentation/sound_mix_cubit.dart';

import 'fakes.dart';

void main() {
  late FakeLibrary sounds;
  late FakeSaved saved;
  late FakePlayer player;

  setUp(() {
    sounds = FakeLibrary();
    saved = FakeSaved();
    player = FakePlayer();
  });

  SoundMixCubit create({bool firstMix = false}) => SoundMixCubit(
    GetSavedSounds(sounds, saved),
    SaveMix(saved),
    SetSoundTimer(player, saved),
    PlaySounds(player),
    ChangeSounds(player),
    StopSounds(player),
    WatchSounds(player),
    firstMix: firstMix,
  );

  const stormMix = SoundMix(
    theme: 'storm',
    layers: [(id: 'thunder', volume: .6)],
  );

  group('load', () {
    test('opens on Night garden and 45 minutes before a save', () async {
      final cubit = create();
      await cubit.load();
      expect(cubit.state.mix, nightGarden.mix);
      expect(cubit.state.timer, defaultSoundTimer);
      expect(cubit.state.theme, nightGarden);
      expect(cubit.state.others, ['owl', 'fireplace']);
      await cubit.close();
    });

    test('opens on the mix playing, else the saved one', () async {
      saved.result = const Ok((mix: stormMix, timer: null));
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
      saved.result = const Ok((mix: stormMix, timer: null));
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.playing,
        mix: nightGarden.mix,
      );
      final cubit = create(firstMix: true);
      await cubit.load();
      expect(cubit.state.mix, stormMix);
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
      await cubit.close();
    });

    test('adds, balances and removes layers', () async {
      final cubit = create();
      await cubit.load();
      cubit
        ..add('owl')
        ..setVolume('owl', .8)
        ..remove('light_rain');
      expect(cubit.state.mix!.layers, [
        (id: 'ambient_pad', volume: .85),
        (id: 'owl', volume: .8),
      ]);
      expect(cubit.state.others, ['light_rain', 'fireplace']);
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
        expect(saved.mixes.last.layers.last, (id: 'owl', volume: .9));
        cubit.close();
        async.flushMicrotasks();
      });
    });

    test('First mix saves a pinch still settling when it closes', () async {
      final cubit = create(firstMix: true);
      await cubit.load();
      cubit.setVolume('light_rain', .2);
      await cubit.close();
      expect(saved.mixes.single.layers.last, (id: 'light_rain', volume: .2));
    });
  });

  group('the controls', () {
    test('play plays the mix with the timer, and stops', () async {
      final cubit = create();
      await cubit.load();
      await cubit.togglePlay();
      expect(player.played, [(mix: nightGarden.mix, timer: defaultSoundTimer)]);
      await pumpEventQueue();
      expect(cubit.state.playing, isTrue);
      await cubit.togglePlay();
      await pumpEventQueue();
      expect(player.calls.last, 'stop');
      expect(cubit.state.playing, isFalse);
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
      expect(cubit.state.notice, SoundMixNotice.saved);
      expect(cubit.state.notices, 2);
      saved.saveResult = const Err(UnknownFailure('x'));
      await cubit.save();
      expect(cubit.state.notice, SoundMixNotice.notSaved);
      await cubit.close();
    });

    test('the timer ending stops the play button', () async {
      final cubit = create();
      await cubit.load();
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.fadingOut,
        mix: nightGarden.mix,
      );
      await pumpEventQueue();
      expect(cubit.state.playing, isTrue);
      player.playback = const SoundPlayback();
      await pumpEventQueue();
      expect(cubit.state.playing, isFalse);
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
      await cubit.close();
    });
  });

  group('thundering', () {
    test('only while thunder is in the mix and playing', () {
      const stopped = SoundMixState(mix: stormMix);
      expect(stopped.thundering, isFalse);
      expect(
        stopped.copyWith(status: SoundPlaybackStatus.playing).thundering,
        isTrue,
      );
      expect(
        stopped.copyWith(status: SoundPlaybackStatus.fadingOut).thundering,
        isTrue,
      );
      expect(
        SoundMixState(
          mix: stormMix.removing('thunder'),
          status: SoundPlaybackStatus.playing,
        ).thundering,
        isFalse,
      );
    });
  });
}
