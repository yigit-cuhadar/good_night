import 'package:drift/drift.dart';

import '../domain/training_entities.dart';

/// The nights queued for the training store, one row per night's day,
/// kept once done (`TrainingQueueRepository`). Device only.
@DataClassName('TrainingUploadRow')
class TrainingUploads extends Table {
  /// `yyyy-mm-dd`, the night's day.
  TextColumn get day => text()();
  DateTimeColumn get queuedAt => dateTime()();
  TextColumn get audio => textEnum<TrainingAudio>()();
  DateTimeColumn get manifestUploadedAt => dateTime().nullable()();
  TextColumn get manifestHash => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {day};
}
