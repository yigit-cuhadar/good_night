import 'package:forge_core/forge_core.dart';

/// Whether the alarm may show its notification (Snooze and Stop on a
/// locked phone); refused, it still rings. [unsupported] where there is no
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
    this.canSnooze = false,
    this.ringsAgainAt,
    this.snooze,
  });

  static const none = AlarmInfo(phase: AlarmPhase.none);

  final AlarmPhase phase;

  /// The set time.
  final DateTime? at;

  /// The wake window before [at]; null for a plain time.
  final Duration? window;

  /// When it first rang; null when it never did (the app was not running
  /// at its time, or was suspended past it).
  final DateTime? rangAt;
  final int snoozes;

  /// Ringing, and it may still be snoozed (below the snooze limit).
  final bool canSnooze;

  /// When the snoozed alarm rings again; null unless snoozed.
  final DateTime? ringsAgainAt;

  /// The snooze it was scheduled with.
  final Duration? snooze;

  /// Ringing or snoozed: woken, not yet stopped.
  bool get sounding =>
      phase == AlarmPhase.alerting || phase == AlarmPhase.snoozed;

  @override
  List<Object?> get props => [
    phase,
    at,
    window,
    rangAt,
    snoozes,
    canSnooze,
    ringsAgainAt,
    snooze,
  ];
}

/// An alarm to set. After [snoozeLimit] snoozes (none when null), or once
/// a snooze would ring again after [snoozeUntil] (none when null), only
/// Stop is offered, in the app and in the notification.
class AlarmRequest extends Equatable {
  const AlarmRequest({
    required this.at,
    this.window,
    required this.snooze,
    this.snoozeLimit,
    this.snoozeUntil,
  });

  final DateTime at;
  final Duration? window;
  final Duration snooze;
  final int? snoozeLimit;
  final DateTime? snoozeUntil;

  @override
  List<Object?> get props => [at, window, snooze, snoozeLimit, snoozeUntil];
}

enum AlarmFailureReason { unsupported, noAlarm, failed }

final class AlarmFailure extends Failure {
  const AlarmFailure(this.reason, [super.message = 'Alarm failed']);

  final AlarmFailureReason reason;
}
