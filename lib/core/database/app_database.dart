import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/night/data/nights_table.dart';
import '../../features/night/domain/night.dart';
import 'settings_table.dart';

part 'app_database.g.dart';

/// The device's database, the source of truth. Features add their tables
/// here with a migration.
@DriftDatabase(tables: [Nights, Settings])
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
  int get schemaVersion => 3;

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
    },
  );
}
