import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import 'data/drift_pending_profile_repository.dart';
import 'data/firestore_profile_repository.dart';
import 'domain/profile_repository.dart';
import 'domain/profile_usecases.dart';

/// Registers the health data consent and the user's profile in
/// `users/{uid}`, with the write still due on the device. Needs
/// `AppAccountModule` for analytics consent and `NightModule`'s database.
class ProfileModule implements FeatureModule {
  const ProfileModule();

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<ProfileRepository>(
        () => FirestoreProfileRepository(FirebaseFirestore.instance),
      )
      ..registerFactory(() => RecordConsent(sl(), sl<SaveAnalyticsConsent>()))
      ..registerLazySingleton<PendingProfileRepository>(
        () => DriftPendingProfileRepository(sl()),
      )
      ..registerFactory(() => SaveProfile(sl(), sl()))
      ..registerFactory(() => GetStoredProfile(sl()));
  }
}
