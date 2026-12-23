import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../night/domain/night_repository.dart';
import '../domain/backup_repositories.dart';
import 'cloud_night_map.dart';
import 'firestore_cloud_night_repository.dart';

/// The copies in the `cloud_copies` table: a night's as its
/// [CloudNightMap.fingerprint], a setting's and a named mix's as its
/// value, the owner's uid, a row while the owner's first pull is due (an
/// owner from before that row has pulled), when the last run sent all it
/// had to (ISO 8601, UTC), and by day who made each deletion the `nights`
/// table held when the owner last changed ([_Deleted]).
class DriftCloudCopyRepository implements CloudCopyRepository {
  const DriftCloudCopyRepository(this._db);

  final AppDatabase _db;

  static const _owner = 'owner';
  static const _pullDue = 'pullDue';
  static const _night = 'night';
  static const _setting = 'setting';
  static const _mix = 'mix';
  static const _backedUp = 'backedUp';
  static const _deletedBy = 'deletedBy';

  /// The copy of a day agreed on, on nothing either side holds now.
  static const _nothingOfNow = '';

  @override
  Future<Result<String?>> owner() =>
      guard(() async => (await _row(_owner, '').getSingleOrNull())?.copy);

  @override
  Future<Result<void>> adopt(String uid) => guard(
    () => _db.transaction(() async {
      final before = (await _row(_owner, '').getSingleOrNull())?.copy;
      final agreed = await _all(_night);
      final noted = await _deletions();
      final gone = await (_db.select(
        _db.nights,
      )..where((n) => n.deleted)).get();
      await _db.delete(_db.cloudCopies).go();
      await _write(_owner, '', uid);
      await _write(_pullDue, '', '');
      for (final NightRow(:day, updatedAt: at) in gone) {
        final deleted = switch (noted[day]) {
          final known? when known.of(at) => known,
          _ => _Deleted(
            by: before,
            at: at.millisecondsSinceEpoch,
            agreed: agreed.containsKey(day),
          ),
        };
        await _write(_deletedBy, day, jsonEncode(deleted.toJson()));
        if (deleted.by == uid && deleted.agreed) {
          await _write(_night, day, _nothingOfNow);
        }
      }
    }),
  );

  @override
  Future<Result<Set<NightEntry>>> othersDeletions(List<NightEntry> entries) =>
      guard(() async {
        final owner = (await _row(_owner, '').getSingleOrNull())?.copy;
        final noted = await _deletions();
        return {
          for (final entry in entries)
            if (entry is DeletedNight)
              if (noted[_day(entry)] case final deleted?
                  when deleted.of(entry.updatedAt) && deleted.by != owner)
                entry,
        };
      });

  Future<Map<String, _Deleted>> _deletions() async => {
    for (final MapEntry(key: day, value: copy) in (await _all(
      _deletedBy,
    )).entries)
      day: _Deleted.fromJson(jsonDecode(copy) as Map<String, dynamic>),
  };

  @override
  Future<Result<bool>> firstPullDue() =>
      guard(() async => await _row(_pullDue, '').getSingleOrNull() != null);

  @override
  Future<Result<void>> firstPullDone() => guard(
    () => (_db.delete(
      _db.cloudCopies,
    )..where((c) => c.kind.equals(_pullDue))).go(),
  );

  @override
  Future<Result<Set<DateTime>>> nights() => guard(
    () async => {
      for (final day in (await _all(_night)).keys)
        DateTime.parse('${day}T00:00:00Z'),
    },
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
  Future<Result<bool>> bothChanged(NightEntry device, NightEntry cloud) =>
      guard(() async {
        final copy = (await _row(_night, _day(device)).getSingleOrNull())?.copy;
        return copy != null &&
            copy != _nothingOfNow &&
            copy != CloudNightMap.fingerprint(device) &&
            copy != CloudNightMap.fingerprint(cloud);
      });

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

/// Who made a deletion the device holds: the user [by] (null for nobody),
/// at [at], on a day their backup had [agreed] on or not.
class _Deleted {
  const _Deleted({required this.by, required this.at, required this.agreed});

  _Deleted.fromJson(Map<String, dynamic> json)
    : by = json['by'] as String?,
      at = json['at'] as int,
      agreed = json['agreed'] as bool;

  final String? by;
  final int at;
  final bool agreed;

  /// Whether this is the deletion made at [time]: the day may have had a
  /// night since, and lost it.
  bool of(DateTime time) => time.millisecondsSinceEpoch == at;

  Map<String, Object?> toJson() => {'by': by, 'at': at, 'agreed': agreed};
}
