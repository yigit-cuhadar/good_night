import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:go_router/go_router.dart';

import '../features/analytics/domain/analytics.dart';
import '../features/announcements/announcements_module.dart';
import '../features/reminder/data/device_bedtime_reminder_repository.dart';
import '../features/subscription/data/device_trial_reminder_repository.dart';
import 'router.dart';

/// Where a page opens: its location, and whether it is pushed onto the
/// open pages rather than gone to.
typedef Destination = ({String to, bool push});

/// Whether a tap's [payload] is a pushed announcement's: its link, or
/// [AnnouncementsModule.tapPayload] without one. The reminders' taps open
/// the app as it is.
bool isAnnouncementTap(String? payload) =>
    payload == AnnouncementsModule.tapPayload ||
    (payload != null && isAppLink(payload));

/// Whether a tap waits for the app to start: nothing is open yet, or the
/// splash or Could not start is in front.
bool tapWaits(List<String> open) =>
    open.isEmpty ||
    open.last == Routes.splash ||
    open.last == Routes.startFailed;

/// Where a tapped announcement's [payload] leads with the [open] pages
/// ([openLocations]), or null to drop it and stay. Dropped while the user
/// is known not to be [entitled] (the router holds the paywall), and while
/// any open page is outside the app proper: onboarding, the paywall,
/// Account deleted, an account being deleted, Night setup, Sleep mode (the
/// ringing alarm included) or Morning check-in. Otherwise its link when it
/// is one of Journal, Insights, Sounds (with a catalog theme's id, its
/// theme), gone to, or Settings, pushed unless open; anything else,
/// Tonight and the paywall included (an entitled user has nothing to buy),
/// goes to Tonight.
Destination? announcementDestination(
  String payload, {
  required List<String> open,
  required bool? entitled,
}) {
  if (entitled == false || !open.every(_inApp)) return null;
  const tonight = (to: Routes.home, push: false);
  final link = isAppLink(payload) ? Uri.tryParse(payload) : null;
  if (link == null) return tonight;
  return switch (link.path) {
    Routes.journal || Routes.insights => (to: link.path, push: false),
    Routes.sounds => (
      to: switch (link.queryParameters['theme']) {
        final String id when _themeId.hasMatch(id) => Routes.soundsTheme(id),
        _ => Routes.sounds,
      },
      push: false,
    ),
    Routes.settings =>
      open.contains(Routes.settings) ? null : (to: Routes.settings, push: true),
    _ => tonight,
  };
}

/// A catalog theme's id, such as `night_garden`.
final _themeId = RegExp(r'^[A-Za-z0-9_-]{1,64}$');

bool _inApp(String location) =>
    !location.startsWith(Routes.onboarding) &&
    location != Routes.paywall &&
    location != Routes.accountDeleted &&
    location != Routes.accountDelete &&
    location != Routes.nightSetup &&
    location != Routes.sleep &&
    !location.startsWith('/check-in/');

/// The locations of the pages open in [stack], bottom first: those gone to
/// and those pushed above them, so the one in front is last. The stack's
/// own `uri` misses the pushed ones.
List<String> openLocations(RouteMatchList stack) {
  final open = <String>[];
  void visit(List<RouteMatchBase> matches) {
    for (final match in matches) {
      switch (match) {
        case ShellRouteMatch():
          visit(match.matches);
        case RouteMatch():
          open.add(match.matchedLocation);
      }
    }
  }

  visit(stack.matches);
  return open;
}

/// What a tap's [payload] is for `notification_tap`, or null for a tap
/// that is none of the app's notifications.
NotificationKind? notificationKindOf(String? payload) => switch (payload) {
  DeviceBedtimeReminderRepository.payload => NotificationKind.bedtime,
  DeviceTrialReminderRepository.payload => NotificationKind.trial,
  _ when isAnnouncementTap(payload) => NotificationKind.announcement,
  _ => null,
};

/// Logs every tapped notification of the app, and opens the screen of each
/// tapped announcement, a push's or one shown in front of the app
/// ([announcementDestination]): at once, or once the app has started for a
/// tap that launched it. Only the latest tap waits.
class AnnouncementTaps {
  AnnouncementTaps(
    this._router,
    NotificationTaps taps,
    this._entitled,
    Analytics analytics,
  ) {
    _taps = taps.stream.listen((payload) {
      if (notificationKindOf(payload) case final kind?) {
        unawaited(analytics.notificationTap(kind));
      }
      if (!isAnnouncementTap(payload)) return;
      _waiting = payload;
      _open();
    });
    _router.routerDelegate.addListener(_open);
  }

  final GoRouter _router;
  final ValueListenable<bool?> _entitled;
  late final StreamSubscription<String?> _taps;
  String? _waiting;
  var _cancelled = false;

  void _open() {
    final payload = _waiting;
    if (payload == null) return;
    final open = openLocations(_router.routerDelegate.currentConfiguration);
    if (tapWaits(open)) return;
    _waiting = null;
    final destination = announcementDestination(
      payload,
      open: open,
      entitled: _entitled.value,
    );
    if (destination == null) return;
    // Never from inside the router delegate's own notification.
    SchedulerBinding.instance
      ..addPostFrameCallback((_) {
        if (_cancelled) return;
        if (destination.push) {
          unawaited(_router.push(destination.to));
        } else {
          _router.go(destination.to);
        }
      })
      ..ensureVisualUpdate();
  }

  Future<void> cancel() async {
    _cancelled = true;
    _router.routerDelegate.removeListener(_open);
    await _taps.cancel();
  }
}
