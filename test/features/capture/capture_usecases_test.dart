import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/capture/domain/night_capture_repository.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockCapture extends Mock implements NightCaptureRepository {}

class _MockNights extends Mock implements NightRepository {}

void main() {
  late _MockCapture capture;
  late _MockNights nights;
  final deletedStart = DateTime.utc(2026, 12, 5, 23);
  const deleted = '/nights/night-20261205-230000.jsonl';
  const kept = '/nights/night-20261204-230000.jsonl';

  setUp(() {
    capture = _MockCapture();
    nights = _MockNights();
    when(() => nights.deletedPhoneStarts())
        .thenAnswer((_) async => Ok([deletedStart]));
    when(() => capture.logStarts()).thenAnswer(
      (_) async => Ok({
        // Its start as the log writes it, with its local offset.
        deleted: DateTime.parse('2026-12-06T02:00:00.000+03:00'),
        kept: DateTime.utc(2026, 12, 4, 23),
      }),
    );
    when(() => capture.deleteLog(any()))
        .thenAnswer((_) async => const Ok(null));
  });

  group('PurgeDeletedNightLogs', () {
    test('deletes the logs of deleted nights, known by their start', () async {
      final gone = await PurgeDeletedNightLogs(capture, nights)();
      expect(gone.valueOrNull, [deleted]);
      verify(() => capture.deleteLog(deleted)).called(1);
      verifyNever(() => capture.deleteLog(kept));
    });

    test('gives a log it could not delete, to be left alone', () async {
      when(() => capture.deleteLog(deleted))
          .thenAnswer((_) async => const Err(UnknownFailure('disk')));
      expect((await PurgeDeletedNightLogs(capture, nights)()).valueOrNull, [
        deleted,
      ]);
    });

    test('reads no log while no phone night was deleted', () async {
      when(() => nights.deletedPhoneStarts())
          .thenAnswer((_) async => const Ok([]));
      expect((await PurgeDeletedNightLogs(capture, nights)()).valueOrNull, []);
      verifyNever(() => capture.logStarts());
    });

    test('fails when the store cannot say', () async {
      when(() => nights.deletedPhoneStarts())
          .thenAnswer((_) async => const Err(UnknownFailure('db')));
      expect(
        (await PurgeDeletedNightLogs(capture, nights)()).failureOrNull,
        isA<UnknownFailure>(),
      );
      verifyNever(() => capture.deleteLog(any()));
    });
  });
}
