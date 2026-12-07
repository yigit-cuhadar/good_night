import 'package:flutter/widgets.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/health_usecases.dart';

/// Imports the health store's nights when the app starts and each time it
/// comes back to the foreground; [ImportHealthNights] runs one at a time.
class HealthImportTrigger {
  HealthImportTrigger(this._import);

  final ImportHealthNights _import;
  AppLifecycleListener? _listener;

  void start() {
    _listener ??= AppLifecycleListener(onResume: run);
    run();
  }

  Future<void> run() async {
    switch (await _import()) {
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
