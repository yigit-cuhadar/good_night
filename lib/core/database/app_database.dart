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
import '../../features/sounds/domain/sound_event.dart';
import '../../features/training/data/training_uploads_table.dart';
import '../../features/training/domain/training_entities.dart';
import 'settings_table.dart';

part 'app_database.g.dart';

/// The device's database, the source of truth. Features add their tables
/// here with a migration.
@DriftDatabase(
  tables: [
    Nights,
    NightVitals,
    Settings,
    SoundEvents,
    CloudCopies,
    TrainingUploads,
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

  @override
  int get schemaVersion => 14;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // The morning check-in and the replay's flag (feature 7).
        await m.addColumn(nights, nights.mood);
        await m.addColumn(nights, nights.note);
        await m.addColumn(nights, nights.reportSeen);
      }
      if (from < 3) {
        // The night's alarm and the settings (feature 8).
        await m.addColumn(nights, nights.alarmAt);
        await m.addColumn(nights, nights.alarmWindow);
        await m.addColumn(nights, nights.alarmRangAt);
        await m.addColumn(nights, nights.alarmSnoozes);
        await m.createTable(settings);
      }
      if (from < 4) {
        // The night's sounds (feature 9).
        await m.addColumn(nights, nights.snoringMinutes);
        await m.addColumn(nights, nights.coughs);
        await m.addColumn(nights, nights.talking);
        await m.addColumn(nights, nights.meanNoise);
        await m.createTable(soundEvents);
      }
      // Before 4 the table is created with it.
      if (from == 4) {
        // Which clip a group of sounds plays (feature 9).
        await m.addColumn(soundEvents, soundEvents.confidence);
      }
      if (from == 4 || from == 5) {
        // The sounds of deleted nights, kept until their backup is removed.
        await m.addColumn(soundEvents, soundEvents.nightDeleted);
      }
      if (from < 7) {
        // A wearable's REM, source and vitals (feature 10).
        await m.addColumn(nights, nights.remMinutes);
        await m.addColumn(nights, nights.sourceName);
        await m.addColumn(nights, nights.phoneStart);
        await m.createTable(nightVitals);
      }
      if (from < 8) {
        // The day's sunrise and sunset (feature 22).
        await m.addColumn(nights, nights.sunriseAt);
        await m.addColumn(nights, nights.sunsetAt);
      }
      if (from < 9) {
        // The night's tags (feature 12).
        await m.addColumn(nights, nights.tags);
      }
      if (from < 10) {
        // The day's civil dawn and dusk (TW A).
        await m.addColumn(nights, nights.civilDawnAt);
        await m.addColumn(nights, nights.civilDuskAt);
      }
      if (from < 11) {
        // The cloud backup's copies and restored nights (feature 16).
        await m.addColumn(nights, nights.restored);
        await m.createTable(cloudCopies);
      }
      if (from >= 4 && from < 12) {
        // Each sound's model and the user's label (feature 20).
        await m.addColumn(soundEvents, soundEvents.model);
        await m.addColumn(soundEvents, soundEvents.label);
      }
      if (from < 13) {
        // The nights queued for the training store (feature 21).
        await m.createTable(trainingUploads);
      }
      if (from < 14) {
        // When the app's sounds played during a night (feature 13).
        await m.addColumn(nights, nights.soundsPlayed);
      }
    },
  );
}
