import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';

/// The saved mix and the timer, one row of the `settings` table under
/// [key]: `{"theme", "layers": [{"frequency", "id", "volume"}], "myMix":
/// {"theme", "layers"}, "timerMinutes"}`, the timer 0 for all night;
/// `myMix` is My mix, written as it changes and with the mix when that is
/// custom. A row without a mix, My mix or a timer has none saved; a layer
/// without a frequency has the default.
class DriftSavedSoundsRepository implements SavedSoundsRepository {
  const DriftSavedSoundsRepository(this._db);

  static const key = 'soundscape';

  final AppDatabase _db;

  @override
  Future<Result<SavedSounds>> saved() => guard(() async {
    final json = await _row();
    final minutes = json['timerMinutes'] as int?;
    return (
      mix: _mix(json),
      myMix: switch (json['myMix']) {
        null => null,
        final Map<String, dynamic> mine => _mix(mine),
        final other => throw FormatException('Not a mix', other),
      },
      timer: switch (minutes) {
        null => defaultSoundTimer,
        0 => null,
        _ => Duration(minutes: minutes),
      },
    );
  });

  static SoundMix? _mix(Map<String, dynamic> json) =>
      switch (json['layers'] as List?) {
        null => null,
        final layers => SoundMix(
          theme: json['theme'] as String,
          layers: [
            for (final l in layers.cast<Map<String, dynamic>>())
              SoundMixLayer(
                id: l['id'] as String,
                volume: (l['volume'] as num).toDouble(),
                frequency: l['frequency'] as int? ?? SoundMix.defaultFrequency,
              ),
          ],
        ),
      };

  /// Its keys in order, as the backup's copy comes back from the cloud.
  static Map<String, Object> _json(SoundMix mix) => {
    'layers': [
      for (final l in mix.layers)
        {'frequency': l.frequency, 'id': l.id, 'volume': l.volume},
    ],
    'theme': mix.theme,
  };

  @override
  Future<Result<void>> saveMix(SoundMix mix, {required bool mine}) =>
      _update({..._json(mix), if (mine) 'myMix': _json(mix)});

  @override
  Future<Result<void>> saveMyMix(SoundMix mix) =>
      _update({'myMix': _json(mix)});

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
