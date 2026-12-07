import 'package:forge_core/forge_core.dart';

import '../../night/domain/night_repository.dart';

/// A user's nights in the cloud backup, tombstones included.
abstract interface class CloudNightRepository {
  /// Every night [uid]'s backup holds; one that cannot be read is left
  /// out.
  Future<Result<List<NightEntry>>> fetch(String uid);

  /// Writes [entry] over whatever [uid]'s backup holds on its day.
  Future<Result<void>> put(String uid, NightEntry entry);
}

/// A user's synced settings in the cloud backup: each group's value, as
/// the device's `settings` table holds it.
abstract interface class CloudSettingsRepository {
  Future<Result<Map<String, String>>> fetch(String uid);

  Future<Result<void>> put(String uid, String group, String value);
}

/// The device's settings that follow the user's account, by group; the
/// rest (permissions asked, Health's connection, onboarding's progress,
/// tonight's tags, the sun's place) belong to the device.
abstract interface class SyncedSettingsRepository {
  Future<Result<Map<String, String>>> read();

  Future<Result<void>> write(String group, String value);

  /// Fires whenever a setting is written.
  Stream<void> watchChanges();
}

/// What the device and the cloud backup last agreed on, for one user, so
/// that only what changed since is sent.
abstract interface class CloudCopyRepository {
  /// The user the copies are of; null before the first backup.
  Future<Result<String?>> owner();

  /// Forgets every copy and makes the copies [uid]'s.
  Future<Result<void>> adopt(String uid);

  /// Whether the backup last agreed on [entry] as it is.
  Future<Result<bool>> agreed(NightEntry entry);

  Future<Result<void>> agree(NightEntry entry);

  /// Each synced setting's value as last agreed.
  Future<Result<Map<String, String>>> settings();

  Future<Result<void>> agreeSetting(String group, String value);
}
