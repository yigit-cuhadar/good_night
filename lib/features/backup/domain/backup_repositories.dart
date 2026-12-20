import 'package:forge_core/forge_core.dart';
import 'package:forge_health/domain.dart' show SleepVitals;

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';

/// A night as exported, with the vitals the device read for it.
typedef ExportedNight = ({Night night, SleepVitals? vitals});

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

/// Named mixes by id, each as one JSON string, and the [unreadable] ids:
/// there but not read, so neither kept nor taken as deleted.
typedef MixValues = ({Map<String, String> values, Set<String> unreadable});

/// A user's named mixes in the cloud backup, by id, each as the device's
/// JSON ([SyncedMixRepository]).
abstract interface class CloudMixRepository {
  Future<Result<MixValues>> fetch(String uid);

  Future<Result<void>> put(String uid, String id, String value);

  Future<Result<void>> delete(String uid, String id);
}

/// The device's named mixes, by id, each as one JSON string that reads
/// back the same while the mix is unchanged.
abstract interface class SyncedMixRepository {
  Future<Result<MixValues>> read();

  /// Writes [value] as the mix [id]; a value that is not a mix fails.
  Future<Result<void>> write(String id, String value);

  Future<Result<void>> delete(String id);

  /// Fires whenever a named mix is written or deleted.
  Stream<void> watchChanges();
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

  /// Each named mix's value as last agreed, by id.
  Future<Result<Map<String, String>>> mixes();

  /// Notes [value] as agreed for the mix [id]; null: deleted on both.
  Future<Result<void>> agreeMix(String id, String? value);

  /// Notes a run that sent all it had to, at [at].
  Future<Result<void>> backedUp(DateTime at);

  /// When the last such run ended for the user, then on every change;
  /// null before the first, or when unreadable.
  Stream<DateTime?> watchBackedUp();
}

/// The user's own copy of their nights (Studio › AD1 C).
abstract interface class NightExportRepository {
  /// Opens the share sheet with one file of [nights], oldest first: each
  /// night's summary as a table and in full, without clips.
  Future<Result<void>> share(List<ExportedNight> nights);
}
