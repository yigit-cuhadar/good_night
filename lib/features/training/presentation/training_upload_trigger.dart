import 'package:flutter/widgets.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/training_usecases.dart';

/// Uploads the queued nights to the training store when [start] is called
/// and each time the app comes back to the foreground;
/// [UploadTrainingNights] runs one at a time.
class TrainingUploadTrigger {
  TrainingUploadTrigger(this._upload);

  final UploadTrainingNights _upload;
  AppLifecycleListener? _listener;

  void start() {
    _listener ??= AppLifecycleListener(onResume: run);
    run();
  }

  Future<void> run() async {
    switch (await _upload()) {
      case Ok(value: final files) when files > 0:
        Log.d('training', 'Uploaded $files files');
      case Err(:final failure):
        Log.d('training', 'Upload failed: ${failure.message}');
      case Ok():
        break;
    }
  }

  void dispose() => _listener?.dispose();
}
