import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../soundscape/data/drift_named_mix_repository.dart';
import '../../soundscape/data/mix_json.dart';
import '../domain/backup_repositories.dart';

/// The rows of the `named_mixes` table as [MixJson.named] writes them, as
/// [DriftNamedMixRepository] keeps them.
class DriftSyncedMixRepository implements SyncedMixRepository {
  DriftSyncedMixRepository(this._db) : _named = DriftNamedMixRepository(_db);

  final AppDatabase _db;
  final DriftNamedMixRepository _named;

  @override
  Future<Result<Map<String, String>>> read() => guard(() async {
    final mixes = await _named.mixes();
    if (mixes case Err(:final failure)) throw failure;
    return {for (final m in mixes.valueOrNull!) m.id: MixJson.named(m)};
  });

  @override
  Future<Result<void>> write(String id, String value) async {
    final mix = await guard(() async => MixJson.namedOf(id, value));
    if (mix case Err(:final failure)) return Err(failure);
    return _named.put(mix.valueOrNull!);
  }

  @override
  Future<Result<void>> delete(String id) => _named.delete(id);

  @override
  Stream<void> watchChanges() =>
      _db.tableUpdates(TableUpdateQuery.onTable(_db.namedMixes));
}
