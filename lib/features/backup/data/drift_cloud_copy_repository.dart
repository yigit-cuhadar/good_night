import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../night/domain/night_repository.dart';
import '../domain/backup_repositories.dart';
import 'cloud_night_map.dart';
import 'firestore_cloud_night_repository.dart';

/// The copies in the `cloud_copies` table: a night's as its
/// [CloudNightMap.fingerprint], a setting's and a named mix's as its
/// value, the owner's
/// uid and when the last run sent all it had to (ISO 8601, UTC).
class DriftCloudCopyRepository implements CloudCopyRepository {
  const DriftCloudCopyRepository(this._db);

  final AppDatabase _db;

  static const _owner = 'owner';
  static const _night = 'night';
  static const _setting = 'setting';
  static const _mix = 'mix';
  static const _backedUp = 'backedUp';

  @override
  Future<Result<String?>> owner() =>
      guard(() async => (await _row(_owner, '').getSingleOrNull())?.copy);

  @override
  Future<Result<void>> adopt(String uid) => guard(
    () => _db.transaction(() async {
      await _db.delete(_db.cloudCopies).go();
      await _write(_owner, '', uid);
    }),
  );

  @override
  Future<Result<bool>> agreed(NightEntry entry) => guard(() async {
    final row = await _row(_night, _day(entry)).getSingleOrNull();
    return row?.copy == CloudNightMap.fingerprint(entry);
  });

  @override
  Future<Result<void>> agree(NightEntry entry) => guard(
    () => _write(_night, _day(entry), CloudNightMap.fingerprint(entry)),
  );

  @override
  Future<Result<Map<String, String>>> settings() => guard(() => _all(_setting));

  @override
  Future<Result<void>> agreeSetting(String group, String value) =>
      guard(() => _write(_setting, group, value));

  @override
  Future<Result<Map<String, String>>> mixes() => guard(() => _all(_mix));

  @override
  Future<Result<void>> agreeMix(String id, String? value) => guard(
    () => value == null
        ? (_db.delete(
            _db.cloudCopies,
          )..where((c) => c.kind.equals(_mix) & c.key.equals(id))).go()
        : _write(_mix, id, value),
  );

  Future<Map<String, String>> _all(String kind) async {
    final rows = await (_db.select(
      _db.cloudCopies,
    )..where((c) => c.kind.equals(kind))).get();
    return {for (final row in rows) row.key: row.copy};
  }

  @override
  Future<Result<void>> backedUp(DateTime at) =>
      guard(() => _write(_backedUp, '', at.toUtc().toIso8601String()));

  @override
  Stream<DateTime?> watchBackedUp() => _row(_backedUp, '')
      .watchSingleOrNull()
      .map((row) => row == null ? null : DateTime.tryParse(row.copy))
      .handleError((Object error, StackTrace stack) {
        Log.e('backup', 'last backup not read', error, stack);
      });

  SimpleSelectStatement<$CloudCopiesTable, CloudCopyRow> _row(
    String kind,
    String key,
  ) =>
      _db.select(_db.cloudCopies)
        ..where((c) => c.kind.equals(kind) & c.key.equals(key));

  Future<void> _write(String kind, String key, String copy) => _db
      .into(_db.cloudCopies)
      .insertOnConflictUpdate(
        CloudCopiesCompanion.insert(kind: kind, key: key, copy: copy),
      );

  static String _day(NightEntry entry) =>
      FirestoreCloudNightRepository.dayKey(entry.day);
}
