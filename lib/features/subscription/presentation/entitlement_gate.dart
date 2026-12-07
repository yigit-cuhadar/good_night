import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_purchases/forge_purchases.dart';

/// Whether the user is entitled, for the router: null while the store has
/// not answered for this user, which never blocks (forge_purchases'
/// `EntitlementUnknown`).
class EntitlementGate extends ValueNotifier<bool?> {
  EntitlementGate(EntitlementCubit entitlement)
    : super(_entitled(entitlement.state)) {
    _subscription = entitlement.stream.listen(
      (state) => value = _entitled(state),
    );
  }

  late final StreamSubscription<EntitlementState> _subscription;

  static bool? _entitled(EntitlementState state) => switch (state) {
    EntitlementUnknown() => null,
    EntitlementInactive() => false,
    EntitlementActive() => true,
  };

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
