import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/soundscape.dart';
import '../domain/soundscape_repositories.dart';
import 'mix_json.dart';

/// The mix to open on and the timer, one row of the `settings` table under
/// [key]: `{"layers": [{"frequency", "id", "volume"}], "named", "theme",
/// "timerMinutes"}`, `named` the id of the named mix it is (left out
/// while it is a theme's), the timer 0 for all night. A row without a
/// mix or a timer has none saved; any other key is dropped at the next
/// write.
class DriftSavedSoundsRepository implements SavedSoundsRepository {
  const DriftSavedSoundsRepository(this._db);

  static const key = 'soundscape';

  static const _keys = {'layers', 'named', 'theme', 'timerMinutes'};

  final AppDatabase _db;

  @override
  Future<Result<SavedSounds>> saved() => guard(() async {
    final json = await _row();
    final minutes = json['timerMinutes'] as int?;
    final layers = json['layers'] as List<dynamic>?;
    return (
      mix: layers == null
          ? null
          : SoundMix(
              theme: json['theme'] as String,
              layers: MixJson.layersOf(layers),
            ),
      named: json['named'] as String?,
      timer: switch (minutes) {
        null => defaultSoundTimer,
        0 => null,
        _ => Duration(minutes: minutes),
      },
    );
  });

  @override
  Future<Result<void>> saveMix(SoundMix mix, {String? named}) => _update(
    {'layers': MixJson.layers(mix), 'theme': mix.theme, 'named': ?named},
    replacing: const {'layers', 'named', 'theme'},
  );

  @override
  Future<Result<void>> saveTimer(Duration? timer) => _update(
    {'timerMinutes': timer?.inMinutes ?? 0},
    replacing: const {'timerMinutes'},
  );

  Future<Map<String, dynamic>> _row() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    return row == null
        ? <String, dynamic>{}
        : jsonDecode(row.value) as Map<String, dynamic>;
  }

  /// Writes [fields] over the row's [replacing] keys, in one transaction,
  /// its keys in order as the cloud backup gives the mix back.
  Future<Result<void>> _update(
    Map<String, Object> fields, {
    required Set<String> replacing,
  }) => guard(
    () => _db.transaction(() async {
      final row = {
        for (final MapEntry(:key, :value) in (await _row()).entries)
          if (_keys.contains(key) && !replacing.contains(key)) key: value,
        ...fields,
      };
      final json = {for (final k in row.keys.toList()..sort()) k: row[k]};
      await _db
          .into(_db.settings)
          .insertOnConflictUpdate(
            SettingsCompanion.insert(key: key, value: jsonEncode(json)),
          );
    }),
  );
}
