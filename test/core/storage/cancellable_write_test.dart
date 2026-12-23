import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/storage/cancellable_write.dart';

import 'fake_upload_task.dart';

void main() {
  late CancellableWrite writes;
  late FakeUploadTask task;

  setUp(() {
    writes = CancellableWrite();
    task = FakeUploadTask();
  });

  test('ends as its task does', () async {
    final run = writes.run(task);
    task.finish();
    await run;
    final failing = FakeUploadTask();
    final failed = writes.run(failing);
    failing.fail(StateError('refused'));
    await expectLater(failed, throwsStateError);
  });

  test('throws once cancelled, though its task never ends', () async {
    final run = writes.run(task);
    writes.cancel();
    await expectLater(run, throwsA(isA<UnknownFailure>()));
    expect(task.cancelled, isTrue);
  });

  test('throws once cancelled, though a Firestore write never ends', () async {
    final run = writes.run(Completer<void>().future);
    writes.cancel();
    await expectLater(run, throwsA(isA<UnknownFailure>()));
  });

  test('cancelling with nothing under way does nothing, and the next write '
      'runs', () async {
    writes.cancel();
    final run = writes.run(task);
    task.finish();
    await run;
    writes.cancel();
    expect(task.cancelled, isFalse);
  });
}
