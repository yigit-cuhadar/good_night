import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/music_bed/domain/music_bed_usecases.dart';
import 'package:good_night/features/music_bed/presentation/music_bed_cubit.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/soundscape/domain/soundscape_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../soundscape/fakes.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late FakePlayer bed;
  late FakeSaved saved;
  late _MockCapture capture;
  late MusicBedPlaying playing;

  PlayMusicBed play() {
    final sounds = FakeLibrary();
    return PlayMusicBed(
      GetSavedSounds(sounds, saved, FakeNamed()),
      PlaySounds(sounds, bed),
      capture,
      playing,
    );
  }

  void night({required bool running}) =>
      when(() => capture.session())
          .thenAnswer((_) async => Ok(CaptureSession(running: running)));

  setUp(() {
    bed = FakePlayer();
    saved = FakeSaved();
    capture = _MockCapture();
    playing = MusicBedPlaying();
    night(running: false);
  });

  group('PlayMusicBed', () {
    test('plays the main theme with no timer before a mix is saved', () async {
      expect(await play()(), isA<Ok<void>>());
      expect(bed.played, [(mix: nightGarden.mix, timer: null)]);
      expect(playing.playing, isTrue);
    });

    test('is not playing when the bed did not play', () async {
      bed.result = const Err(UnknownFailure('x'));
      await play()();
      expect(playing.playing, isFalse);
    });

    test('plays the saved mix, the first mix', () async {
      const mix = SoundMix(
        theme: 'storm',
        layers: [SoundMixLayer(id: 'near_thunder', volume: .3)],
      );
      saved.result = const Ok((
        mix: mix,
        named: null,
        timer: Duration(minutes: 15),
      ));
      await play()();
      expect(bed.played, [(mix: mix, timer: null)]);
    });

    test('stays silent while a night records', () async {
      night(running: true);
      expect(await play()(), isA<Ok<void>>());
      expect(bed.calls, isEmpty);
    });

    test('stays silent when the night session cannot be read', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      await play()();
      expect(bed.calls, isEmpty);
    });
  });

  test('StopMusicBed stops', () async {
    playing.playing = true;
    await StopMusicBed(bed, playing)();
    expect(bed.calls, ['stop']);
    expect(playing.playing, isFalse);
  });

  group('MusicBedCubit', () {
    late MusicBedCubit cubit;
    late MusicBedMute mute;

    MusicBedCubit create() =>
        MusicBedCubit(play(), StopMusicBed(bed, playing), mute);

    setUp(() {
      mute = MusicBedMute();
      cubit = create();
    });

    tearDown(() async {
      if (!cubit.isClosed) await cubit.close();
      binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    });

    test('starts, fades out to listen, comes back and stops', () async {
      await cubit.start();
      expect(cubit.state.audible, isTrue);
      await cubit.fadeOut();
      expect(cubit.state.listening, isTrue);
      await cubit.fadeIn();
      await cubit.stop();
      expect(cubit.state, const MusicBedState());
      expect(bed.calls, ['play', 'stop', 'play', 'stop']);
    });

    test('the next cubit, as the paywall creates, keeps the mute', () async {
      await cubit.start();
      await cubit.setMuted(true);
      await cubit.stop();
      expect(cubit.state, const MusicBedState(muted: true));
      await cubit.close();

      cubit = create();
      expect(cubit.state.muted, isTrue);
      await cubit.start();
      expect(bed.calls, ['play', 'stop']);
      await cubit.setMuted(false);
      expect(bed.calls, ['play', 'stop', 'play']);
      await cubit.close();

      cubit = create();
      expect(cubit.state.muted, isFalse);
    });

    test('fadeOut completes once the bed is silent', () async {
      await cubit.start();
      bed.hold = Completer();
      var silent = false;
      unawaited(cubit.fadeOut().then((_) => silent = true));
      await pumpEventQueue();
      expect(silent, isFalse);
      bed.hold!.complete();
      await pumpEventQueue();
      expect(silent, isTrue);
    });

    test('mute stays across the listening demo', () async {
      await cubit.start();
      await cubit.setMuted(true);
      await cubit.fadeOut();
      await cubit.fadeIn();
      expect(cubit.state.muted, isTrue);
      expect(bed.calls, ['play', 'stop']);
      await cubit.setMuted(false);
      expect(bed.calls, ['play', 'stop', 'play']);
    });

    test('muted before start, the bed waits for unmute', () async {
      await cubit.setMuted(true);
      await cubit.start();
      expect(bed.calls, isEmpty);
      await cubit.setMuted(false);
      expect(bed.calls, ['play']);
    });

    test('unmuted during the listening demo, stays silent', () async {
      await cubit.start();
      await cubit.setMuted(true);
      await cubit.fadeOut();
      await cubit.setMuted(false);
      expect(bed.calls, ['play', 'stop']);
      await cubit.fadeIn();
      expect(bed.calls, ['play', 'stop', 'play']);
    });

    test('a fade out during a play still starting waits for it', () async {
      final reading = Completer<Result<CaptureSession>>();
      when(() => capture.session()).thenAnswer((_) => reading.future);
      unawaited(cubit.start());
      await pumpEventQueue();
      var silent = false;
      unawaited(cubit.fadeOut().then((_) => silent = true));
      await pumpEventQueue();
      expect(bed.calls, isEmpty);
      expect(silent, isFalse);
      reading.complete(const Ok(CaptureSession.none));
      await pumpEventQueue();
      expect(bed.calls, ['play', 'stop']);
      expect(silent, isTrue);
    });

    test('a close during a play still starting stops the bed', () async {
      final reading = Completer<Result<CaptureSession>>();
      when(() => capture.session()).thenAnswer((_) => reading.future);
      unawaited(cubit.start());
      await pumpEventQueue();
      final closing = cubit.close();
      reading.complete(const Ok(CaptureSession.none));
      await closing;
      expect(bed.calls, ['play', 'stop']);
    });

    test('changes made at once ask only for the last', () async {
      unawaited(cubit.start());
      await cubit.fadeOut();
      expect(bed.calls, isEmpty);
    });

    test('stays silent while a night records', () async {
      night(running: true);
      await cubit.start();
      expect(bed.calls, isEmpty);
    });

    test('repeated calls ask nothing more', () async {
      await cubit.start();
      await cubit.start();
      await cubit.fadeIn();
      expect(bed.calls, ['play']);
    });

    test('stops in the background and comes back in front', () async {
      await cubit.start();
      binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      await pumpEventQueue();
      expect(bed.calls, ['play', 'stop']);
      binding
        ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
        ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await pumpEventQueue();
      expect(bed.calls, ['play', 'stop', 'play']);
    });

    test('a failed play is retried on the next fade in', () async {
      bed.result = const Err(UnknownFailure('x'));
      await cubit.start();
      bed.result = const Ok(null);
      await cubit.fadeOut();
      await cubit.fadeIn();
      expect(bed.calls, ['play', 'stop', 'play']);
    });

    test('closing stops a playing bed', () async {
      await cubit.start();
      await cubit.close();
      expect(bed.calls, ['play', 'stop']);
    });

    test('closing a silent bed asks nothing', () async {
      await cubit.close();
      expect(bed.calls, isEmpty);
    });
  });
}
