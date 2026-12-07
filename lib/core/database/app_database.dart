import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/backup/data/cloud_copies_table.dart';
import '../../features/night/data/night_vitals_table.dart';
import '../../features/night/data/nights_table.dart';
import '../../features/night/domain/night.dart';
import '../../features/sounds/data/sound_events_table.dart';
import '../../features/sounds/domain/sound_event.dart';
import 'settings_table.dart';

part 'app_database.g.dart';

/// The device's database, the source of truth. Features add their tables
/// here with a migration.
@DriftDatabase(
  tables: [Nights, NightVitals, Settings, SoundEvents, CloudCopies],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The database file in the app's support directory.
  factory AppDatabase.open() => AppDatabase(
    driftDatabase(
      name: 'good_night',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    ),
  );

  @override
  int get schemaVersion => 10;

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
        // The cloud backup's copies and restored nights (feature 16).
        await m.addColumn(nights, nights.restored);
        await m.createTable(cloudCopies);
      }
    },
  );
}
