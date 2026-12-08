import 'package:flutter/widgets.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding_usecases.dart';

/// Writes a profile still due ([RetryProfile]) when [start] is called, once
/// someone is signed in, and each time the app comes back to the
/// foreground; one run at a time.
class ProfileRetryTrigger {
  ProfileRetryTrigger(this._retry, this._currentUser);

  final RetryProfile _retry;
  final GetCurrentUser _currentUser;
  AppLifecycleListener? _listener;
  Future<void>? _running;

  void start() {
    _listener ??= AppLifecycleListener(onResume: run);
    run();
  }

  Future<void> run() => _running ??= _run().whenComplete(() => _running = null);

  Future<void> _run() async {
    final uid = _currentUser()?.id;
    if (uid == null) return;
    switch (await _retry(uid)) {
      case Ok(value: true):
        Log.d('profile', 'Profile written on retry');
      case Err(:final failure):
        Log.e('profile', 'profile not kept on retry: ${failure.message}');
      case Ok():
        break;
    }
  }

  void dispose() => _listener?.dispose();
}
