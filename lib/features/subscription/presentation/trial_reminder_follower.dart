import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import '../domain/subscription_usecases.dart';

/// Keeps the trial reminder matching the signed-in user's entitlement for
/// the app's lifetime, from [start]: no entitlement takes it away, one not
/// known yet changes nothing.
class TrialReminderFollower {
  TrialReminderFollower(this._entitlement, this._sync);

  final EntitlementCubit _entitlement;
  final SyncTrialReminder _sync;
  StreamSubscription<EntitlementState>? _subscription;

  void start() {
    if (_subscription != null) return;
    _subscription = _entitlement.stream.listen(_follow);
    _follow(_entitlement.state);
  }

  Future<void> _follow(EntitlementState state) async {
    final entitlement = switch (state) {
      EntitlementActive(:final entitlement) => entitlement,
      EntitlementInactive() => const Entitlement.none(),
      EntitlementUnknown() => null,
    };
    if (entitlement == null) return;
    if (await _sync(entitlement) case Err(:final failure)) {
      Log.e('purchases', 'Trial reminder not set', failure);
    }
  }

  Future<void> stop() async {
    await _subscription?.cancel();
    _subscription = null;
  }
}
