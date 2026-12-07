import 'package:drift/drift.dart';

/// What the health store measured during a night (forge_health's
/// `SleepVitals`), one row per night's day; a value is null when not
/// measured. Device only, deleted with its night.
@DataClassName('NightVitalsRow')
class NightVitals extends Table {
  /// `yyyy-mm-dd`, the night's day.
  TextColumn get day => text()();
  IntColumn get lowestHeartRate => integer().nullable()();
  IntColumn get averageHeartRate => integer().nullable()();
  RealColumn get hrvSdnn => real().nullable()();
  RealColumn get hrvRmssd => real().nullable()();
  RealColumn get respiratoryRate => real().nullable()();
  RealColumn get oxygenSaturation => real().nullable()();
  RealColumn get wristTemperature => real().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {day};
}
