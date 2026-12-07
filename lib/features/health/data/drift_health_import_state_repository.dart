import 'dart:convert';

import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/health_import_state.dart';

/// The health import's state in the `settings` table, under [key].
class DriftHealthImportStateRepository implements HealthImportStateRepository {
  const DriftHealthImportStateRepository(this._db);

  static const key = 'health';

  final AppDatabase _db;

  @override
  Future<Result<HealthImportState>> get() => guard(() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(key))).getSingleOrNull();
    if (row == null) return const HealthImportState();
    final json = jsonDecode(row.value) as Map<String, dynamic>;
    final readAt = json['lastReadAt'] as String?;
    return HealthImportState(
      connected: json['connected'] as bool,
      lastSource: json['lastSource'] as String?,
      lastReadAt: readAt == null ? null : DateTime.parse(readAt),
    );
  });

  @override
  Future<Result<void>> save(HealthImportState state) => guard(
    () => _db
        .into(_db.settings)
        .insertOnConflictUpdate(
          SettingsCompanion.insert(
            key: key,
            value: jsonEncode({
              'connected': state.connected,
              'lastSource': state.lastSource,
              'lastReadAt': state.lastReadAt?.toUtc().toIso8601String(),
            }),
          ),
        ),
  );
}
