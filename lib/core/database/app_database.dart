import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:forge_device/forge_device.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/backup/data/cloud_copies_table.dart';
import '../../features/night/data/night_vitals_table.dart';
import '../../features/night/data/nights_table.dart';
import '../../features/night/domain/night.dart';
import '../../features/sounds/data/sound_events_table.dart';
import '../../features/soundscape/data/named_mixes_table.dart';
import '../../features/sounds/domain/sound_event.dart';
import '../../features/training/data/training_uploads_table.dart';
import '../../features/training/domain/training_entities.dart';
import 'settings_table.dart';

part 'app_database.g.dart';

/// The device's database, the source of truth. Features add their tables
/// here, and with a migration once the app is released.
@DriftDatabase(
  tables: [
    Nights,
    NightVitals,
    Settings,
    SoundEvents,
    CloudCopies,
    TrainingUploads,
    NamedMixes,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The database file in the app's support directory, kept out of the
  /// device's own backup.
  factory AppDatabase.open(BackupExclusion backup) => AppDatabase(
    driftDatabase(
      name: 'good_night',
      native: DriftNativeOptions(
        databasePath: () =>
            excludedFile(getApplicationSupportDirectory, backup),
      ),
    ),
  );

  /// The database file's path in [directory], created if new and excluded
  /// from backup on every open, as a restore can clear the flag. A failed
  /// exclusion is logged and the database opens anyway.
  static Future<String> excludedFile(
    Future<Directory> Function() directory,
    BackupExclusion backup,
  ) async {
    // SQLite takes an empty file as an empty database.
    final file = File('${(await directory()).path}/good_night.sqlite');
    if (!file.existsSync()) await file.create(recursive: true);
    await backup.exclude(file.path);
    return file.path;
  }

  /// 14 is the first released schema: the steps before it are gone, as no
  /// installed build is older. A later version adds its step in
  /// [migration], and its schema to `drift_schemas/`.
  @override
  int get schemaVersion => 15;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      // 15: the named mixes.
      if (from < 15) await m.createTable(namedMixes);
    },
  );
}
