import 'dart:async';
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

/// Registers night capture over `forge_night_capture`, with the logs and
/// clips in [folder]. On iOS, ends the logs a killed app left open once
/// at registration (`bootstrap` has the binding ready for path_provider).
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
          folder: folder,
          share: _share,
        ),
      )
      ..registerFactory(() => GetMicrophoneAccess(sl()))
      ..registerFactory(() => RequestMicrophone(sl()))
      ..registerFactory(() => StartCapture(sl()))
      ..registerFactory(() => StopCapture(sl()))
      ..registerFactory(() => GetCaptureSession(sl()))
      ..registerFactory(() => CheckClassifier(sl()))
      ..registerFactory(() => ListNightLogs(sl()))
      ..registerFactory(() => ExportNightLog(sl()))
      ..registerFactory(() => RecoverNights(sl()))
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
    // Capture is iOS only until feature 18.
    if (Platform.isIOS) unawaited(_recover(sl()));
  }

  static Future<void> _recover(RecoverNights recover) async {
    final result = await recover();
    for (final path in result.valueOrNull ?? const <String>[]) {
      Log.d('capture', 'Recovered $path');
    }
  }
}
