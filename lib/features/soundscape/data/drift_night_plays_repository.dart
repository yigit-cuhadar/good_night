import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/soundscape_repositories.dart';

/// The last night's [NightPlays] in the `settings` table, under [key]:
/// `{"log", "spans": [{"from", "to"}]}`, an open span without `to`.
class DriftNightPlaysRepository implements NightPlaysRepository {
  const DriftNightPlaysRepository(this._db);

  static const key = 'nightSounds';

  final AppDatabase _db;

  @override
  Future<Result<NightPlays?>> get() => guard(() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    if (row == null) return null;
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return (
      log: json['log'] as String,
      spans: [
        for (final s in (json['spans'] as List).cast<Map<String, dynamic>>())
          (
            from: DateTime.parse(s['from'] as String),
            to: switch (s['to']) {
              final String to => DateTime.parse(to),
              _ => null,
            },
          ),
      ],
    );
  });

  @override
  Future<Result<void>> save(NightPlays plays) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({
              'log': plays.log,
              'spans': [
                for (final s in plays.spans)
                  {
                    'from': s.from.toUtc().toIso8601String(),
                    if (s.to case final to?) 'to': to.toUtc().toIso8601String(),
                  },
              ],
            }),
          ),
        ),
  );
}
