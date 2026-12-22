import 'package:forge_account/forge_account.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

import '../../app/functions_region.dart';
import '../capture/capture_module.dart';
import '../training/training_module.dart';
import 'data/device_account_data.dart';
import 'data/drift_account_deleted_repository.dart';
import 'domain/account_deleted.dart';
import 'presentation/account_deleted_gate.dart';
import 'presentation/sign_out_cubit.dart';

/// Registers `forge_account` over `settings.analyticsConsent` of
/// `users/{uid}` and the callable `deleteAccount`. Needs `AuthModule`,
/// `BackupModule`, `SoundsModule`, `TrainingModule`, the database and
/// `AnalyticsModule` (its events).
class AppAccountModule implements FeatureModule {
  const AppAccountModule();

  /// Where each user's analytics consent is stored; it must match
  /// `match /users/{uid}` in `firestore.rules`. Other features add their
  /// own fields to `settings` with merges, so neither overwrites the other.
  static const consentCollection = 'users';
  static const consentField = 'settings.analyticsConsent';

  /// Opt-out: a user who never answered is collected for, and the consent
  /// switch shows on (SPEC Decisions › Analytics). `initFirebase` gets the
  /// same value.
  static const collectUnanswered = true;

  /// The callable that deletes an account (`functions/src/index.ts`).
  static const deleteFunction = 'deleteAccount';

  @override
  void register(GetIt sl) {
    const AccountModule(
      consentCollection: consentCollection,
      consentField: consentField,
      deleteFunction: deleteFunction,
      functionsRegion: functionsRegion,
      collectUnanswered: collectUnanswered,
    ).register(sl);
    sl
      ..registerLazySingleton<LocalAccountData>(
        () => DeviceAccountData(sl(), sl(), sl(), sl(), sl(), [
          CaptureModule.folder,
          TrainingModule.folder,
        ]),
      )
      ..registerLazySingleton<AccountDeletedRepository>(
        () => DriftAccountDeletedRepository(sl()),
      )
      ..registerFactory(() => WatchAccountDeleted(sl()))
      ..registerFactory(() => StartAgain(sl()))
      ..registerLazySingleton(
        () => AccountDeletedGate(sl()),
        dispose: (gate) => gate.dispose(),
      )
      ..registerLazySingleton(
        () => SignOutCubit(sl(), sl(), sl(), sl()),
        dispose: (cubit) => cubit.close(),
      );
  }
}
