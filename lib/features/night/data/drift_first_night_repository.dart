import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/night_events.dart';

/// Whether `first_night` was logged: a row under [key] in the `settings`
/// table once it was.
class DriftFirstNightRepository implements FirstNightRepository {
  const DriftFirstNightRepository(this._db);

  static const key = 'firstNight';

  final AppDatabase _db;

  @override
  Future<Result<bool>> logged() => guard(() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row != null;
  });

  @override
  Future<Result<void>> markLogged() => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(key: key, value: '{"logged":true}'),
        ),
  );
}
