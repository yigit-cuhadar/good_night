import 'dart:async';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_test/flutter_test.dart';

/// An upload that ends when told to; cancelled, never, as the plugin's may.
class FakeUploadTask extends Fake implements UploadTask {
  final _done = Completer<TaskSnapshot>();
  bool cancelled = false;

  void finish() => _done.complete(_FakeSnapshot());

  void fail(Object error) => _done.completeError(error);

  @override
  Future<bool> cancel() async => cancelled = true;

  @override
  Future<S> then<S>(
    FutureOr<S> Function(TaskSnapshot) onValue, {
    Function? onError,
  }) => _done.future.then(onValue, onError: onError);
}

class _FakeSnapshot extends Fake implements TaskSnapshot {}
