import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/announcements.dart';

/// Follows the announcements of the app's language and the user's
/// entitlement for the app's lifetime, once the device lets the app
/// notify. It never asks: the alarm's and the bedtime reminder's asks do.
/// Checked at [start] and on every resume (a system permission dialog
/// ends in one, as does a change in the phone's settings), and followed
/// again when a language is picked or the entitlement changes. A follow
/// that failed or found no push token yet (iOS before APNs) is tried
/// again on the next resume.
class AnnouncementsFollower {
  AnnouncementsFollower(
    this._getAccess,
    this._follow,
    this._entitled, {
    required this._language,
  });

  final GetNotificationAccess _getAccess;
  final FollowAnnouncements _follow;

  /// forge_purchases' entitlement for the router: null while unknown.
  final ValueListenable<bool?> _entitled;

  /// The language code of the app's strings now.
  final String Function() _language;
  AppLifecycleListener? _lifecycle;

  /// Whether the device lets the app notify, as last read; null before.
  bool? _allowed;

  /// The audience followed; null before, and after a follow that did not
  /// take.
  AnnouncementAudience? _followed;
  Future<void> _following = Future.value();

  void start() {
    if (_lifecycle != null) return;
    _lifecycle = AppLifecycleListener(onResume: () => unawaited(_check()));
    pickedLanguage.addListener(_changed);
    _entitled.addListener(_changed);
    unawaited(_check());
  }

  Future<void> _check() async {
    final access = await _getAccess(const NoParams());
    if (access.failureOrNull case final failure?) {
      Log.e('announcements', 'access not read: ${failure.message}');
    }
    _allowed = access.valueOrNull;
    if (_allowed == true) await _queue();
  }

  void _changed() {
    if (_allowed == true) unawaited(_queue());
  }

  /// One follow at a time, so a change never interleaves its topic changes
  /// with an earlier one's.
  Future<void> _queue() => _following = _following.then((_) => _followNow());

  Future<void> _followNow() async {
    final AnnouncementAudience audience = (
      language: _language(),
      entitled: _entitled.value,
    );
    if (_followed == audience) return;
    _followed = audience;
    final result = await _follow(audience);
    if (result case Ok(value: true)) return;
    _followed = null;
    if (result.failureOrNull case final failure?) {
      Log.e('announcements', 'not followed: ${failure.message}');
    }
  }

  Future<void> stop() async {
    if (_lifecycle == null) return;
    pickedLanguage.removeListener(_changed);
    _entitled.removeListener(_changed);
    _lifecycle!.dispose();
    _lifecycle = null;
    await _following;
  }
}
