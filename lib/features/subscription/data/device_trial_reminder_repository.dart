import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../domain/subscription_repositories.dart';

/// [TrialReminderRepository] over the app's local notifications, waiting
/// until they are initialised, on a channel of its own. Its copy is
/// `content/notifications.txt`'s.
class DeviceTrialReminderRepository implements TrialReminderRepository {
  const DeviceTrialReminderRepository(this._notifications);

  /// Clear of the bedtime reminders' ids (`bedtimeReminderBaseId`).
  static const id = 200;

  /// The payload of a tapped reminder: it opens the app as it is.
  static const payload = 'trial';

  static const channel = NotificationChannel(
    id: 'trial',
    name: 'Trial reminder',
    description: 'A note the day before your free trial ends.',
    importance: Importance.defaultImportance,
  );

  final Future<Notifications> _notifications;

  @override
  Future<Result<void>> schedule(DateTime at) async =>
      (await _notifications).scheduleAt(
        id,
        at,
        title: 'Your free trial ends tomorrow',
        body: 'Nothing is charged if you cancel today.',
        payload: payload,
        channel: channel,
      );

  @override
  Future<Result<void>> cancel() async => (await _notifications).cancel(id);
}
