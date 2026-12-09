import 'dart:convert';

import '../../../core/database/app_database.dart';
import 'catalog_sound_library.dart';

/// The settled catalog and the one played before it, one row of the
/// `settings` table under [key] (`{"settled", "previous"}`, each a
/// catalog's text), on this device only.
class DriftSettledCatalog implements SettledCatalog {
  const DriftSettledCatalog(this._db);

  static const key = 'soundCatalog';

  final AppDatabase _db;

  @override
  Future<({String? settled, String? previous})> read() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    if (row == null) return (settled: null, previous: null);
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return (
      settled: json['settled'] as String?,
      previous: json['previous'] as String?,
    );
  }

  @override
  Future<void> write({required String settled, String? previous}) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(
        SettingsCompanion.insert(
          key: key,
          value: jsonEncode({'settled': settled, 'previous': ?previous}),
        ),
      );
}
