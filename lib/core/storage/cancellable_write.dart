import 'dart:async';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';

/// Awaits one write to the server at a time, so that [cancel] can end it:
/// offline a Firestore write never ends by itself, nor may a cancelled
/// [UploadTask].
class CancellableWrite {
  Future<void>? _write;
  Completer<void>? _cancelled;

  /// Ends with [write], or throws once cancelled.
  Future<void> run(Future<void> write) async {
    final cancelled = Completer<void>();
    _write = write;
    _cancelled = cancelled;
    try {
      await Future.any<void>([write, cancelled.future]);
    } finally {
      _write = null;
      _cancelled = null;
    }
  }

  /// An upload is cut short; Firestore keeps its write and may still send
  /// it.
  void cancel() {
    if (_write case final UploadTask upload) upload.cancel().ignore();
    _cancelled?.completeError(const UnknownFailure('Write cancelled'));
    _write = null;
    _cancelled = null;
  }
}
