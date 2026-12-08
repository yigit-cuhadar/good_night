import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/training/domain/training_entities.dart';

void main() {
  final queuedAt = DateTime.utc(2026, 12, 6, 8);
  TrainingUpload upload({
    TrainingAudio audio = TrainingAudio.pending,
    DateTime? manifestUploadedAt,
  }) => TrainingUpload(
    day: DateTime.utc(2026, 12, 6),
    queuedAt: queuedAt,
    audio: audio,
    manifestUploadedAt: manifestUploadedAt,
  );

  test('goes over Wi-Fi at once, over cellular after three days', () {
    final row = upload();
    expect(row.mayUploadOver(NetworkKind.unmetered, queuedAt), isTrue);
    expect(row.mayUploadOver(NetworkKind.none, queuedAt), isFalse);
    final cellular = queuedAt.add(const Duration(days: 3));
    expect(
      row.mayUploadOver(
        NetworkKind.cellular,
        cellular.subtract(const Duration(seconds: 1)),
      ),
      isFalse,
    );
    expect(row.mayUploadOver(NetworkKind.cellular, cellular), isTrue);
  });

  test('a manifest stays open seven days; done once closed and no '
      'segments wait', () {
    final at = DateTime.utc(2026, 12, 6, 9);
    final closed = at.add(const Duration(days: 7));
    final sent = upload(audio: TrainingAudio.uploaded, manifestUploadedAt: at);
    expect(
      sent.manifestOpenAt(closed.subtract(const Duration(seconds: 1))),
      isTrue,
    );
    expect(sent.manifestOpenAt(closed), isFalse);
    expect(sent.doneAt(closed), isTrue);
    expect(upload(manifestUploadedAt: at).doneAt(closed), isFalse);
    expect(upload(audio: TrainingAudio.none).doneAt(closed), isFalse);
  });

  test('trainingDay is yyyy-mm-dd', () {
    expect(trainingDay(DateTime.utc(2026, 1, 5)), '2026-01-05');
  });
}
