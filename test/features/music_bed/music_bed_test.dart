import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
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

  test('StopMusicBed stops', () async {
    await StopMusicBed(bed)();
    expect(bed.calls, ['stop']);
  });

  group('MusicBedCubit', () {
    late MusicBedCubit cubit;

    setUp(() {
      cubit = MusicBedCubit(PlayMusicBed(bed, capture), StopMusicBed(bed));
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
