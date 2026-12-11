import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/reminder_settings.dart';
import '../domain/reminder_usecases.dart';
import '../../night/domain/sleep_targets.dart';

/// Keeps the bedtime reminders planned for the app's lifetime: at
/// [start], whenever the reminder's or the alarm's settings or the sleep
/// targets change (the lead time, the switch, the smart window, the goal,
/// the wake time), when a language is picked (the reminders' text is in
/// it), and on resume, after following the device's time zone, as the
/// day, the zone, the permission or the phone's language may have changed
/// meanwhile. Sleep mode plans them again when
/// a night starts or ends.
class BedtimeReminderFollower {
  BedtimeReminderFollower(
    this._watchReminder,
    this._watchAlarm,
    this._watchTargets,
    this._refreshTimeZone,
    this._sync,
  );

  final WatchReminderSettings _watchReminder;
  final WatchAlarmSettings _watchAlarm;
  final WatchSleepTargets _watchTargets;
  final RefreshReminderTimeZone _refreshTimeZone;
  final SyncBedtimeReminder _sync;
  StreamSubscription<ReminderSettings>? _reminder;
  StreamSubscription<AlarmSettings>? _alarm;
  StreamSubscription<UserTargets>? _targets;
  AppLifecycleListener? _lifecycle;

  /// Each watch gives its settings at once, which plans the reminders.
  void start() {
    _reminder ??= _watchReminder().listen((_) => _resync());
    _alarm ??= _watchAlarm().listen((_) => _resync());
    _targets ??= _watchTargets().listen((_) => _resync());
    if (_lifecycle == null) pickedLanguage.addListener(_resync);
    _lifecycle ??= AppLifecycleListener(onResume: _resumed);
  }

  Future<void> _resumed() async {
    final zone = await _refreshTimeZone();
    if (zone.failureOrNull case final failure?) {
      Log.e('reminder', 'time zone not refreshed: ${failure.message}');
    }
    await _resync();
  }

  Future<void> _resync() async {
    final result = await _sync();
    if (result.failureOrNull case final failure?) {
      Log.e('reminder', 'reminders not planned: ${failure.message}');
    }
  }

  Future<void> stop() async {
    if (_lifecycle != null) pickedLanguage.removeListener(_resync);
    _lifecycle?.dispose();
    _lifecycle = null;
    await _reminder?.cancel();
    await _alarm?.cancel();
    await _targets?.cancel();
    _reminder = null;
    _alarm = null;
    _targets = null;
  }
}
