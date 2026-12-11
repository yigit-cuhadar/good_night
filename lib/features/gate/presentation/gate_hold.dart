import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_app_gate/forge_app_gate.dart';

/// Whether the app gate waits with [open], the open pages' locations,
/// bottom first: until the router shows a page and while it is still at its
/// splash (where a night running at launch may open), in Sleep mode (a tracked night, its ringing
/// alarm and the check-in that follows it) and in Morning check-in.
bool holdsGate(List<String> open) =>
    open.isEmpty ||
    open.any(
      (location) =>
          location == '/splash' ||
          location == '/sleep' ||
          location.startsWith('/check-in/'),
    );

/// [holdsGate] for the router's pages, followed on every change of
/// [navigation]; `AppGate`'s `hold`, so the gate applies as they close.
class GateHold extends ValueNotifier<bool> {
  GateHold(this._navigation, this._open) : super(holdsGate(_open())) {
    _navigation.addListener(_update);
  }

  final Listenable _navigation;
  final List<String> Function() _open;

  void _update() => value = holdsGate(_open());

  @override
  void dispose() {
    _navigation.removeListener(_update);
    super.dispose();
  }
}

/// Whether the gate's status closes the app (an update required or
/// maintenance), for the router: the paywall waits while it does.
class GateClosed extends ValueNotifier<bool> {
  GateClosed(AppGateCubit gate) : super(_closed(gate.state)) {
    _subscription = gate.stream.listen((state) => value = _closed(state));
  }

  late final StreamSubscription<AppGateState> _subscription;

  static bool _closed(AppGateState state) => switch (state.status) {
    UpdateRequired() || Maintenance() => true,
    AppOpen() || UpdateRecommended() => false,
  };

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
