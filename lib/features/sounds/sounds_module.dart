import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';

import '../backup/domain/backup_usecases.dart';
import '../capture/capture_module.dart';
import 'data/audio_clip_player.dart';
import 'data/drift_sound_event_repository.dart';
import 'data/drift_sound_settings_repository.dart';
import 'data/firebase_clip_backup_repository.dart';
import 'domain/night_sounds_lock.dart';
import 'domain/sound_repositories.dart';
import 'domain/sound_usecases.dart';
import 'presentation/sound_settings_cubit.dart';

/// Registers the night's sounds: their events in the database (after
/// `NightModule`), clips in capture's folder, the clip backup and the clip
/// player, which sends nothing for a held account (`BackupModule`'s
/// [BackupHold]). On iOS, once there is a user, settles the clips a past
/// launch left ([SettleClips]).
class SoundsModule implements FeatureModule {
  const SoundsModule();

  // Offline, give up soon; the next launch or change tries again.
  static const _retryTime = Duration(seconds: 30);

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<SoundEventRepository>(
        () => DriftSoundEventRepository(sl(), folder: CaptureModule.folder),
      )
      ..registerLazySingleton<SoundSettingsRepository>(
        () => DriftSoundSettingsRepository(sl()),
      )
      ..registerLazySingleton<ClipBackupRepository>(
        () => FirebaseClipBackupRepository(
          FirebaseFirestore.instance,
          StorageClipFiles(
            FirebaseStorage.instance
              ..setMaxUploadRetryTime(_retryTime)
              ..setMaxOperationRetryTime(_retryTime),
          ),
          // Nothing goes to an account being deleted.
          uid: () => switch (sl<GetCurrentUser>()()?.id) {
            final uid? when !sl<BackupHold>().holds(uid) => uid,
            _ => null,
          },
          temporary: () async => (await getTemporaryDirectory()).path,
        ),
      )
      ..registerLazySingleton<ClipPlayerRepository>(
        () => AudioClipPlayer(
          SoloudClipEngine(
            cache: () async => (await getTemporaryDirectory()).path,
          ),
          sl(),
        ),
        dispose: (player) => (player as AudioClipPlayer).dispose(),
      )
      // One, so its runs never overlap.
      ..registerLazySingleton(() => BackUpClips(sl(), sl()))
      ..registerFactory(() => KeepNightSounds(sl(), sl(), sl()))
      ..registerFactory(
        () => DeleteNightAndSounds(sl(), sl(), sl(), sl(), sl()),
      )
      ..registerFactory(() => SettleClips(sl(), sl()))
      ..registerFactory(() => RestoreNightClips(sl(), sl(), sl()))
      ..registerFactory(() => ForgetClipBackups(sl(), sl()))
      ..registerLazySingleton(NightSoundsLock.new)
      ..registerFactory(() => SettleDeletedNightSounds(sl(), sl(), sl()))
      ..registerFactory(() => WatchNightSounds(sl()))
      ..registerFactory(() => WatchSoundQuestions(sl()))
      ..registerFactory(() => LabelSound(sl(), sl()))
      ..registerFactory(() => GetClipFile(sl()))
      ..registerFactory(() => DeleteClip(sl()))
      ..registerFactory(() => UndoDeleteClip(sl()))
      ..registerFactory(() => FinishDeleteClip(sl(), sl()))
      ..registerFactory(() => LoadClip(sl(), sl()))
      ..registerFactory(() => PlayClip(sl()))
      ..registerFactory(() => PauseClip(sl()))
      ..registerFactory(() => ResumeClip(sl()))
      ..registerFactory(() => StopClip(sl()))
      ..registerFactory(() => WatchClipPlayback(sl()))
      ..registerFactory(() => GetSoundSettings(sl()))
      ..registerFactory(() => SaveSoundSettings(sl()))
      ..registerFactory(() => SoundSettingsCubit(sl(), sl()));
    // Clips come from capture, iOS only until feature 18.
    if (Platform.isIOS) unawaited(_settle(sl));
  }

  static Future<void> _settle(GetIt sl) async {
    await sl<WatchAuthUser>()().firstWhere((user) => user != null);
    await sl<SettleClips>()();
  }
}
