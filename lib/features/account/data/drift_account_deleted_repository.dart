import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/account_deleted.dart';

/// A row of the `settings` table under [key], which `DeviceAccountData`
/// writes as it clears the phone.
class DriftAccountDeletedRepository implements AccountDeletedRepository {
  const DriftAccountDeletedRepository(this._db);

  static const key = 'accountDeleted';

  final AppDatabase _db;

  @override
  Stream<bool> watch() =>
      (_db.select(_db.settings)..where((s) => s.key.equals(key)))
          .watchSingleOrNull()
          .map((row) => row != null)
          .handleError((Object error, StackTrace stack) {
            Log.e('account', 'deletion mark not read', error, stack);
          });

  @override
  Future<Result<void>> dismiss() => guard(
    () => (_db.delete(_db.settings)..where((s) => s.key.equals(key))).go(),
  );
}
