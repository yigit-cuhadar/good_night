import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_cloud_copy_repository.dart';
import 'data/drift_synced_settings_repository.dart';
import 'data/firestore_cloud_night_repository.dart';
import 'data/firestore_cloud_settings_repository.dart';
import 'domain/backup_repositories.dart';
import 'domain/backup_usecases.dart';
import 'presentation/backup_follower.dart';

/// Registers the cloud backup of the nights and synced settings, its hold
/// for an account being deleted and the follower `bootstrap` starts. Needs
/// `AuthModule`, `ProfileModule`, `NightModule`, `OnboardingModule` and
/// `SoundsModule`.
class BackupModule implements FeatureModule {
  const BackupModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<CloudNightRepository>(
        () => FirestoreCloudNightRepository(FirebaseFirestore.instance),
      )
      ..registerLazySingleton<CloudSettingsRepository>(
        () => FirestoreCloudSettingsRepository(FirebaseFirestore.instance),
      )
      ..registerLazySingleton<SyncedSettingsRepository>(
        () => DriftSyncedSettingsRepository(sl()),
      )
      ..registerLazySingleton<CloudCopyRepository>(
        () => DriftCloudCopyRepository(sl()),
      )
      ..registerLazySingleton(BackupHold.new)
      // One, so its runs never overlap.
      ..registerLazySingleton(
        () => SyncBackup(
          sl(),
          sl(),
          sl(),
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
      ..registerFactory(() => DeleteAllNights(sl(), sl()))
      ..registerFactory(() => WatchBackupChanges(sl(), sl()))
      ..registerLazySingleton(() => BackupFollower(sl(), sl(), sl()));
  }
}
