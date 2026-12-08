import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';

/// The saved mix and the timer, one row of the `settings` table under
/// [key]: `{"theme", "layers": [{"id", "volume"}], "timerMinutes"}`, the
/// timer 0 for all night. A row without a mix or a timer has none saved.
class DriftSavedSoundsRepository implements SavedSoundsRepository {
  const DriftSavedSoundsRepository(this._db);

  static const key = 'soundscape';

  final AppDatabase _db;

  @override
  Future<Result<SavedSounds>> saved() => guard(() async {
    final json = await _row();
    final layers = json['layers'] as List?;
    final minutes = json['timerMinutes'] as int?;
    return (
      mix: layers == null
          ? null
          : SoundMix(
              theme: json['theme'] as String,
              layers: [
                for (final l in layers.cast<Map<String, dynamic>>())
                  (
                    id: l['id'] as String,
                    volume: (l['volume'] as num).toDouble(),
                  ),
              ],
            ),
      timer: switch (minutes) {
        null => defaultSoundTimer,
        0 => null,
        _ => Duration(minutes: minutes),
      },
    );
  });

  @override
  Future<Result<void>> saveMix(SoundMix mix) => _update({
    'theme': mix.theme,
    'layers': [
      for (final l in mix.layers) {'id': l.id, 'volume': l.volume},
    ],
  });

  @override
  Future<Result<void>> saveTimer(Duration? timer) =>
      _update({'timerMinutes': timer?.inMinutes ?? 0});

  Future<Map<String, dynamic>> _row() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row == null
        ? <String, dynamic>{}
        : jsonDecode(row.value) as Map<String, dynamic>;
  }

  /// Writes [fields] over the row's, in one transaction, its keys in
  /// order as the cloud backup gives the mix back.
  Future<Result<void>> _update(Map<String, Object> fields) => guard(
    () => _db.transaction(() async {
      final row = {...await _row(), ...fields};
      final json = {for (final k in row.keys.toList()..sort()) k: row[k]};
      await _db
          .into(_db.settings)
          .insertOnConflictUpdate(
            SettingsCompanion.insert(key: key, value: jsonEncode(json)),
          );
    }),
  );
}
