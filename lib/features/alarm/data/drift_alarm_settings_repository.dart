import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/alarm_settings.dart';
import '../domain/alarm_settings_repository.dart';

/// The alarm's settings in the `settings` table, under [key].
class DriftAlarmSettingsRepository implements AlarmSettingsRepository {
  const DriftAlarmSettingsRepository(this._db);

  static const key = 'alarm';

  final AppDatabase _db;

  SimpleSelectStatement<$SettingsTable, SettingRow> get _row =>
      _db.select(_db.settings)..where((s) => s.key.equals(key));

  static AlarmSettings _decode(SettingRow? row) {
    if (row == null) return const AlarmSettings();
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return AlarmSettings(
      snooze: Duration(minutes: json['snoozeMinutes'] as int),
      snoozeLimit: json['snoozeLimit'] as int?,
      window: Duration(minutes: json['windowMinutes'] as int),
    );
  }

  @override
  Future<Result<AlarmSettings>> get() =>
      guard(() async => _decode(await _row.getSingleOrNull()));

  @override
  Stream<AlarmSettings> watch() => _row.watchSingleOrNull().map((row) {
    try {
      return _decode(row);
    } catch (error, stack) {
      Log.e('alarm', 'unreadable settings', error, stack);
      return const AlarmSettings();
    }
  });

  @override
  Future<Result<void>> save(AlarmSettings settings) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({
              'snoozeMinutes': settings.snooze.inMinutes,
              'snoozeLimit': settings.snoozeLimit,
              'windowMinutes': settings.window.inMinutes,
            }),
          ),
        ),
  );
}
