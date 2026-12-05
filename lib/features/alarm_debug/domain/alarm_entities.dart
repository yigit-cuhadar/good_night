import 'package:forge_core/forge_core.dart';

/// Whether the app may set alarms; [unsupported] where there is no system
/// alarm.
enum AlarmAccess { unsupported, notDetermined, denied, authorized }

/// Where the one alarm stands; [stopped] stays until the next schedule or
/// cancel.
enum AlarmPhase { none, scheduled, alerting, snoozed, stopped }

class AlarmInfo extends Equatable {
  const AlarmInfo({
    required this.phase,
    this.at,
    this.window,
    this.rangAt,
    this.snoozes = 0,
  });

  static const none = AlarmInfo(phase: AlarmPhase.none);

  final AlarmPhase phase;

  /// The set time.
  final DateTime? at;

  /// The wake window before [at]; null for a plain time.
  final Duration? window;

  /// When it first rang; the time it was due when the app did not see it.
  final DateTime? rangAt;
  final int snoozes;

  @override
  List<Object?> get props => [phase, at, window, rangAt, snoozes];
}

/// An alarm to set. After [snoozeLimit] snoozes (none when null) only Stop
/// is offered.
class AlarmRequest extends Equatable {
  const AlarmRequest({
    required this.at,
    this.window,
    required this.snooze,
    this.snoozeLimit,
  });

  final DateTime at;
  final Duration? window;
  final Duration snooze;
  final int? snoozeLimit;

  @override
  List<Object?> get props => [at, window, snooze, snoozeLimit];
}

enum AlarmFailureReason { unsupported, notAuthorized, noAlarm, failed }

final class AlarmFailure extends Failure {
  const AlarmFailure(this.reason, [super.message = 'Alarm failed']);

  final AlarmFailureReason reason;
}
