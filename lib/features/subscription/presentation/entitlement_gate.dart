import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_purchases/forge_purchases.dart';

/// Whether the signed-in user is entitled, for the router: null while the
/// store has not answered for this user, which never blocks. That is
/// forge_purchases' `EntitlementUnknown`, and any state while the store's
/// user is not [_identified] as the signed-in one
/// (`PurchaserSession.identified`): an answer for nobody is no lapse.
class EntitlementGate extends ValueNotifier<bool?> {
  EntitlementGate(this._entitlement, this._identified) : super(null) {
    _update();
    _subscription = _entitlement.stream.listen((_) => _update());
    _identified.addListener(_update);
  }

  final EntitlementCubit _entitlement;
  final ValueListenable<bool> _identified;
  late final StreamSubscription<EntitlementState> _subscription;

  void _update() => value = !_identified.value
      ? null
      : switch (_entitlement.state) {
          EntitlementUnknown() => null,
          EntitlementInactive() => false,
          EntitlementActive() => true,
        };

  @override
  void dispose() {
    _identified.removeListener(_update);
    _subscription.cancel();
    super.dispose();
  }
}
