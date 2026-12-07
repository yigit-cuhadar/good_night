import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/health_usecases.dart';

/// Imports the health store's nights when the app starts and each time it
/// comes back to the foreground; one run at a time.
class HealthImportTrigger {
  HealthImportTrigger(this._import);

  final ImportHealthNights _import;
  AppLifecycleListener? _listener;
  Future<void>? _running;

  void start() {
    _listener ??= AppLifecycleListener(onResume: run);
    run();
  }

  void run() => _running ??= _run().whenComplete(() => _running = null);

  Future<void> _run() async {
    final result = await _import();
    switch (result) {
      case Ok(value: final saved) when saved > 0:
        Log.d('health', 'Imported $saved nights');
      case Err(:final failure):
        Log.d('health', 'Import failed: ${failure.message}');
      case Ok():
        break;
    }
  }

  void dispose() => _listener?.dispose();
}
