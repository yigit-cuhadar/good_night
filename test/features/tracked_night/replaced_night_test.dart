import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/sounds/domain/night_sounds_lock.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/tracked_night/domain/replaced_night.dart';
import 'package:good_night/features/training/domain/training_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'night_logs.dart';

class _MockNights extends Mock implements NightRepository {}

class _MockEvents extends Mock implements SoundEventRepository {}

class _MockBackUp extends Mock implements BackUpClips {}

class _MockCapture extends Mock implements NightCaptureRepository {}

class _MockTraining extends Mock implements NightTrainingHold {}

void main() {
  const mistakenLog = '/nights/night-20261205-230000.jsonl';
  const nightLog = '/nights/night-20261205-233000.jsonl';

  late _MockNights nights;
  late _MockEvents events;
  late _MockBackUp backUp;
  late _MockCapture capture;
  late _MockTraining training;
  late NightSoundsLock lock;
  late DropReplacedNight drop;

  // Its session began at 23:00 UTC, as [mistakenLog]'s did.
  final replaced = phoneNight(epochs: 2);
  final day = replaced.day;

  setUpAll(() => registerFallbackValue(DateTime(2026)));

  setUp(() {
    nights = _MockNights();
    events = _MockEvents();
    backUp = _MockBackUp();
    capture = _MockCapture();
    training = _MockTraining();
    lock = NightSoundsLock();
    drop = DropReplacedNight(nights, events, backUp, capture, training, lock);
    when(() => nights.get(day)).thenAnswer((_) async => Ok(manualNight(day)));
    when(() => events.deleteNight(any()))
        .thenAnswer((_) async => const Ok(null));
    when(() => backUp()).thenAnswer((_) async => const Ok(null));
    when(() => training.drop(any())).thenAnswer((_) async {});
    when(() => capture.logStarts()).thenAnswer(
      (_) async => Ok({
        mistakenLog: DateTime.utc(2026, 12, 5, 23),
        nightLog: DateTime.utc(2026, 12, 5, 23, 30),
      }),
    );
    when(() => capture.deleteLog(any()))
        .thenAnswer((_) async => const Ok(null));
  });

  void verifySoundsStay() {
    verifyNever(() => events.deleteNight(any()));
    verifyNever(() => training.drop(any()));
    verifyNever(() => backUp());
  }

  test('its sounds, their backup, what waits for training and its own log '
      'go', () async {
    await drop(replaced);
    verify(() => events.deleteNight(day)).called(1);
    verify(() => backUp()).called(1);
    verify(() => training.drop(day)).called(1);
    verify(() => capture.deleteLog(mistakenLog)).called(1);
    verifyNever(() => capture.deleteLog(nightLog));
  });

  test("the sounds of a night kept meanwhile stay: they are the day's "
      'now', () async {
    final keeping = Completer<void>();
    // A night being kept: it writes its sounds and saves under the lock.
    final kept = lock.hold(() async {
      await keeping.future;
      when(() => nights.get(day)).thenAnswer((_) async => Ok(phoneNight()));
    });
    final dropped = drop(replaced);
    await pumpEventQueue();
    verifyNever(() => events.deleteNight(any()));
    keeping.complete();
    await kept;
    await dropped;
    verifySoundsStay();
    verify(() => capture.deleteLog(mistakenLog)).called(1);
  });

  test('sounds go when the day was taken by a night of another '
      'phone', () async {
    when(() => nights.get(day))
        .thenAnswer((_) async => Ok(phoneNight().onDevice(null)));
    await drop(replaced);
    verify(() => events.deleteNight(day)).called(1);
  });

  test('nothing goes of a night the phone did not hear', () async {
    await drop(manualNight(day));
    await drop.whileKeeping(manualNight(day));
    verifySoundsStay();
    verifyNever(() => capture.deleteLog(any()));
  });

  test('sounds and logs that cannot be deleted fail nothing', () async {
    when(() => events.deleteNight(any()))
        .thenAnswer((_) async => const Err(UnknownFailure('db')));
    when(() => capture.logStarts())
        .thenAnswer((_) async => const Err(UnknownFailure('disk')));
    await drop.whileKeeping(replaced);
    verifyNever(() => backUp());
  });
}
