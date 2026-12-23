import 'package:forge_core/forge_core.dart';
import 'package:forge_health/domain.dart' show SleepVitals;

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';

/// A night as exported, with the vitals the device read for it.
typedef ExportedNight = ({Night night, SleepVitals? vitals});

/// A backup's nights, tombstones included, and the [unreadable] days: a
/// night is there but not read, as a later version of the app may write it.
typedef CloudNights = ({List<NightEntry> nights, Set<DateTime> unreadable});

/// A user's nights in the cloud backup.
abstract interface class CloudNightRepository {
  /// Every night [uid]'s backup holds. [fromServer] fails without the
  /// server; otherwise the device's cache, which may be empty, answers for
  /// it.
  Future<Result<CloudNights>> fetch(String uid, {required bool fromServer});

  /// As [fetch] from the server, of [days] only.
  Future<Result<CloudNights>> fetchDays(String uid, Set<DateTime> days);

  /// Writes [entry] over whatever [uid]'s backup holds on its day.
  Future<Result<void>> put(String uid, NightEntry entry);
}

/// A user's synced settings in the cloud backup: each group's value, as
/// the device's `settings` table holds it.
abstract interface class CloudSettingsRepository {
  /// [fromServer] as in [CloudNightRepository.fetch].
  Future<Result<Map<String, String>>> fetch(
    String uid, {
    required bool fromServer,
  });

  Future<Result<void>> put(String uid, String group, String value);
}

/// Named mixes by id, each as one JSON string, and the [unreadable] ids:
/// there but not read, so neither kept nor taken as deleted.
typedef MixValues = ({Map<String, String> values, Set<String> unreadable});

/// A user's named mixes in the cloud backup, by id, each as the device's
/// JSON ([SyncedMixRepository]).
abstract interface class CloudMixRepository {
  /// [fromServer] as in [CloudNightRepository.fetch].
  Future<Result<MixValues>> fetch(String uid, {required bool fromServer});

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

  /// Forgets every copy and makes the copies [uid]'s, whose first pull is
  /// then due. A deletion the device holds stays the one's who made it
  /// ([othersDeletions]); the owner until now made those not noted yet. Of
  /// [uid]'s own, made in an earlier turn, the days agreed on then still
  /// count as ever agreed on ([nights]).
  Future<Result<void>> adopt(String uid);

  /// Those of the device's [entries] that are deletions made while another
  /// user than the owner was signed in, or before anyone was.
  Future<Result<Set<NightEntry>>> othersDeletions(List<NightEntry> entries);

  /// Whether no pull has taken all the user's backup holds since [adopt].
  Future<Result<bool>> firstPullDue();

  Future<Result<void>> firstPullDone();

  /// The days a night was ever agreed on.
  Future<Result<Set<DateTime>>> nights();

  /// Whether the backup last agreed on [entry] as it is.
  Future<Result<bool>> agreed(NightEntry entry);

  Future<Result<void>> agree(NightEntry entry);

  /// Whether both [device] and [cloud] changed since their day was last
  /// agreed on, so neither is a newer version of the other.
  Future<Result<bool>> bothChanged(NightEntry device, NightEntry cloud);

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
