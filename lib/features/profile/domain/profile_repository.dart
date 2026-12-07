import 'package:forge_core/forge_core.dart';

import 'profile.dart';

/// Both write into the user's document, which must exist: recording
/// consent creates it first (`RecordConsent`).
abstract interface class ProfileRepository {
  /// Stamped with the server's time.
  Future<Result<void>> recordHealthConsent(String uid, int version);

  /// Replaces the stored profile whole.
  Future<Result<void>> saveProfile(String uid, Profile profile);
}
