import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../../core/database/app_database.dart';
import '../domain/sleep_targets.dart';
import '../domain/sleep_targets_repository.dart';

/// The sleep targets in the `settings` table, under [key]: the goal and
/// the wake time. Missing or unreadable, they are the defaults.
class DriftSleepTargetsRepository implements SleepTargetsRepository {
  const DriftSleepTargetsRepository(this._db);

  static const key = 'targets';

  final AppDatabase _db;

  SimpleSelectStatement<$SettingsTable, SettingRow> get _row =>
      _db.select(_db.settings)..where((s) => s.key.equals(key));

  static SleepTargets _decode(SettingRow? row) {
    if (row == null) return defaultSleepTargets;
    try {
      final json = jsonDecode(row.value) as Map<String, dynamic>;
      return sleepTargets(
        goalMinutes: json['goalMinutes'] as int,
        wakeTime: json['wakeTime'] as int,
      );
    } catch (error, stack) {
      Log.e('targets', 'unreadable targets', error, stack);
      return defaultSleepTargets;
    }
  }

  @override
  Future<Result<SleepTargets>> get() =>
      guard(() async => _decode(await _row.getSingleOrNull()));

  @override
  Stream<SleepTargets> watch() => _row.watchSingleOrNull().map(_decode);

  @override
  Future<Result<void>> save(SleepTargets targets) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({
              'goalMinutes': targets.goalMinutes,
              'wakeTime': targets.wakeTime,
            }),
          ),
        ),
  );
}
