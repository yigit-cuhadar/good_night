import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../soundscape/data/drift_named_mix_repository.dart';
import '../../soundscape/data/mix_json.dart';
import '../domain/backup_repositories.dart';

/// The rows of the `named_mixes` table as [MixJson.named] writes them, as
/// [DriftNamedMixRepository] keeps them; a row it cannot read is
/// unreadable.
class DriftSyncedMixRepository implements SyncedMixRepository {
  DriftSyncedMixRepository(this._db) : _named = DriftNamedMixRepository(_db);

  final AppDatabase _db;
  final DriftNamedMixRepository _named;

  @override
  Future<Result<MixValues>> read() => guard(() async {
    final values = <String, String>{};
    final unreadable = <String>{};
    for (final row in await _db.select(_db.namedMixes).get()) {
      switch (DriftNamedMixRepository.read(row)) {
        case final mix?:
          values[mix.id] = MixJson.named(mix);
        case null:
          unreadable.add(row.id);
      }
    }
    return (values: values, unreadable: unreadable);
  });

  @override
  Future<Result<void>> write(String id, String value) async {
    final mix = await guard(() async => MixJson.namedOf(id, value));
    if (mix case Err(:final failure)) return Err(failure);
    return _named.restore(mix.valueOrNull!);
  }

  @override
  Future<Result<void>> delete(String id) => _named.delete(id);

  @override
  Stream<void> watchChanges() =>
      _db.tableUpdates(TableUpdateQuery.onTable(_db.namedMixes));
}
