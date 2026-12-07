import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/reminder_repositories.dart';
import '../domain/reminder_settings.dart';

/// The reminder's settings in the `settings` table, under [key]; `on` is
/// null until the switch is flipped.
class DriftReminderSettingsRepository implements ReminderSettingsRepository {
  const DriftReminderSettingsRepository(this._db);

  static const key = 'reminder';

  final AppDatabase _db;

  SimpleSelectStatement<$SettingsTable, SettingRow> get _row =>
      _db.select(_db.settings)..where((s) => s.key.equals(key));

  static ReminderSettings _decode(SettingRow? row) {
    if (row == null) return const ReminderSettings();
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return ReminderSettings(
      on: json['on'] as bool?,
      lead: Duration(minutes: json['leadMinutes'] as int),
    );
  }

  @override
  Future<Result<ReminderSettings>> get() =>
      guard(() async => _decode(await _row.getSingleOrNull()));

  @override
  Future<Result<void>> save(ReminderSettings settings) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({
              'on': settings.on,
              'leadMinutes': settings.lead.inMinutes,
            }),
          ),
        ),
  );

  @override
  Stream<ReminderSettings> watch() => _row.watchSingleOrNull().map((row) {
    try {
      return _decode(row);
    } catch (error, stack) {
      Log.e('reminder', 'unreadable settings', error, stack);
      return const ReminderSettings();
    }
  });
}
