import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/capture/data/device_night_capture_repository.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/capture/domain/sound_model_repository.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:mocktail/mocktail.dart';

class _MockNightCapture extends Mock implements NightCapture {}

class _MockCapture extends Mock implements NightCaptureRepository {}

void main() {
  group('roomDb', () {
    test('adds the offset to dBFS', () {
      expect(roomDb(-60), 34);
      expect(roomDb(-34), 60);
      expect(roomDb(0), roomDbOffset);
    });

    test('never goes below 0, silence included', () {
      expect(roomDb(-120), 0);
      expect(roomDb(-94), 0);
    });
  });

  test('ListenToRoom gives the levels as dB and keeps the kinds', () async {
    final capture = _MockCapture();
    when(() => capture.listen()).thenAnswer(
      (_) => Stream.fromIterable([
        const RoomMoment(level: -60),
        const RoomMoment(level: -30, kinds: {SoundKind.cough}),
      ]),
    );
    expect(await ListenToRoom(capture)().toList(), [
      const RoomMoment(level: 34),
      const RoomMoment(level: 64, kinds: {SoundKind.cough}),
    ]);
  });

  group('DeviceNightCaptureRepository.listen', () {
    late _MockNightCapture capture;
    late AppDatabase db;
    late DeviceNightCaptureRepository repository;

    setUp(() {
      capture = _MockNightCapture();
      db = AppDatabase(NativeDatabase.memory());
      repository = DeviceNightCaptureRepository(
        capture,
        db,
        _NoSoundModels(),
        folder: () async => '',
        notification: () => const CaptureNotification(
          channelName: '',
          title: '',
          androidIcon: '',
        ),
        share: (_) async {},
        android: false,
      );
    });

    tearDown(() => db.close());

    test('names the kinds heard as sound kinds', () async {
      when(() => capture.listen()).thenAnswer(
        (_) => Stream.fromIterable([
          const Listening(level: -50),
          const Listening(
            level: -40,
            kinds: {
              HeardKind.snoring: .7,
              HeardKind.cough: .6,
              HeardKind.speech: .9,
            },
          ),
        ]),
      );
      expect(await repository.listen().toList(), [
        const RoomMoment(level: -50),
        const RoomMoment(
          level: -40,
          kinds: {SoundKind.snoring, SoundKind.cough, SoundKind.speech},
        ),
      ]);
    });

    Future<Object?> endOf(Object error) async {
      when(() => capture.listen()).thenAnswer(
        (_) =>
            Stream.fromIterable([const Listening(level: -50)])
                .followedBy(Stream.error(error)),
      );
      final levels = <double>[];
      Object? ended;
      final done = Completer<void>();
      repository.listen().listen(
        (moment) => levels.add(moment.level),
        onError: (Object e) => ended = e,
        onDone: done.complete,
      );
      await done.future;
      expect(levels, [-50]);
      return ended;
    }

    for (final (code, reason) in [
      (NightCaptureError.alreadyRunning, CaptureFailureReason.alreadyRunning),
      (
        NightCaptureError.microphoneDenied,
        CaptureFailureReason.microphoneDenied,
      ),
    ]) {
      test('ends with ${reason.name}', () async {
        final ended = await endOf(NightCaptureException(code));
        expect(ended, isA<CaptureFailure>());
        expect((ended! as CaptureFailure).reason, reason);
      });
    }

    test('ends with an unknown failure otherwise', () async {
      expect(
        await endOf(MissingPluginException('listen')),
        isA<UnknownFailure>(),
      );
    });
  });
}

extension on Stream<Listening> {
  Stream<Listening> followedBy(Stream<Listening> next) async* {
    yield* this;
    yield* next;
  }
}

class _NoSoundModels implements SoundModelRepository {
  @override
  Future<Result<SoundModel?>> kept() async => const Ok(null);

  @override
  Future<Result<SoundModel?>> update() async => const Ok(null);
}
