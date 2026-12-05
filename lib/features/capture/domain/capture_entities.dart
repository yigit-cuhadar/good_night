import 'package:forge_core/forge_core.dart';

/// The overnight session as the device reports it.
class CaptureSession extends Equatable {
  const CaptureSession({
    required this.running,
    this.startedAt,
    this.epochs = 0,
    this.lastWrite,
    this.events = 0,
    this.clips = 0,
    this.paused = false,
  });

  static const none = CaptureSession(running: false);

  final bool running;
  final DateTime? startedAt;

  /// 30-second epochs written to the log.
  final int epochs;
  final DateTime? lastWrite;
  final int events;
  final int clips;

  /// In an interruption (a call, another app's audio).
  final bool paused;

  @override
  List<Object?> get props => [
    running,
    startedAt,
    epochs,
    lastWrite,
    events,
    clips,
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

class NightLogFile extends Equatable {
  const NightLogFile({
    required this.path,
    required this.name,
    required this.bytes,
    required this.end,
  });

  final String path;
  final String name;
  final int bytes;
  final NightLogEnd end;

  @override
  List<Object?> get props => [path, name, bytes, end];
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
