import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../announcements/announcements_module.dart';
import '../../core/widgets/gn_time_format.dart';
import 'data/device_bedtime_reminder_repository.dart';
import 'data/drift_reminder_settings_repository.dart';
import 'domain/reminder_repositories.dart';
import 'domain/reminder_usecases.dart';
import 'presentation/bedtime_reminder_follower.dart';
import 'presentation/reminder_settings_cubit.dart';

/// Registers the bedtime reminder: local notifications, initialised once
/// in the background (`sl.getAsync<Notifications>()` waits for that), with
/// every Android channel a pushed announcement can need and the taps on
/// them ([NotificationTaps]), the reminder's settings in the database, its use cases and the follower
/// that keeps the reminders planned. Needs `NightModule`, `AlarmModule`
/// (the window, and the marker that notifications were asked) and
/// `CaptureModule`.
class ReminderModule implements FeatureModule {
  const ReminderModule();

  /// Not time-sensitive: Focus holds it back. Named in the app's language
  /// as the notifications are initialised.
  static NotificationChannel channel() {
    final l10n = currentLocalizations();
    return NotificationChannel(
      id: 'bedtime',
      name: l10n.reminderChannelName,
      description: l10n.reminderChannelDescription,
      importance: Importance.defaultImportance,
    );
  }

  /// The copy of `content/notifications.txt`, with the bed time as the
  /// phone writes times, in the app's language as the reminder is planned.
  static ({String title, String body}) text(DateTime bed, int goalMinutes) {
    final use24h =
        WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat;
    final time = gnFormatTime(TimeOfDay.fromDateTime(bed), use24h: use24h);
    final goal = gnFormatDuration(Duration(minutes: goalMinutes));
    final l10n = currentLocalizations();
    return (
      title: l10n.reminderNotificationTitle,
      body: l10n.reminderNotificationBody(time, goal),
    );
  }

  @override
  void register(GetIt sl) {
    final taps = NotificationTaps();
    sl
      ..registerSingleton(taps)
      ..registerSingletonAsync<Notifications>(() async {
        final notifications = LocalNotifications(
          channel: channel(),
          otherChannels: [AnnouncementsModule.channel()],
          androidIcon: 'ic_notification',
        );
        // On failure every call fails and is logged by its caller; the app
        // works on without the reminder. A reminder's tap opens the app as
        // it is; an announcement's opens its screen (`AnnouncementTaps`).
        final init = await notifications.init(onTap: taps.add);
        if (init.failureOrNull case final failure?) {
          Log.e('notifications', 'init failed: ${failure.message}');
        }
        return notifications;
      })
      ..registerLazySingleton<NotificationAccessRepository>(
        () => DeviceNotificationAccess(sl.getAsync<Notifications>(), sl()),
      )
      ..registerLazySingleton<BedtimeReminderRepository>(
        () =>
            DeviceBedtimeReminderRepository(sl.getAsync<Notifications>(), text),
      )
      ..registerLazySingleton<ReminderSettingsRepository>(
        () => DriftReminderSettingsRepository(sl()),
      )
      ..registerFactory(() => GetNotificationAccess(sl()))
      ..registerFactory(() => RequestNotificationAccess(sl()))
      ..registerFactory(() => GetNotificationsAsked(sl()))
      ..registerFactory(() => OpenNotificationSettings(sl()))
      ..registerFactory(() => GetReminderSettings(sl()))
      ..registerFactory(() => SaveReminderSettings(sl()))
      ..registerFactory(() => WatchReminderSettings(sl()))
      ..registerFactory(() => RefreshReminderTimeZone(sl()))
      // One for the app, so plans run one after another.
      ..registerLazySingleton(
        () => SyncBedtimeReminder(sl(), sl(), sl(), sl(), sl()),
      )
      ..registerLazySingleton(
        () => BedtimeReminderFollower(sl(), sl(), sl(), sl(), sl()),
        dispose: (follower) => follower.stop(),
      )
      ..registerFactory(
        () => ReminderSettingsCubit(
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
        ),
      );
  }
}
