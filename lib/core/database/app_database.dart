import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../features/night/data/nights_table.dart';
import '../../features/night/domain/night.dart';

part 'app_database.g.dart';

/// The device's database, the source of truth. Features add their tables
/// here with a migration.
@DriftDatabase(tables: [Nights])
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
  int get schemaVersion => 1;
}
