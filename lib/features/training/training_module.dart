import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';

import '../backup/domain/backup_usecases.dart';
import 'data/connectivity_network_repository.dart';
import 'data/device_training_files_repository.dart';
import 'data/drift_training_queue_repository.dart';
import 'data/event_training_sounds_reader.dart';
import 'data/firebase_training_store_repository.dart';
import 'domain/training_repositories.dart';
import 'domain/training_usecases.dart';
import 'presentation/training_upload_trigger.dart';

/// Registers the training store's upload (`spec/training-store.md`) over the
/// database, the nights, their sounds and onboarding, which register first,
/// and the [NightTrainingHold] the tracked night keeps its nights through;
/// nothing goes to a held account (`BackupModule`'s [GetBackupUser]).
/// Uploads once there is a user, and at every return to the foreground
/// ([TrainingUploadTrigger]).
class TrainingModule implements FeatureModule {
  const TrainingModule();

  /// `<application support>/training`.
  static Future<String> folder() async =>
      '${(await getApplicationSupportDirectory()).path}/training';

  // Offline, give up soon; the next return to the app tries again.
  static const _retryTime = Duration(seconds: 30);

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<TrainingQueueRepository>(
        () => DriftTrainingQueueRepository(sl()),
      )
      ..registerLazySingleton<TrainingFilesRepository>(
        () => DeviceTrainingFilesRepository(sl(), folder: folder),
      )
      ..registerLazySingleton<TrainingStoreRepository>(
        () => FirebaseTrainingStoreRepository(
          FirebaseStorage.instanceFor(
              bucket: FirebaseTrainingStoreRepository.bucket(
                Firebase.app().options.projectId,
              ),
            )
            ..setMaxUploadRetryTime(_retryTime)
            ..setMaxOperationRetryTime(_retryTime),
          uid: () => sl<GetBackupUser>()(),
        ),
      )
      ..registerLazySingleton<NetworkRepository>(
        () => ConnectivityNetworkRepository(Connectivity()),
      )
      ..registerLazySingleton<TrainingSoundsReader>(
        () => EventTrainingSoundsReader(sl()),
      )
      ..registerLazySingleton(() => NightTrainingHold(sl(), sl()))
      // One, so its runs never overlap.
      ..registerLazySingleton(
        () => UploadTrainingNights(
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
          sl(),
        ),
      )
      ..registerLazySingleton(
        () => TrainingUploadTrigger(sl()),
        dispose: (trigger) => trigger.dispose(),
      );
    unawaited(_start(sl));
  }

  static Future<void> _start(GetIt sl) async {
    await sl<WatchAuthUser>()().firstWhere((user) => user != null);
    sl<TrainingUploadTrigger>().start();
  }
}
