import '../../../core/database/app_database.dart';
import 'catalog_sound_library.dart';

/// The settled catalog's text, one row of the `settings` table under
/// [key], on this device only.
class DriftSettledCatalog implements SettledCatalog {
  const DriftSettledCatalog(this._db);

  static const key = 'soundCatalog';

  final AppDatabase _db;

  @override
  Future<String?> read() async => (await (_db.select(
    _db.settings,
  )..where((s) => s.key.equals(key))).getSingleOrNull())?.value;

  @override
  Future<void> write(String text) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: text));
}
