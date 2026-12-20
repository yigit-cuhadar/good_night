import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:go_router/go_router.dart';

import 'announcement_taps.dart';
import 'router.dart';

/// Opens the Sounds tab for each tap on the sounds' lock screen
/// ([taps]): at once, or once the app has started for a tap that launched
/// it. Only where an announcement's Sounds link would go
/// ([announcementDestination]): never over onboarding, the paywall, Night
/// setup, Sleep mode (so a night stays on it) or Morning check-in.
class SoundsActivityTaps {
  SoundsActivityTaps(this._router, Stream<void> taps, this._entitled) {
    _taps = taps.listen((_) {
      _waiting = true;
      _open();
    });
    _router.routerDelegate.addListener(_open);
  }

  final GoRouter _router;
  final ValueListenable<bool?> _entitled;
  late final StreamSubscription<void> _taps;
  var _waiting = false;
  var _cancelled = false;

  void _open() {
    if (!_waiting) return;
    final open = openLocations(_router.routerDelegate.currentConfiguration);
    if (tapWaits(open)) return;
    _waiting = false;
    final destination = announcementDestination(
      Routes.sounds,
      open: open,
      entitled: _entitled.value,
    );
    if (destination == null) return;
    // Never from inside the router delegate's own notification.
    SchedulerBinding.instance
      ..addPostFrameCallback((_) {
        if (!_cancelled) _router.go(destination.to);
      })
      ..ensureVisualUpdate();
  }

  Future<void> cancel() async {
    _cancelled = true;
    _router.routerDelegate.removeListener(_open);
    await _taps.cancel();
  }
}
