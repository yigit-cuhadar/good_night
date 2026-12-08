import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/account_deleted.dart';

/// Whether Account deleted shows, for the router; null until first read,
/// false when unreadable.
class AccountDeletedGate extends ValueNotifier<bool?> {
  AccountDeletedGate(WatchAccountDeleted watch) : super(null) {
    _subscription = watch().listen(
      (deleted) => value = deleted,
      onError: (Object error, StackTrace stack) {
        Log.e('account', 'deletion mark not read', error, stack);
        value ??= false;
      },
    );
  }

  late final StreamSubscription<void> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
