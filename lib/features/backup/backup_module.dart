import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'data/drift_cloud_copy_repository.dart';
import 'data/drift_synced_mix_repository.dart';
import 'data/drift_synced_settings_repository.dart';
import 'data/firestore_cloud_mix_repository.dart';
import 'data/firestore_cloud_night_repository.dart';
import 'data/firestore_cloud_settings_repository.dart';
import 'data/zip_night_export_repository.dart';
import 'domain/backup_repositories.dart';
import 'domain/backup_usecases.dart';
import 'presentation/backup_follower.dart';
import 'presentation/last_backup_cubit.dart';
import 'presentation/night_data_cubit.dart';

/// Registers the cloud backup of the nights, synced settings and named
/// mixes, its hold for an account being deleted, the follower `bootstrap` starts, and
/// Settings' export and deletion of every night. Needs
/// `AuthModule`, `ProfileModule`, `NightModule`, `OnboardingModule`,
/// `SoundsModule` and `TrackedNightModule`.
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
      ..registerLazySingleton<CloudMixRepository>(
        () => FirestoreCloudMixRepository(FirebaseFirestore.instance),
      )
      ..registerLazySingleton<SyncedMixRepository>(
        () => DriftSyncedMixRepository(sl()),
      )
      ..registerLazySingleton<CloudCopyRepository>(
        () => DriftCloudCopyRepository(sl()),
      )
      ..registerLazySingleton(BackupHold.new)
      ..registerFactory(() => GetBackupUser(sl(), sl()))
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
          sl(),
          sl(),
          sl(),
        ),
      )
      ..registerLazySingleton<NightExportRepository>(
        () => ZipNightExportRepository(
          temporary: () async => (await getTemporaryDirectory()).path,
          share: (path) =>
              SharePlus.instance.share(ShareParams(files: [XFile(path)])),
        ),
      )
      ..registerFactory(() => DeleteAllNights(sl(), sl()))
      ..registerFactory(() => ExportNights(sl(), sl()))
      ..registerFactory(() => NightDataCubit(sl(), sl(), sl()))
      ..registerFactory(() => WatchLastBackup(sl()))
      ..registerFactory(() => LastBackupCubit(sl()))
      ..registerFactory(() => WatchBackupChanges(sl(), sl(), sl()))
      ..registerLazySingleton(() => BackupFollower(sl(), sl(), sl()));
  }
}
