import 'dart:io';

import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'data/device_night_capture_repository.dart';
import 'domain/capture_usecases.dart';
import 'domain/night_capture_repository.dart';
import 'presentation/capture_debug_cubit.dart';
import 'presentation/microphone_cubit.dart';

/// Registers night capture over `forge_night_capture`, with the logs and
/// clips in [folder], and the microphone's banner in Settings (over the
/// database and the sun's `OpenAppSettings`, registered later). The
/// tracked night's module ends the logs a killed app left open.
/// [PurgeDeletedNightLogs] needs `NightModule`'s store.
class CaptureModule implements FeatureModule {
  const CaptureModule();

  /// `<application support>/nights`; the plugin excludes its files from
  /// backup.
  static Future<String> folder() async =>
      '${(await getApplicationSupportDirectory()).path}/nights';

  static Future<void> _share(String path) =>
      SharePlus.instance.share(ShareParams(files: [XFile(path)]));

  @override
  void register(GetIt sl) {
    sl
      ..registerLazySingleton<NightCaptureRepository>(
        () => DeviceNightCaptureRepository(
          const NightCapture(),
          sl(),
          folder: folder,
          share: _share,
          android: Platform.isAndroid,
        ),
      )
      ..registerFactory(() => GetMicrophoneAccess(sl()))
      ..registerFactory(() => RequestMicrophone(sl()))
      ..registerFactory(() => MicrophoneRefused(sl()))
      ..registerFactory(() => MicrophoneBlocked(sl()))
      ..registerFactory(() => AllowMicrophone(sl(), sl()))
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
