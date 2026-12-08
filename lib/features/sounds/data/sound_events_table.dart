import 'package:drift/drift.dart';

import '../domain/sound_event.dart';

/// A night's sound events, by its day and the event's id. Device only; a
/// kept clip is backed up with its event (`ClipBackupRepository`).
@DataClassName('SoundEventRow')
class SoundEvents extends Table {
  /// `yyyy-mm-dd`, the night's day.
  TextColumn get day => text()();
  TextColumn get id => text()();
  DateTimeColumn get at => dateTime()();
  IntColumn get lengthMs => integer()();
  TextColumn get kind => textEnum<SoundKind>()();

  /// dBFS.
  RealColumn get peak => real()();

  /// The classifier's, 0-1; null for noise.
  RealColumn get confidence => real().nullable()();

  /// The classifier's id; null for events kept before v12.
  TextColumn get model => text().nullable()();

  /// The user's answer to the report's question; null until answered.
  TextColumn get label => textEnum<SoundKind>().nullable()();

  /// The clip's file name beside the night log.
  TextColumn get clip => text().nullable()();
  BoolColumn get clipDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get backedUp => boolean().withDefault(const Constant(false))();

  /// Its night was deleted: no night shows it, and it stays, without its
  /// clip, only until its backup is removed.
  BoolColumn get nightDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {day, id};
}
