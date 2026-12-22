import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_live_activity/forge_live_activity.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/music_bed/domain/music_bed_usecases.dart';
import 'package:good_night/features/sounds_activity/data/ios_sounds_lock_screen.dart';
import 'package:good_night/features/sounds_activity/domain/sounds_activity_usecases.dart';
import 'package:good_night/features/sounds_activity/domain/sounds_lock_screen.dart';
import 'package:good_night/features/sounds_activity/presentation/sounds_lock_screen_cubit.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../soundscape/fakes.dart';

class _MockLiveActivity extends Mock implements LiveActivity {}

/// Records what is shown: an activity, or null for a clear.
class _FakeLockScreen implements SoundsLockScreen {
  final calls = <SoundsActivity?>[];
  Result<void> result = const Ok(null);
  final pressed = StreamController<SoundsActivityPress>();

  @override
  Future<Result<void>> show(SoundsActivity activity) async {
    calls.add(activity);
    return result;
  }

  @override
  Future<Result<void>> clear() async {
    calls.add(null);
    return result;
  }

  @override
  Stream<SoundsActivityPress> presses() => pressed.stream;

  @override
  Stream<void> taps() => const Stream.empty();
}

final _now = DateTime(2026, 12, 20, 23);
const _custom = SoundMix(
  theme: 'night_garden',
  layers: [SoundMixLayer(id: 'near_thunder', volume: .5)],
);
const _garden = SoundMixName(theme: nightGarden);
final _evening = NamedMix(
  id: 'evening',
  name: 'Evening',
  mix: _custom,
  createdAt: DateTime.utc(2026, 12, 20, 21),
);
final _eveningName = SoundMixName(named: _evening, theme: nightGarden);

SoundPlayback _playing(SoundMix mix, {DateTime? endsAt}) => SoundPlayback(
  status: SoundPlaybackStatus.playing,
  mix: mix,
  endsAt: endsAt,
);

