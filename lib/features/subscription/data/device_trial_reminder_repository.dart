import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/subscription_repositories.dart';

/// [TrialReminderRepository] over the app's local notifications, waiting
/// until they are initialised, on a channel of its own. Its copy is
/// `content/notifications.txt`'s, in the app's language when it is made.
class DeviceTrialReminderRepository implements TrialReminderRepository {
  const DeviceTrialReminderRepository(this._notifications);

  /// Clear of the bedtime reminders' ids (`bedtimeReminderBaseId`).
  static const id = 200;

  /// The payload of a tapped reminder: it opens the app as it is.
  static const payload = 'trial';

  static NotificationChannel get channel => NotificationChannel(
    id: 'trial',
    name: currentLocalizations().subscriptionReminderChannel,
    description: currentLocalizations().subscriptionReminderChannelInfo,
    importance: Importance.defaultImportance,
  );

  final Future<Notifications> _notifications;

  @override
  Future<Result<void>> schedule(DateTime at) async {
    final notifications = await _notifications;
    final l10n = currentLocalizations();
    return notifications.scheduleAt(
      id,
      at,
      title: l10n.subscriptionReminderTitle,
      body: l10n.subscriptionReminderBody,
      payload: payload,
      channel: channel,
    );
  }

  @override
  Future<Result<void>> cancel() async => (await _notifications).cancel(id);
}
