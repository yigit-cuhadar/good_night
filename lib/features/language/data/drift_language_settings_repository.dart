import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/app_language.dart';
import '../domain/language_settings_repository.dart';

/// The language picked, in the `settings` table under [key] as
/// `{"code": "tr"}` (null: the phone's). Not in the synced groups: a new
/// phone follows its own language until one is picked there.
class DriftLanguageSettingsRepository implements LanguageSettingsRepository {
  const DriftLanguageSettingsRepository(this._db);

  static const key = 'language';

  final AppDatabase _db;

  @override
  Stream<AppLanguage> watch() =>
      (_db.select(
        _db.settings,
      )..where((s) => s.key.equals(key))).watchSingleOrNull().map((row) {
        if (row == null) return AppLanguage.automatic;
        try {
          final json = jsonDecode(row.value) as Map<String, dynamic>;
          return AppLanguage.of(json['code'] as String?);
        } catch (error, stack) {
          Log.e('language', 'unreadable setting', error, stack);
          return AppLanguage.automatic;
        }
      });

  @override
  Future<Result<void>> save(AppLanguage language) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({'code': language.code}),
          ),
        ),
  );
}
