import 'package:drift/drift.dart';

import '../domain/night.dart';

/// One row per day; a deleted night stays as a tombstone so sync can
/// carry the deletion.
@DataClassName('NightRow')
class Nights extends Table {
  /// `yyyy-mm-dd`, the local date of the final wake.
  TextColumn get day => text()();
  DateTimeColumn get startAt => dateTime()();

  /// Minutes east of UTC.
  IntColumn get startOffset => integer()();
  DateTimeColumn get endAt => dateTime()();
  IntColumn get endOffset => integer()();
  TextColumn get source => textEnum<NightSource>()();
  IntColumn get minutesAsleep => integer()();
  IntColumn get minutesAwakeAfterOnset => integer().nullable()();
  IntColumn get latency => integer().nullable()();
  IntColumn get awakenings => integer().nullable()();
  RealColumn get efficiency => real().nullable()();
  IntColumn get awakeMinutes => integer().nullable()();
  IntColumn get lightMinutes => integer().nullable()();
  IntColumn get deepMinutes => integer().nullable()();

  /// A wearable's only.
  IntColumn get remMinutes => integer().nullable()();

  /// JSON list of `{start, end, stage}`, empty for a manual night.
  TextColumn get timeline => text()();
  IntColumn get scoreTotal => integer()();

  /// JSON object of the score's parts in points; a partial score has no
  /// efficiency, continuity or latency.
  TextColumn get scoreParts => text()();
  IntColumn get scoreVersion => integer()();
  BoolColumn get partial => boolean()();
  BoolColumn get edited => boolean()();
  BoolColumn get interrupted => boolean()();
  BoolColumn get lowSignal => boolean()();

  /// The check-in: 1-5 and a note.
  IntColumn get mood => integer().nullable()();
  TextColumn get note => text().nullable()();

  /// The alarm of a tracked night: its set time, smart window in minutes
  /// (null for none), when it rang and how often it was snoozed. All null
  /// without an alarm.
  DateTimeColumn get alarmAt => dateTime().nullable()();
  IntColumn get alarmWindow => integer().nullable()();
  DateTimeColumn get alarmRangAt => dateTime().nullable()();
  IntColumn get alarmSnoozes => integer().nullable()();

  /// The sound summary of a phone night (SoundSummary); all null for a
  /// night the phone did not listen to.
  IntColumn get snoringMinutes => integer().nullable()();
  IntColumn get coughs => integer().nullable()();
  IntColumn get talking => integer().nullable()();
  RealColumn get meanNoise => real().nullable()();

  /// What measured a health or merged night, as the health store names it.
  TextColumn get sourceName => text().nullable()();

  /// When the phone's session of a merged night began.
  DateTimeColumn get phoneStart => dateTime().nullable()();

  /// The day's sunrise and sunset where the night was kept (feature 22);
  /// null in polar day or night or with no place known.
  DateTimeColumn get sunriseAt => dateTime().nullable()();
  DateTimeColumn get sunsetAt => dateTime().nullable()();

  /// The day's civil dawn and dusk there (the twilight band, TW A); null
  /// as the sun's times are, and for nights kept before them.
  DateTimeColumn get civilDawnAt => dateTime().nullable()();
  DateTimeColumn get civilDuskAt => dateTime().nullable()();

  /// JSON list of the night's tags' names ([NightTag]).
  TextColumn get tags => text().withDefault(const Constant('[]'))();

  /// JSON list of `{from, to}`: when the app's sounds played during a
  /// tracked night ([SoundsPlayed]).
  TextColumn get soundsPlayed => text().withDefault(const Constant('[]'))();

  /// Device only: the report replayed its night once.
  BoolColumn get reportSeen => boolean().withDefault(const Constant(false))();

  /// Device only: the night came from the cloud backup, so its sound
  /// events are not on this device, only its kept clips.
  BoolColumn get restored => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {day};
}
