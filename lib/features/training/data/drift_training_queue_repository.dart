import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/database/app_database.dart';
import '../domain/training_entities.dart';
import '../domain/training_repositories.dart';

/// [TrainingQueueRepository] in the `training_uploads` table.
class DriftTrainingQueueRepository implements TrainingQueueRepository {
  const DriftTrainingQueueRepository(this._db);

  final AppDatabase _db;

  @override
  Future<Result<List<TrainingUpload>>> all() => guard(() async {
    final rows = await (_db.select(
      _db.trainingUploads,
    )..orderBy([(u) => OrderingTerm.asc(u.day)])).get();
    return rows.map(_upload).toList();
  });

  @override
  Future<Result<TrainingUpload?>> get(DateTime day) => guard(
    () async => switch (await _row(day)) {
      final row? => _upload(row),
      null => null,
    },
  );

  @override
  Future<Result<bool>> queue(
    DateTime day, {
    required bool audio,
    required DateTime at,
  }) => guard(
    () => _db.transaction(() async {
      final row = await _row(day);
      if (row == null) {
        await _db
            .into(_db.trainingUploads)
            .insert(
              TrainingUploadsCompanion.insert(
                day: trainingDay(day),
                queuedAt: at.toUtc(),
                audio: audio ? TrainingAudio.pending : TrainingAudio.none,
              ),
            );
        return audio;
      }
      if (!audio || row.audio != TrainingAudio.none) return false;
      await _update(
        day,
        const TrainingUploadsCompanion(audio: Value(TrainingAudio.pending)),
      );
      return true;
    }),
  );

  @override
  Future<Result<void>> setAudio(DateTime day, TrainingAudio audio) =>
      guard(() => _update(day, TrainingUploadsCompanion(audio: Value(audio))));

  @override
  Future<Result<void>> dropAudio(DateTime day) => guard(
    () =>
        (_db.update(_db.trainingUploads)..where(
              (u) =>
                  u.day.equals(trainingDay(day)) &
                  u.audio.equalsValue(TrainingAudio.pending),
            ))
            .write(
              const TrainingUploadsCompanion(audio: Value(TrainingAudio.none)),
            ),
  );

  @override
  Future<Result<void>> setManifest(DateTime day, String hash, DateTime at) =>
      guard(
        () => _update(
          day,
          TrainingUploadsCompanion(
            manifestHash: Value(hash),
            manifestUploadedAt: Value(at.toUtc()),
          ),
        ),
      );

  @override
  Future<Result<void>> removeEmpty(DateTime day) => guard(
    () =>
        (_db.delete(_db.trainingUploads)..where(
              (u) =>
                  u.day.equals(trainingDay(day)) &
                  u.audio.equalsValue(TrainingAudio.none) &
                  u.manifestUploadedAt.isNull(),
            ))
            .go(),
  );

  Future<TrainingUploadRow?> _row(DateTime day) => (_db.select(
    _db.trainingUploads,
  )..where((u) => u.day.equals(trainingDay(day)))).getSingleOrNull();

  Future<void> _update(DateTime day, TrainingUploadsCompanion change) =>
      (_db.update(
        _db.trainingUploads,
      )..where((u) => u.day.equals(trainingDay(day)))).write(change);

  static TrainingUpload _upload(TrainingUploadRow row) {
    final [year, month, date] = row.day.split('-').map(int.parse).toList();
    return TrainingUpload(
      day: DateTime.utc(year, month, date),
      queuedAt: row.queuedAt.toUtc(),
      audio: row.audio,
      manifestUploadedAt: row.manifestUploadedAt?.toUtc(),
      manifestHash: row.manifestHash,
    );
  }
}
