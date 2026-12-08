import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../alarm/data/drift_alarm_settings_repository.dart';
import '../../haptics/data/drift_haptics_settings_repository.dart';
import '../../night/data/drift_sleep_targets_repository.dart';
import '../../reminder/data/drift_reminder_settings_repository.dart';
import '../../sounds/data/drift_sound_settings_repository.dart';
import '../../soundscape/data/drift_saved_sounds_repository.dart';
import '../domain/backup_repositories.dart';

/// The rows of the `settings` table in [groups], as their features wrote
/// them.
class DriftSyncedSettingsRepository implements SyncedSettingsRepository {
  const DriftSyncedSettingsRepository(this._db);

  /// The user's choices: the sleep goal and wake time, the alarm's
  /// defaults, Save clips, the bedtime reminder, the Haptics switch and
  /// the saved mix with its timer.
  static const groups = {
    DriftSleepTargetsRepository.key,
    DriftAlarmSettingsRepository.key,
    DriftSoundSettingsRepository.key,
    DriftReminderSettingsRepository.key,
    DriftHapticsSettingsRepository.key,
    DriftSavedSoundsRepository.key,
  };

  final AppDatabase _db;

  @override
  Future<Result<Map<String, String>>> read() => guard(() async {
    final rows = await (_db.select(
      _db.settings,
    )..where((s) => s.key.isIn(groups))).get();
    return {for (final row in rows) row.key: row.value};
  });

  /// A group not in [groups] is not the user's to take: left as it is.
  @override
  Future<Result<void>> write(String group, String value) => guard(() async {
    if (!groups.contains(group)) return;
    await _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(key: group, value: value),
        );
  });

  @override
  Stream<void> watchChanges() =>
      _db.tableUpdates(TableUpdateQuery.onTable(_db.settings));
}
