import 'dart:math' as math;

import 'package:forge_core/forge_core.dart';

import '../../sounds/domain/sound_event.dart';

/// The overnight session as the device reports it.
class CaptureSession extends Equatable {
  const CaptureSession({
    required this.running,
    this.finishing = false,
    this.startedAt,
    this.logPath,
    this.epochs = 0,
    this.lastWrite,
    this.sounds = 0,
    this.paused = false,
  });

  static const none = CaptureSession(running: false);

  final bool running;

  /// A night's sounds are being classified (this one's after it stopped,
  /// or a night recovery ends); no new night starts.
  final bool finishing;
  final DateTime? startedAt;

  /// The session's night log.
  final String? logPath;

  /// 30-second epochs written to the log.
  final int epochs;
  final DateTime? lastWrite;

  /// Loud stretches cut so far, classified when the night ends.
  final int sounds;

  /// In an interruption (a call, another app's audio).
  final bool paused;

  @override
  List<Object?> get props => [
    running,
    finishing,
    startedAt,
    logPath,
    epochs,
    lastWrite,
    sounds,
    paused,
  ];
}

/// How a night log ended, from its `end` line.
enum NightLogEnd {
  /// No `end` line: running, or killed and not recovered yet.
  open,
  stopped,
  limit,

  /// Recovered at a launch after the app died.
  interrupted,
}

/// A night's sound events by kind, from its `event` lines.
class SoundCounts extends Equatable {
  const SoundCounts({
    this.snoring = 0,
    this.cough = 0,
    this.speech = 0,
    this.noise = 0,
  });

  final int snoring;
  final int cough;
  final int speech;
  final int noise;

  @override
  List<Object?> get props => [snoring, cough, speech, noise];
}

class NightLogFile extends Equatable {
  const NightLogFile({
    required this.path,
    required this.name,
    required this.bytes,
    required this.end,
    this.startedAt,
    this.sounds = const SoundCounts(),
  });

  final String path;
  final String name;
  final int bytes;
  final NightLogEnd end;

  /// From the log's `start` line; null when it has none.
  final DateTime? startedAt;
  final SoundCounts sounds;

  @override
  List<Object?> get props => [path, name, bytes, end, startedAt, sounds];
}

/// Whether the device's sound classifier knows the labels the app needs.
class ClassifierLabels extends Equatable {
  const ClassifierLabels({
    required this.total,
    required this.snoring,
    required this.cough,
    required this.speech,
  });

  final int total;
  final bool snoring;
  final bool cough;
  final bool speech;

  @override
  List<Object?> get props => [total, snoring, cough, speech];
}

enum CaptureFailureReason { alreadyRunning, microphoneDenied, audioUnavailable }

final class CaptureFailure extends Failure {
  const CaptureFailure(this.reason, [super.message = 'Capture failed']);

  final CaptureFailureReason reason;
}

/// Added to the microphone's level in dBFS to show the room's level as dB
/// ([roomDb]). An estimate, not a calibrated sound pressure level: with it
/// the nights' default noise floor, -60 dBFS, reads as a quiet bedroom's
/// 34 dB, and speech nearby as about 60.
const roomDbOffset = 94.0;

/// The room's approximate level in dB for a microphone level of [dbfs];
/// never below 0.
double roomDb(double dbfs) => math.max(0, dbfs + roomDbOffset);

/// A moment of listening to the room: its [level] and the [kinds] the
/// device's classifier names in it. Only iOS names kinds; on Android
/// [kinds] is empty.
class RoomMoment extends Equatable {
  const RoomMoment({required this.level, this.kinds = const {}});

  /// In dBFS from the repository, in dB ([roomDb]) from `ListenToRoom`.
  final double level;

  /// Snoring, cough or speech; never noise.
  final Set<SoundKind> kinds;

  @override
  List<Object?> get props => [level, kinds];
}

/// A downloaded sound classifier the morning pass uses in place of the
/// built-in one; each event records its [id].
class SoundModel extends Equatable {
  const SoundModel({required this.id, required this.path});

  final String id;

  /// The model file's absolute path.
  final String path;

  @override
  List<Object?> get props => [id, path];
}

/// The file name of the night log at [path], which stays when the app's
/// folder moves.
String logName(String path) => path.split('/').last;

/// How far above the room's resting level a sound is noted at night, in
/// dB: forge_night_capture cuts a sound where the level is at least this
/// much over the night's noise floor.
const nightSoundsAbove = 15;
