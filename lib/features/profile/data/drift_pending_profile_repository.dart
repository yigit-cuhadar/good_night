import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/profile_repository.dart';

/// The uid whose profile write is due, a row of the `settings` table under
/// [key]. It belongs to the device: not backed up, and cleared with the
/// phone when the account is deleted.
class DriftPendingProfileRepository implements PendingProfileRepository {
  const DriftPendingProfileRepository(this._db);

  static const key = 'profilePending';

  final AppDatabase _db;

  @override
  Future<Result<String?>> get() => guard(
    () async => (await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull())?.value,
  );

  @override
  Future<Result<void>> mark(String uid) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: uid)),
  );

  @override
  Future<Result<void>> clear() => guard(
    () => (_db.delete(_db.settings)..where((s) => s.key.equals(key))).go(),
  );
}
