import 'package:forge_core/forge_core.dart';

import 'bedtime_reminder_plan.dart';
import 'reminder_settings.dart';

abstract interface class ReminderSettingsRepository {
  /// The saved settings, or the defaults when none were saved.
  Future<Result<ReminderSettings>> get();

  Future<Result<void>> save(ReminderSettings settings);

  /// The settings now, then on every change; unreadable ones are the
  /// defaults.
  Stream<ReminderSettings> watch();
}

/// The device's notifications as the bedtime reminder uses them.
abstract interface class BedtimeReminderRepository {
  /// Whether the device lets the app notify.
  Future<Result<bool>> allowed();

  /// Follows a device time zone change.
  Future<Result<void>> refreshTimeZone();

  /// Makes the pending reminders exactly [notices], each with its goal of
  /// [goalMinutes] in its text: schedules what is missing or differs,
  /// cancels the other reminders and leaves equal ones alone. Never
  /// touches another notification, such as a ringing alarm's.
  Future<Result<void>> sync(List<BedtimeNotice> notices, int goalMinutes);
}
