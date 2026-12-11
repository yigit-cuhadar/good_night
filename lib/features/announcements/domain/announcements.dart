import 'package:forge_core/forge_core.dart';
import 'package:forge_messaging/forge_messaging.dart';

/// Which announcements a device takes: those of its [language], and of
/// whether the user has the entitlement ([entitled]; null while unknown).
typedef AnnouncementAudience = ({String language, bool? entitled});

/// The announcements' FCM topics (forge_messaging's `LanguageTopics`,
/// `announcementsConfig` in `functions/src/config.ts`):
/// `announcements_<language>` for everyone, and `announcements_<language>_free`
/// without the entitlement or `_premium` with it, the audiences
/// forge_functions' `sendAnnouncement` names so.
abstract final class AnnouncementTopics {
  static const prefix = 'announcements';
  static const free = 'free';
  static const premium = 'premium';
}

/// Takes the announcements of [AnnouncementAudience]'s language, and once
/// the entitlement is known, of the users without it or with it, leaving
/// the other and every other language's. False when nothing was followed
/// (iOS has no APNs token yet).
class FollowAnnouncements implements UseCase<bool, AnnouncementAudience> {
  const FollowAnnouncements(this._topics);
  final TopicRepository _topics;

  @override
  Future<Result<bool>> call(AnnouncementAudience audience) => _topics.follow(
    audience.language,
    segment: switch (audience.entitled) {
      null => null,
      false => AnnouncementTopics.free,
      true => AnnouncementTopics.premium,
    },
  );
}
