import 'package:forge_core/forge_core.dart';

import 'profile.dart';

/// What the user's document holds of them: whether they agreed to the
/// health data consent, and their profile if one was saved.
typedef StoredProfile = ({bool consented, Profile? profile});

/// The writes go into the user's document, which must exist: recording
/// consent creates it first (`RecordConsent`).
abstract interface class ProfileRepository {
  /// A user without a document has neither.
  Future<Result<StoredProfile>> fetch(String uid);

  /// Stamped with the server's time.
  Future<Result<void>> recordHealthConsent(String uid, int version);

  /// Replaces the stored profile whole.
  Future<Result<void>> saveProfile(String uid, Profile profile);
}
