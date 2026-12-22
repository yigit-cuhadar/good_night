import 'package:forge_core/forge_core.dart';

import 'training_entities.dart';

/// The nights queued for the training store, on the device. A night's row
/// stays once it is done, so its day is never queued again: the store's
/// segments are written once per day.
abstract interface class TrainingQueueRepository {
  Future<Result<List<TrainingUpload>>> all();

  /// Null when [day] is not queued.
  Future<Result<TrainingUpload?>> get(DateTime day);

  /// Queues [day] at [at], with its segments waiting when [audio]; a day
  /// queued already takes segments only while it has none
  /// ([TrainingAudio.none]). Whether the day's segments now wait.
  Future<Result<bool>> queue(
    DateTime day, {
    required bool audio,
    required DateTime at,
  });

  Future<Result<void>> setAudio(DateTime day, TrainingAudio audio);

  /// Takes back segments that still wait ([TrainingAudio.pending] to
  /// [TrainingAudio.none]).
  Future<Result<void>> dropAudio(DateTime day);

  /// Notes the manifest uploaded with [hash]; [at] is when it first was.
  Future<Result<void>> setManifest(DateTime day, String hash, DateTime at);

  /// Forgets [day] while it has no segments and no manifest went up.
  Future<Result<void>> removeEmpty(DateTime day);
}

/// What the phone holds of a queued night for the training store, hidden
/// from the rest of the app and out of the device's own backup: a copy of
/// its night log, its sound segments packed in one file, and its manifest
/// as last built.
abstract interface class TrainingFilesRepository {
  /// Copies the night log at [logPath] and packs the segment files its
  /// `sound` lines name, as they are now, for [day].
  Future<Result<void>> take(DateTime day, String logPath);

  /// The copied night log's text; null without one.
  Future<Result<String?>> log(DateTime day);

  /// The packed segments' file; null without one.
  Future<Result<String?>> segments(DateTime day);

  Future<Result<void>> deleteSegments(DateTime day);

  /// Writes [manifest] as the day's, encoded.
  Future<Result<TrainingManifestFile>> writeManifest(
    DateTime day,
    Map<String, Object?> manifest,
  );

  /// The manifest last written; null without one.
  Future<Result<TrainingManifestFile?>> manifest(DateTime day);

  /// The days something is held for.
  Future<Result<List<DateTime>>> days();

  /// Deletes everything held for [day].
  Future<Result<void>> delete(DateTime day);
}

/// A manifest's encoded file and the hash of its content.
typedef TrainingManifestFile = ({String file, String hash});

/// The training store: the user's nights at `training/{uid}/{day}/`, which
/// the app writes and never reads (`storage.training.rules`).
abstract interface class TrainingStoreRepository {
  bool get signedIn;

  /// [PermissionFailure] when the store refuses it, as it does a day's
  /// segments written once already.
  Future<Result<void>> uploadSegments(DateTime day, String file);

  /// [PermissionFailure] when the store refuses it, as it does once the
  /// manifest is closed ([TrainingUpload.manifestOpen]).
  Future<Result<void>> uploadManifest(DateTime day, String file);

  /// Ends the upload under way, which fails.
  void cancelUpload();
}

abstract interface class NetworkRepository {
  Future<Result<NetworkKind>> kind();

  /// The kind each time it changes.
  Stream<NetworkKind> changes();
}

/// A night's sounds with their models and the user's labels.
abstract interface class TrainingSoundsReader {
  Future<Result<List<TrainingSound>>> sounds(DateTime day);
}
