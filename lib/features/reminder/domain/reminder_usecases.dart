import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_settings_repository.dart';
import '../../capture/domain/night_capture_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'bedtime_reminder_plan.dart';
import 'reminder_repositories.dart';
import 'reminder_settings.dart';

class GetReminderSettings implements UseCase<ReminderSettings, NoParams> {
  const GetReminderSettings(this._settings);
  final ReminderSettingsRepository _settings;

  @override
  Future<Result<ReminderSettings>> call([NoParams params = const NoParams()]) =>
      _settings.get();
}

class SaveReminderSettings implements UseCase<void, ReminderSettings> {
  const SaveReminderSettings(this._settings);
  final ReminderSettingsRepository _settings;

  @override
  Future<Result<void>> call(ReminderSettings params) => _settings.save(params);
}

class WatchReminderSettings {
  const WatchReminderSettings(this._settings);
  final ReminderSettingsRepository _settings;

  Stream<ReminderSettings> call() => _settings.watch();
}

/// The target bed time ([targetBedTime]) from the sleep targets and
/// Settings' smart window, now and whenever the window changes. Targets
/// that cannot be read give nothing until the next change.
class WatchTargetBedTime {
  const WatchTargetBedTime(this._targets, this._alarm);
  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _alarm;

  Stream<int> call() => _alarm.watch().asyncExpand((alarm) async* {
    final targets = (await _targets.get()).valueOrNull;
    if (targets != null) yield targetBedTime(targets, alarm.window);
  });
}

class RefreshReminderTimeZone implements UseCase<void, NoParams> {
  const RefreshReminderTimeZone(this._reminders);
  final BedtimeReminderRepository _reminders;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _reminders.refreshTimeZone();
}

/// Plans the bedtime reminders again ([planBedtimeReminders]) from the
/// reminder's settings, whether notifications are allowed, the sleep
/// targets, Settings' smart window and the running night, and makes the
/// pending ones match. Unreadable reminder or alarm settings are the
/// defaults, and an unknown night is none; when the permission or the
/// targets are unknown, the pending reminders stay as they are.
///
/// Calls run one after another, each on the inputs of its own time, so an
/// older plan never lands after a newer one: register one instance.
class SyncBedtimeReminder implements UseCase<void, NoParams> {
  SyncBedtimeReminder(
    this._settings,
    this._reminders,
    this._targets,
    this._alarm,
    this._capture, {
    this._now = DateTime.now,
  });

  final ReminderSettingsRepository _settings;
  final BedtimeReminderRepository _reminders;
  final SleepTargetsRepository _targets;
  final AlarmSettingsRepository _alarm;
  final NightCaptureRepository _capture;
  final DateTime Function() _now;
  Future<Result<void>> _queue = Future.value(const Ok(null));

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _queue = _queue.then((_) => _sync());

  /// Never throws, so one failure does not hold back the calls after it.
  Future<Result<void>> _sync() async => switch (await guard(_plan)) {
    Ok(:final value) => value,
    Err(:final failure) => Err(failure),
  };

  Future<Result<void>> _plan() async {
    final bool allowed;
    switch (await _reminders.allowed()) {
      case Ok(:final value):
        allowed = value;
      case Err(:final failure):
        return Err(failure);
    }
    final SleepTargets targets;
    switch (await _targets.get()) {
      case Ok(:final value):
        targets = value;
      case Err(:final failure):
        return Err(failure);
    }
    final settings =
        (await _settings.get()).valueOrNull ?? const ReminderSettings();
    final window =
        ((await _alarm.get()).valueOrNull ?? const AlarmSettings()).window;
    final session = (await _capture.session()).valueOrNull;
    final notices = planBedtimeReminders(
      settings: settings,
      allowed: allowed,
      targets: targets,
      window: window,
      nightStartedAt: session != null && session.running
          ? session.startedAt
          : null,
      now: _now(),
    );
    return _reminders.sync(notices, targets.goalMinutes);
  }
}
