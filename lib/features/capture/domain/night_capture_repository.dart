import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import 'capture_entities.dart';

/// The device's overnight session and the night logs it leaves in the
/// app's folder.
abstract interface class NightCaptureRepository {
  Future<Result<bool>> microphoneGranted();

  /// Asks for it (the system prompts only while it still does); whether
  /// it is granted. Notes that it was asked, and each refusal.
  Future<Result<bool>> requestMicrophone();

  /// Whether the microphone was asked for on this device.
  Future<Result<bool>> microphoneAsked();

  /// Whether the system still shows its prompt: on iOS until the first
  /// answer, on Android until two refusals in a row.
  Future<Result<bool>> microphoneAskable();

  /// The room's level in dBFS and the kinds of sound named in it, about
  /// three times a second, while the app is in front, until the
  /// subscription is cancelled; the cancel completes
  /// once the microphone is closed. Ends with a [CaptureFailure]:
  /// `alreadyRunning` while a night records or is classified,
  /// `microphoneDenied` without the microphone.
  Stream<RoomMoment> listen();

  Future<Result<void>> start();
  Future<Result<void>> stop();

  /// Stops the running session and deletes its log and sound files; without
  /// one, nothing. The log is marked before the session stops, and
  /// [recover] deletes a marked log, so the night is gone even when the app
  /// ends before its files are; files that cannot be deleted are left to
  /// [recover] too. A log that cannot be marked is discarded all the same.
  /// Fails only while the session still runs, unmarked.
  Future<Result<void>> discard();
  Future<Result<CaptureSession>> session();

  /// Mutes the running night's sound cutting for [holder] while the app
  /// plays a sound of its own, or releases its hold: cutting stays muted
  /// while any holder holds it, so one sound ending does not unmute
  /// another. Movement and level go on.
  Future<Result<void>> setSoundsMuted(Object holder, bool muted);

  /// The built-in sound classifier's labels.
  Future<Result<List<String>>> soundLabels();

  /// The folder's night logs, newest first, without those marked by
  /// [discard].
  Future<Result<List<NightLogFile>>> logs();

  /// When each of the folder's logs started, by path, read from its first
  /// line alone; a log without a readable start is left out.
  Future<Result<Map<String, DateTime>>> logStarts();

  /// Deletes the logs marked by [discard], then ends the logs a killed app
  /// left open; the paths of those. A marked log that cannot be deleted
  /// stays marked and is not among them.
  Future<Result<List<String>>> recover();

  /// Reads the night log at [path].
  Future<Result<NightLog>> readLog(String path);

  /// Deletes the night log at [path], its sound files and its mark.
  Future<Result<void>> deleteLog(String path);

  /// Opens the share sheet with the log file alone.
  Future<Result<void>> export(NightLogFile log);
}
