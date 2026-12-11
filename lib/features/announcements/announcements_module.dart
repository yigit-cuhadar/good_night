import 'package:forge_core/forge_core.dart';
import 'package:forge_messaging/forge_messaging.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:get_it/get_it.dart';

import '../../core/l10n/l10n.dart';
import '../subscription/presentation/entitlement_gate.dart';
import 'domain/announcements.dart';
import 'presentation/announcements_follower.dart';

/// Registers the announcements pushed from the admin panel
/// (forge_messaging, which also gives `DevicesModule` its push tokens) and
/// the follower that keeps their topics. Needs `ReminderModule` (the app's
/// `Notifications` and `NotificationTaps`, and the notification access)
/// and `SubscriptionModule` (the entitlement).
class AnnouncementsModule implements FeatureModule {
  const AnnouncementsModule();

  /// Ids in use: the bedtime reminders 100-113, the trial reminder 200,
  /// Android's services 7301-7303. A newer announcement replaces it.
  static const notificationId = 300;

  /// The payload of a tapped announcement without a link: it opens
  /// Tonight.
  static const tapPayload = 'announcement';

  /// User [uid]'s device records, for forge_messaging's `DevicesModule`
  /// (`bootstrap`); `firestore.rules` matches them as
  /// `users/{uid}/devices/{installId}`.
  static String devices(String uid) => 'users/$uid/devices';

  /// Audible, a banner like iOS's; the manifest names it FCM's default, so
  /// a push in the background shows on it too. Named in the app's language
  /// as the notifications are initialised (`ReminderModule`).
  static NotificationChannel channel() {
    final l10n = currentLocalizations();
    return NotificationChannel(
      id: 'announcements',
      name: l10n.announcementsChannelName,
      description: l10n.announcementsChannelDescription,
      importance: Importance.high,
    );
  }

  @override
  void register(GetIt sl) {
    MessagingModule(
      topics: LanguageTopics(
        AnnouncementTopics.prefix,
        languages: [
          for (final locale in AppLocalizations.supportedLocales)
            locale.toString(),
        ],
        segments: const [AnnouncementTopics.free, AnnouncementTopics.premium],
      ),
      notificationId: notificationId,
      channel: channel(),
      tapPayload: tapPayload,
    ).register(sl);
    sl
      ..registerFactory(() => FollowAnnouncements(sl()))
      ..registerLazySingleton(
        () => AnnouncementsFollower(
          sl(),
          sl(),
          sl<EntitlementGate>(),
          language: () => currentLocale().toString(),
        ),
        dispose: (follower) => follower.stop(),
      );
  }
}
