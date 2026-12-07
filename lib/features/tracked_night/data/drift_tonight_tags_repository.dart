import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../../night/domain/night_tag.dart';
import '../domain/tonight_tags_repository.dart';

/// Tonight's tags in the `settings` table, under [key]. A tag no longer
/// known reads as not picked.
class DriftTonightTagsRepository implements TonightTagsRepository {
  const DriftTonightTagsRepository(this._db);

  static const key = 'tonightTags';

  final AppDatabase _db;

  @override
  Future<Result<TonightTags?>> get() => guard(() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    if (row == null) return null;
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    return (
      log: json['log'] as String,
      tags: {
        for (final name in json['tags'] as List<dynamic>)
          ?NightTag.values.asNameMap()[name],
      },
    );
  });

  @override
  Future<Result<void>> save(TonightTags tags) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({
              'log': tags.log,
              'tags': [
                for (final t in NightTag.values)
                  if (tags.tags.contains(t)) t.name,
              ],
            }),
          ),
        ),
  );
}
