import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:forge_remote_model/forge_remote_model.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/l10n/l10n.dart';

import 'data/device_night_capture_repository.dart';
import 'data/remote_sound_model_repository.dart';
import 'domain/capture_usecases.dart';
import 'domain/night_capture_repository.dart';
import 'domain/sound_model_repository.dart';
import 'presentation/capture_debug_cubit.dart';
import 'presentation/microphone_cubit.dart';

/// Registers night capture over `forge_night_capture`, with the logs and
/// clips in [folder], and the microphone's banner in Settings (over the
/// database and the sun's `OpenAppSettings`, registered later). The
/// tracked night's module ends the logs a killed app left open.
/// [PurgeDeletedNightLogs] needs `NightModule`'s store. The sound model
/// released through Remote Config ([RemoteSoundModelRepository.key]) is
/// kept in [soundModelFolder]; `bootstrap.dart` updates it at launch.
class CaptureModule implements FeatureModule {
  const CaptureModule();

  /// `<application support>/nights`; the plugin excludes its files from
  /// backup.
  static Future<String> folder() async =>
      '${(await getApplicationSupportDirectory()).path}/nights';

  /// A cache: a model iOS clears is downloaded again at the next launch,
  /// and the built-in one classifies meanwhile.
  static Future<Directory> soundModelFolder() async =>
      Directory('${(await getApplicationCacheDirectory()).path}/sound_model');

  /// The night's notification on Android, in its own quiet channel, in the
  /// app's language when the night starts.
  static CaptureNotification notification() {
    final l10n = currentLocalizations();
    return CaptureNotification(
      channelName: l10n.captureNotificationChannel,
      title: l10n.captureNotificationTitle,
      androidIcon: 'ic_notification',
    );
  }

  static Future<void> _share(String path) =>
      SharePlus.instance.share(ShareParams(files: [XFile(path)]));

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<SoundModelRepository>(
        () => RemoteSoundModelRepository(
          sl(),
          CachedRemoteModelRepository(
            StorageModelFiles(FirebaseStorage.instance),
            folder: soundModelFolder,
          ),
        ),
      )
      ..registerFactory(() => UpdateSoundModel(sl()))
      ..registerLazySingleton<NightCaptureRepository>(
        () => DeviceNightCaptureRepository(
          const NightCapture(),
          sl(),
          sl(),
          folder: folder,
          notification: notification,
          share: _share,
          android: Platform.isAndroid,
        ),
      )
      ..registerFactory(() => GetMicrophoneAccess(sl()))
      ..registerFactory(() => RequestMicrophone(sl()))
      ..registerFactory(() => MicrophoneAsked(sl()))
      ..registerFactory(() => MicrophoneRefused(sl()))
      ..registerFactory(() => MicrophoneBlocked(sl()))
      ..registerFactory(() => AllowMicrophone(sl(), sl(), sl()))
      ..registerFactory(() => MicrophoneCubit(sl(), sl()))
      ..registerFactory(() => ListenToRoom(sl()))
      ..registerFactory(() => StartCapture(sl()))
      ..registerFactory(() => StopCapture(sl()))
      ..registerFactory(() => GetCaptureSession(sl()))
      ..registerFactory(() => CheckClassifier(sl()))
      ..registerFactory(() => ListNightLogs(sl()))
      ..registerFactory(() => ExportNightLog(sl()))
      ..registerFactory(() => PurgeDeletedNightLogs(sl(), sl()))
      ..registerFactory(
        () => CaptureDebugCubit(
          getMicrophoneAccess: sl(),
          requestMicrophone: sl(),
          startCapture: sl(),
          stopCapture: sl(),
          getCaptureSession: sl(),
          checkClassifier: sl(),
          listNightLogs: sl(),
          exportNightLog: sl(),
        ),
      );
  }
}
