import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../domain/bedtime_reminder_plan.dart';
import '../domain/reminder_repositories.dart';

/// A reminder's title and body for its bed time and the sleep goal.
typedef BedtimeReminderText = ({String title, String body}) Function(
  DateTime bed,
  int goalMinutes,
);

/// [BedtimeReminderRepository] over the app's local notifications, waiting
/// until they are initialised. The reminders are the one-offs from
/// [bedtimeReminderBaseId], so syncing them leaves every other
/// notification alone.
class DeviceBedtimeReminderRepository implements BedtimeReminderRepository {
  const DeviceBedtimeReminderRepository(this._notifications, this._text);

  /// The payload of a tapped reminder.
  static const payload = 'bedtime';

  final Future<Notifications> _notifications;
  final BedtimeReminderText _text;

  @override
  Future<Result<bool>> allowed() async =>
      (await (await _notifications).status()).map(
        (permission) => permission == NotificationPermission.granted,
      );

  @override
  Future<Result<void>> refreshTimeZone() async =>
      (await (await _notifications).refreshTimeZone()).map((_) {});

  @override
  Future<Result<void>> sync(
    List<BedtimeNotice> notices,
    int goalMinutes,
  ) async => (await _notifications).sync(
    bedtimeReminderBaseId,
    count: bedtimeReminderEvenings,
    wanted: [
      for (final notice in notices)
        if (_text(notice.bed, goalMinutes) case (:final title, :final body))
          OneOffNotification(
            notice.id,
            notice.at,
            title: title,
            body: body,
            payload: payload,
          ),
    ],
  );
}
