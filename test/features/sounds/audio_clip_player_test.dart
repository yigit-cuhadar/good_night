import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/sounds/data/audio_clip_player.dart';
import 'package:just_waveform/just_waveform.dart';
import 'package:mocktail/mocktail.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

/// Loads wait for the test; a source or voice is the file's name.
class _FakeEngine implements ClipEngine {
  final loads = <String, Completer<Object>>{};
  final init_ = Completer<void>();
  var inits = 0;
  var sessions = 0;
  final played = <(Object, double)>[];
  final stopped = <Object>[];
  final freed = <Object>[];
  final live = <Object>{};
  final held = <Object>{};

  @override
  Future<Waveform> waveform(String file) async => Waveform(
    version: 1,
    flags: 0,
    sampleRate: 16000,
    samplesPerPixel: 160,
    length: 1,
    data: Int16List.fromList([-328, 328]),
  );

  @override
  Future<void> init() {
    inits++;
    return init_.future;
  }

  @override
  Future<void> playbackSession() async => sessions++;

  @override
  Future<Object> load(String file) =>
      (loads[file] = Completer<Object>()).future;

  @override
  Duration length(Object source) => const Duration(seconds: 3);

  @override
  Object play(Object source, double volume) {
    played.add((source, volume));
    live.add(source);
    return source;
  }

  @override
  bool playing(Object voice) => live.contains(voice);

  @override
  bool paused(Object voice) => held.contains(voice);

  @override
  Duration position(Object voice) => Duration.zero;

  @override
  void pause(Object voice, bool paused) =>
      paused ? held.add(voice) : held.remove(voice);

  @override
  Future<void> stop(Object voice) async {
    stopped.add(voice);
    live.remove(voice);
  }

  @override
  Future<void> free(Object source) async => freed.add(source);
}

void main() {
  late _FakeEngine engine;
  late _MockCapture capture;
  late AudioClipPlayer player;

  void night(bool running) =>
      when(() => capture.session())
          .thenAnswer((_) async => Ok(CaptureSession(running: running)));

  setUp(() {
    engine = _FakeEngine()..init_.complete();
    capture = _MockCapture();
    night(false);
    when(() => capture.setSoundsMuted(any(), any()))
        .thenAnswer((_) async => const Ok(null));
    player = AudioClipPlayer(engine, capture);
  });

  tearDown(() => player.dispose());

  test('plays a clip raised to the target loudness', () async {
    final played = player.play('a');
    await pumpEventQueue();
    engine.loads['a']!.complete('a');
    expect((await played).isOk, isTrue);
    // -40 dBFS raised 20 dB.
    final (source, volume) = engine.played.single;
    expect(source, 'a');
    expect(volume, closeTo(10, .01));
    expect(engine.sessions, 1);
    verifyNever(() => capture.setSoundsMuted(any(), any()));
  });

  test('a stop while it loads frees the clip and plays nothing', () async {
    final played = player.play('a');
    await pumpEventQueue();
    await player.stop();
    engine.loads['a']!.complete('a');
    await played;
    expect(engine.played, isEmpty);
    expect(engine.freed, ['a']);
  });

  test('a play while one loads plays only the later clip', () async {
    final first = player.play('a');
    await pumpEventQueue();
    final second = player.play('b');
    await pumpEventQueue();
    engine.loads['a']!.complete('a');
    await first;
    engine.loads['b']!.complete('b');
    await second;
    expect(engine.played.map((p) => p.$1), ['b']);
    expect(engine.freed, ['a']);
  });

  test('two first plays start the engine once', () async {
    engine = _FakeEngine();
    player = AudioClipPlayer(engine, capture);
    final first = player.play('a');
    await pumpEventQueue();
    final second = player.play('b');
    await pumpEventQueue();
    engine.init_.complete();
    await pumpEventQueue();
    engine.loads['b']!.complete('b');
    await Future.wait([first, second]);
    expect(engine.inits, 1);
    expect(engine.loads.keys, ['b']);
  });

  group('while a night records', () {
    setUp(() => night(true));

    test('leaves its session alone and mutes its sound cutting until the '
        'clip stops', () async {
      final played = player.play('a');
      await pumpEventQueue();
      engine.loads['a']!.complete('a');
      await played;
      expect(engine.sessions, 0);
      verify(() => capture.setSoundsMuted(player, true)).called(1);
      verifyNever(() => capture.setSoundsMuted(player, false));
      await player.stop();
      verify(() => capture.setSoundsMuted(player, false)).called(1);
    });

    test('unmutes while the clip is paused', () async {
      final played = player.play('a');
      await pumpEventQueue();
      engine.loads['a']!.complete('a');
      await played;
      await player.pause();
      await player.resume();
      expect(engine.held, isEmpty);
      await player.pause();
      await player.stop();
      verifyInOrder([
        () => capture.setSoundsMuted(player, true),
        () => capture.setSoundsMuted(player, false),
        () => capture.setSoundsMuted(player, true),
        () => capture.setSoundsMuted(player, false),
      ]);
      verifyNever(() => capture.setSoundsMuted(any(), any()));
    });

    test('mutes before a paused clip sounds again', () async {
      final played = player.play('a');
      await pumpEventQueue();
      engine.loads['a']!.complete('a');
      await played;
      await player.pause();
      final muted = Completer<Result<void>>();
      when(() => capture.setSoundsMuted(any(), true))
          .thenAnswer((_) => muted.future);
      final resumed = player.resume();
      await pumpEventQueue();
      expect(engine.held, ['a']);
      await player.pause();
      muted.complete(const Ok(null));
      await resumed;
      expect(engine.held, ['a'], reason: 'paused again meanwhile');
    });

    test('unmutes when it is disposed while the clip plays', () async {
      final played = player.play('a');
      await pumpEventQueue();
      engine.loads['a']!.complete('a');
      await played;
      await player.dispose();
      verifyInOrder([
        () => capture.setSoundsMuted(player, true),
        () => capture.setSoundsMuted(player, false),
      ]);
      expect(engine.stopped, ['a']);
    });

    test('unmutes when the clip fails to load', () async {
      final played = player.play('a');
      await pumpEventQueue();
      engine.loads['a']!.completeError(StateError('bad file'));
      expect((await played).isOk, isFalse);
      verifyInOrder([
        () => capture.setSoundsMuted(player, true),
        () => capture.setSoundsMuted(player, false),
      ]);
    });

    test('unmutes when a stop overtakes it while it loads', () async {
      final played = player.play('a');
      await pumpEventQueue();
      await player.stop();
      engine.loads['a']!.complete('a');
      await played;
      verifyInOrder([
        () => capture.setSoundsMuted(player, true),
        () => capture.setSoundsMuted(player, false),
      ]);
      expect(engine.played, isEmpty);
    });
  });
}
