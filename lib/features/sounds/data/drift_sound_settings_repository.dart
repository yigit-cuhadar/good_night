import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/sound_event.dart';
import '../domain/sound_repositories.dart';

/// The sound settings in the `settings` table, under [key].
class DriftSoundSettingsRepository implements SoundSettingsRepository {
  const DriftSoundSettingsRepository(this._db);

  static const key = 'sounds';

  final AppDatabase _db;

  @override
  Future<Result<SoundSettings>> get() => guard(() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    if (row == null) return const SoundSettings();
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return SoundSettings(saveClips: json['saveClips'] as bool);
  });

  @override
  Future<Result<void>> save(SoundSettings settings) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({'saveClips': settings.saveClips}),
          ),
        ),
  );
}
