import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/music_bed/data/soundscape_music_bed.dart';
import 'package:good_night/features/music_bed/domain/music_bed_repository.dart';
import 'package:good_night/features/music_bed/domain/music_bed_usecases.dart';
import 'package:good_night/features/music_bed/presentation/music_bed_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

/// Records the calls; each completes when [hold] lets it.
class _FakeBed implements MusicBedRepository {
  final calls = <String>[];
  Completer<void>? hold;
  Result<void> result = const Ok(null);

  Future<Result<void>> _call(String name) async {
    calls.add(name);
    await hold?.future;
    return result;
  }

  @override
  Future<Result<void>> play() => _call('play');

  @override
  Future<Result<void>> stop() => _call('stop');
}

class _FakeAudio implements BedAudio {
  final calls = <String>[];

  @override
  Future<void> take() async => calls.add('take');

  @override
  Future<void> giveUp() async => calls.add('giveUp');
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeBed bed;
  late _MockCapture capture;

  void night({required bool running}) =>
      when(() => capture.session())
          .thenAnswer((_) async => Ok(CaptureSession(running: running)));

  setUp(() {
    bed = _FakeBed();
    capture = _MockCapture();
    night(running: false);
  });

  group('PlayMusicBed', () {
    test('plays with no night recording', () async {
      expect(await PlayMusicBed(bed, capture)(), isA<Ok<void>>());
      expect(bed.calls, ['play']);
    });

    test('stays silent while a night records', () async {
      night(running: true);
      expect(await PlayMusicBed(bed, capture)(), isA<Ok<void>>());
      expect(bed.calls, isEmpty);
    });

    test('stays silent when the night session cannot be read', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      await PlayMusicBed(bed, capture)();
      expect(bed.calls, isEmpty);
    });
  });

  group('MusicBedSession', () {
    late _FakeAudio audio;

    setUp(() => audio = _FakeAudio());

    test('takes the session and gives it up', () async {
      final session = MusicBedSession(audio, capture);
      await session.activate();
      await session.deactivate();
      expect(audio.calls, ['take', 'giveUp']);
    });

    test('leaves the session alone while a night records', () async {
      final session = MusicBedSession(audio, capture);
      await session.activate();
      night(running: true);
      await session.deactivate();
      expect(audio.calls, ['take']);
    });

    test('leaves it alone when the night session cannot be read', () async {
      when(() => capture.session())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      final session = MusicBedSession(audio, capture);
      await session.activate();
      await session.deactivate();
      expect(audio.calls, isEmpty);
    });
  });

  test('StopMusicBed stops', () async {
    await StopMusicBed(bed)();
    expect(bed.calls, ['stop']);
  });

  group('MusicBedCubit', () {
    late MusicBedCubit cubit;
    late MusicBedMute mute;

    MusicBedCubit create() =>
        MusicBedCubit(PlayMusicBed(bed, capture), StopMusicBed(bed), mute);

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
