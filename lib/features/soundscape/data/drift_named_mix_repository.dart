import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';
import 'mix_json.dart';

/// The named mixes in the `named_mixes` table, each made with a random id
/// of 20 letters and digits, as the backup's document id, and its time to
/// the millisecond, as the backup keeps it.
class DriftNamedMixRepository implements NamedMixRepository {
  DriftNamedMixRepository(this._db, {this._now = DateTime.now});

  final AppDatabase _db;
  final DateTime Function() _now;
  final _random = Random.secure();

  static const _idChars =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  SimpleSelectStatement<$NamedMixesTable, NamedMixRow> get _newestFirst =>
      _db.select(_db.namedMixes)
        ..orderBy([(m) => OrderingTerm.desc(m.createdAt)]);

  @override
  Future<Result<List<NamedMix>>> mixes() => guard(
    () async => [for (final row in await _newestFirst.get()) ?read(row)],
  );

  @override
  Stream<List<NamedMix>> watch() =>
      _newestFirst.watch().map((rows) => [for (final row in rows) ?read(row)]);

  /// [row] as a named mix; null, logged, when it cannot be read.
  static NamedMix? read(NamedMixRow row) {
    try {
      return NamedMix(
        id: row.id,
        name: row.name,
        mix: SoundMix(
          theme: row.theme,
          layers: MixJson.layersOf(jsonDecode(row.layers) as List<dynamic>),
        ),
        createdAt: row.createdAt.toUtc(),
      );
    } catch (error) {
      Log.e('soundscape', 'Named mix ${row.id} not read', error);
      return null;
    }
  }

  @override
  Future<Result<NamedMix>> create(String name, SoundMix mix) => guard(() async {
    final now = _now().toUtc();
    final named = NamedMix(
      id: String.fromCharCodes([
        for (var i = 0; i < 20; i++)
          _idChars.codeUnitAt(_random.nextInt(_idChars.length)),
      ]),
      name: name,
      mix: mix,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        now.millisecondsSinceEpoch,
        isUtc: true,
      ),
    );
    await _write(named);
    return named;
  });

  @override
  Future<Result<void>> update(NamedMix mix) => guard(
    () => (_db.update(
      _db.namedMixes,
    )..where((m) => m.id.equals(mix.id))).write(_row(mix)),
  );

  @override
  Future<Result<void>> restore(NamedMix mix) => guard(() => _write(mix));

  @override
  Future<Result<void>> delete(String id) => guard(
    () => (_db.delete(_db.namedMixes)..where((m) => m.id.equals(id))).go(),
  );

  Future<void> _write(NamedMix mix) =>
      _db.into(_db.namedMixes).insertOnConflictUpdate(_row(mix));

  static NamedMixesCompanion _row(NamedMix mix) => NamedMixesCompanion.insert(
    id: mix.id,
    name: mix.name,
    theme: mix.mix.theme,
    layers: jsonEncode(MixJson.layers(mix.mix)),
    createdAt: mix.createdAt,
  );
}
