import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/haptics_settings_repository.dart';

/// The Haptics switch in the `settings` table, under [key].
class DriftHapticsSettingsRepository implements HapticsSettingsRepository {
  const DriftHapticsSettingsRepository(this._db);

  static const key = 'haptics';

  final AppDatabase _db;

  @override
  Stream<bool> watch() =>
      (_db.select(
        _db.settings,
      )..where((s) => s.key.equals(key))).watchSingleOrNull().map((row) {
        if (row == null) return true;
        try {
          final json = jsonDecode(row.value) as Map<String, dynamic>;
          return json['on'] as bool;
        } catch (error, stack) {
          Log.e('haptics', 'unreadable setting', error, stack);
          return true;
        }
      });

  @override
  Future<Result<void>> save(bool on) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(key: key, value: jsonEncode({'on': on})),
        ),
  );
}
