import 'package:forge_core/forge_core.dart';
import 'package:forge_support/forge_support.dart';
import 'package:get_it/get_it.dart';

/// Registers forge_support's feedback form, with messages in [path].
/// Needs `AuthModule` for the current user and forge_device's
/// `DeviceModule`.
class FeedbackModule implements FeatureModule {
  const FeedbackModule();

  /// The id of each user's feedback collection; it must match
  /// `match /feedback/{id}` inside `match /users/{uid}` in
  /// `firestore.rules`.
  static const collection = 'feedback';

  /// User [uid]'s feedback collection.
  static String path(String uid) => 'users/$uid/$collection';

  /// Where the form was opened, stored with each message; the sources
  /// `firestore.rules` accepts.
  static const settingsSource = 'settings';

  /// The review prompt's Write to us.
  static const ratingSource = 'rating';
  static const sources = [settingsSource, ratingSource];

  /// `feedback_send` is logged by `HelpFeedbackPage`, which knows the
  /// source; forge_support's hook is not told it.
  static void _sent() {}

  @override
  void register(GetIt sl) =>
      const FeedbackFormModule(feedback: path, onSent: _sent).register(sl);
}
