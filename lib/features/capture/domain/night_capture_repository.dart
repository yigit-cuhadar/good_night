import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import 'capture_entities.dart';

/// The device's overnight session and the night logs it leaves in the
/// app's folder.
abstract interface class NightCaptureRepository {
  Future<Result<bool>> microphoneGranted();

  /// Asks if never asked; whether it is granted.
  Future<Result<bool>> requestMicrophone();

  Future<Result<void>> start();
  Future<Result<void>> stop();
  Future<Result<CaptureSession>> session();

  /// Mutes the running night's sound cutting for [holder] while the app
  /// plays a sound of its own, or releases its hold: cutting stays muted
  /// while any holder holds it, so one sound ending does not unmute
  /// another. Movement and level go on.
  Future<Result<void>> setSoundsMuted(Object holder, bool muted);

  /// The built-in sound classifier's labels.
  Future<Result<List<String>>> soundLabels();

  /// The folder's night logs, newest first.
  Future<Result<List<NightLogFile>>> logs();

  /// When each of the folder's logs started, by path, read from its first
  /// line alone; a log without a readable start is left out.
  Future<Result<Map<String, DateTime>>> logStarts();

  /// Ends the logs a killed app left open; their paths.
  Future<Result<List<String>>> recover();

  /// Reads the night log at [path].
  Future<Result<NightLog>> readLog(String path);

  /// Deletes the night log at [path] and its sound files.
  Future<Result<void>> deleteLog(String path);

  /// Opens the share sheet with the log file alone.
  Future<Result<void>> export(NightLogFile log);
}