void main() {
  late FakePlayer player;
  late FakeLibrary library;
  late FakeSaved saved;
  late FakeNamed named;
  late MusicBedPlaying bed;
  late _FakeLockScreen lockScreen;

  setUp(() {
    player = FakePlayer();
    library = FakeLibrary();
    saved = FakeSaved();
    named = FakeNamed()..kept.add(_evening);
    bed = MusicBedPlaying();
    lockScreen = _FakeLockScreen();
  });

  SoundsLockScreenCubit create() => SoundsLockScreenCubit(
    WatchSounds(player),
    PlaySounds(library, player),
    StopSounds(player),
    GetSavedSounds(library, saved, named),
    WatchNamedMixes(library, named),
    IsMusicBedPlaying(bed),
    ShowSoundsOnLockScreen(lockScreen),
    ClearSoundsLockScreen(lockScreen),
    WatchSoundsLockScreenPresses(lockScreen),
    now: () => _now,
  );

  /// Presses [action] and waits until it is handled.
  Future<void> press(SoundsActivityAction action) async {
    final handled = Completer<void>();
    lockScreen.pressed.add(
      SoundsActivityPress(action, onHandled: handled.complete),
    );
    await handled.future;
    await pumpEventQueue();
  }

  group('SoundsLockScreenCubit', () {
    test('at launch, with nothing playing, removes a leftover', () async {
      final cubit = create();
      await pumpEventQueue();
      expect(cubit.state, isNull);
      expect(lockScreen.calls, [null]);
      await cubit.close();
    });

    test('shows sounds as they play, with their name and timer, and '
        'follows a change', () async {
      final cubit = create();
      final endsAt = _now.add(const Duration(minutes: 45));
      player.playback = _playing(nightGarden.mix, endsAt: endsAt);
      await pumpEventQueue();
      expect(
        cubit.state,
        SoundsActivity.playing(name: _garden, endsAt: endsAt),
      );

      player.playback = _playing(_custom);
      await pumpEventQueue();
      expect(cubit.state, SoundsActivity.playing(name: _eveningName));
      expect(lockScreen.calls, hasLength(3));
      await cubit.close();
    });

    test('a mix alike two named mixes is titled by the one kept as '
        'picked', () async {
      named.kept.add(
        NamedMix(
          id: 'twin',
          name: 'Twin',
          mix: _custom,
          createdAt: DateTime.utc(2026, 12, 20, 22),
        ),
      );
      saved.result = const Ok((mix: _custom, named: 'evening', timer: null));
      final cubit = create();
      player.playback = _playing(_custom);
      await pumpEventQueue();
      expect(cubit.state?.name.named, _evening);
      await cubit.close();
    });

    test('Stop pressed while Play still starts stops the sounds', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      player.hold = Completer();
      lockScreen.pressed
        ..add(SoundsActivityPress(SoundsActivityAction.play))
        ..add(SoundsActivityPress(SoundsActivityAction.stop));
      await pumpEventQueue();
      player.hold!.complete();
      await pumpEventQueue();
      expect(player.calls, ['stop', 'play', 'stop']);
      expect(player.playback.playing, isFalse);
      expect(cubit.state, isNull);
      expect(lockScreen.calls.last, isNull);
      await cubit.close();
    });

    test('Play pressed twice plays once', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      lockScreen.pressed.add(SoundsActivityPress(SoundsActivityAction.play));
      await press(SoundsActivityAction.play);
      expect(player.played, hasLength(1));
      await cubit.close();
    });

    test('Play plays the mix the app keeps now, changed while paused, for '
        'the time left', () async {
      final cubit = create();
      player.playback = _playing(
        nightGarden.mix,
        endsAt: _now.add(const Duration(minutes: 10)),
      );
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      saved.result = Ok((
        mix: storm.mix,
        named: null,
        timer: defaultSoundTimer,
      ));
      await press(SoundsActivityAction.play);
      expect(player.played.single, (
        mix: storm.mix,
        timer: const Duration(minutes: 10),
      ));
      expect(
        cubit.state,
        const SoundsActivity.playing(name: SoundMixName(theme: storm)),
      );
      await cubit.close();
    });

    test('a named mix renamed while it plays retitles them', () async {
      final cubit = create();
      player.playback = _playing(_custom);
      await pumpEventQueue();
      await named.update(_evening.copyWith(name: 'Late'));
      await pumpEventQueue();
      expect(cubit.state?.name.named?.name, 'Late');
      await cubit.close();
    });

    test('keeps them through the fade and removes them once stopped', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      player.playback = SoundPlayback(
        status: SoundPlaybackStatus.fadingOut,
        mix: nightGarden.mix,
      );
      await pumpEventQueue();
      expect(cubit.state, isNotNull);

      player.playback = SoundPlayback(mix: nightGarden.mix);
      await pumpEventQueue();
      expect(cubit.state, isNull);
      expect(lockScreen.calls.last, isNull);
      await cubit.close();
    });

    test('never shows the music bed', () async {
      final cubit = create();
      bed.playing = true;
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      expect(cubit.state, isNull);
      expect(lockScreen.calls.whereType<SoundsActivity>(), isEmpty);
      await cubit.close();
    });

    test('shows them again when the app comes to the front', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      cubit.shown();
      await pumpEventQueue();
      expect(lockScreen.calls, [
        null,
        const SoundsActivity.playing(name: _garden),
        const SoundsActivity.playing(name: _garden),
      ]);
      await cubit.close();
    });

    test('Pause stops them and keeps them shown, paused, with the time '
        'left; Play plays them again for it', () async {
      saved.result = const Ok((mix: _custom, named: 'evening', timer: null));
      final cubit = create();
      player.playback = _playing(
        _custom,
        endsAt: _now.add(const Duration(minutes: 20)),
      );
      await pumpEventQueue();

      await press(SoundsActivityAction.pause);
      final paused = SoundsActivity.paused(
        name: _eveningName,
        left: const Duration(minutes: 20),
      );
      expect(player.calls, ['stop']);
      expect(cubit.state, paused);
      expect(lockScreen.calls.last, paused);

      await press(SoundsActivityAction.play);
      expect(player.played.single, (
        mix: _custom,
        timer: const Duration(minutes: 20),
      ));
      expect(cubit.state?.phase, SoundsActivityPhase.playing);
      await cubit.close();
    });

    test('Pause of sounds playing all night keeps them so', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      expect(cubit.state, const SoundsActivity.paused(name: _garden));
      await press(SoundsActivityAction.play);
      expect(player.played.single.timer, isNull);
      await cubit.close();
    });

    test('Play that fails shows them paused again', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      player.result = const Err(UnknownFailure('x'));
      lockScreen.calls.clear();
      await press(SoundsActivityAction.play);
      expect(cubit.state, const SoundsActivity.paused(name: _garden));
      expect(lockScreen.calls, [const SoundsActivity.paused(name: _garden)]);
      await cubit.close();
    });

    test('a press that throws does not hold back the next', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      player.hold = Completer()..future.ignore();
      player.hold!.completeError(StateError('x'));
      await press(SoundsActivityAction.play);
      player.hold = null;
      await press(SoundsActivityAction.play);
      expect(player.playback.status, SoundPlaybackStatus.playing);
      await cubit.close();
    });

    test('Stop removes them at once and stops them', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.stop);
      expect(cubit.state, isNull);
      expect(lockScreen.calls.last, isNull);
      expect(player.calls, ['stop']);
      await cubit.close();
    });

    test('Stop while paused removes them without playing', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      await press(SoundsActivityAction.stop);
      expect(cubit.state, isNull);
      expect(player.calls, ['stop']);
      expect(player.played, isEmpty);
      await cubit.close();
    });

    test('a press that no longer fits shows again what is true', () async {
      final cubit = create();
      await pumpEventQueue();
      lockScreen.calls.clear();
      await press(SoundsActivityAction.play);
      await press(SoundsActivityAction.pause);
      expect(lockScreen.calls, [null, null]);
      expect(player.calls, isEmpty);
      await cubit.close();
    });

    test('sounds played in the app after a Pause are shown playing', () async {
      final cubit = create();
      player.playback = _playing(nightGarden.mix);
      await pumpEventQueue();
      await press(SoundsActivityAction.pause);
      player.playback = _playing(storm.mix);
      await pumpEventQueue();
      expect(
        cubit.state,
        const SoundsActivity.playing(name: SoundMixName(theme: storm)),
      );
      // Stopped in the app now, they go.
      player.playback = const SoundPlayback();
      await pumpEventQueue();
      expect(cubit.state, isNull);
      await cubit.close();
    });
  });

  group('nameSoundMix', () {
    SoundMixName name(SoundMix mix, {String? picked}) => nameSoundMix(
      mix,
      library: testLibrary,
      mixes: named.kept,
      picked: picked,
    );

    test('a saved named mix by its name, else its theme', () {
      expect(name(storm.mix), const SoundMixName(theme: storm));
      expect(name(_custom), _eveningName);
    });

    test('an edit not saved reads as its theme', () {
      expect(
        name(_custom.withVolume('near_thunder', .9)),
        const SoundMixName(theme: nightGarden),
      );
    });

    test('among named mixes alike, the one picked, else the first', () {
      final twin = NamedMix(
        id: 'twin',
        name: 'Twin',
        mix: _custom,
        createdAt: DateTime.utc(2026, 12, 20, 22),
      );
      named.kept.insert(0, twin);
      expect(name(_custom).named, twin);
      expect(name(_custom, picked: 'evening').named, _evening);
    });
  });

  group('IosSoundsLockScreen', () {
    late _MockLiveActivity live;
    late IosSoundsLockScreen ios;

    setUp(() {
      registerFallbackValue(<String, Object?>{});
      live = _MockLiveActivity();
      ios = IosSoundsLockScreen(activity: live);
      when(() => live.show(any(), staleAt: any(named: 'staleAt')))
          .thenAnswer((_) async => const Ok(null));
    });

    Future<Map<String, Object?>> shown(SoundsActivity activity) async {
      await ios.show(activity);
      return verify(() => live.show(captureAny())).captured.single
          as Map<String, Object?>;
    }

    test('playing: the mix\'s name, when it ends and the buttons', () async {
      final endsAt = _now.add(const Duration(minutes: 45));
      expect(
        await shown(SoundsActivity.playing(name: _garden, endsAt: endsAt)),
        {
          'phase': 'playing',
          'title': 'Night garden',
          'endsAt': endsAt.millisecondsSinceEpoch,
          'leftSeconds': null,
          'pause': 'Pause',
          'play': 'Play',
          'stop': 'Stop',
          'rtl': false,
        },
      );
    });

    test('Hebrew is laid out right to left', () async {
      pickedLanguage.value = 'he';
      addTearDown(() => pickedLanguage.value = null);
      final content = await shown(const SoundsActivity.playing(name: _garden));
      expect(content['rtl'], isTrue);
    });

    test('paused: the named mix\'s name and the time left', () async {
      final content = await shown(
        SoundsActivity.paused(
          name: _eveningName,
          left: const Duration(minutes: 12),
        ),
      );
      expect(content['phase'], 'paused');
      expect(content['title'], 'Evening');
      expect(content['endsAt'], isNull);
      expect(content['leftSeconds'], 720);
    });

    test('taps are the sounds\' only, not the night\'s', () async {
      when(() => live.taps()).thenAnswer(
        (_) => Stream.fromIterable([
          Uri.parse('goodnight://night'),
          Uri.parse('goodnight://sounds'),
        ]),
      );
      expect(await ios.taps().length, 1);
    });

    test('presses are the app\'s actions; another is dropped', () async {
      final presses = StreamController<LiveActivityPress>();
      when(() => live.presses(maxAge: IosSoundsLockScreen.pressMaxAge))
          .thenAnswer((_) => presses.stream);
      final seen = <SoundsActivityAction>[];
      final subscription = ios.presses().listen((p) => seen.add(p.action));
      var dropped = false;
      presses
        ..add(LiveActivityPress('play'))
        ..add(LiveActivityPress('rewind', onHandled: () => dropped = true));
      await pumpEventQueue();
      expect(seen, [SoundsActivityAction.play]);
      expect(dropped, isTrue);
      await subscription.cancel();
    });
  });
}
