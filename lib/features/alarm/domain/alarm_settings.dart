import 'package:forge_core/forge_core.dart';

/// Settings › Alarm: the snooze, how many snoozes, and the smart window
/// Night setup starts from each night.
class AlarmSettings extends Equatable {
  const AlarmSettings({
    this.snooze = const Duration(minutes: 5),
    this.snoozeLimit,
    this.window = const Duration(minutes: 30),
  });

  static const snoozes = [
    Duration(minutes: 5),
    Duration(minutes: 10),
    Duration(minutes: 15),
  ];

  /// Null is no limit.
  static const snoozeLimits = <int?>[null, 1, 2, 3];

  /// No smart window: Night setup starts with it off and the alarm rings
  /// at the wake time; the target bed is then wake − goal.
  static const off = Duration.zero;

  /// The window lengths; [window] is one of them or [off].
  static const windows = [
    Duration(minutes: 10),
    Duration(minutes: 20),
    Duration(minutes: 30),
    Duration(minutes: 45),
  ];

  final Duration snooze;

  /// Snoozes before the alarm offers only Stop; null for no limit.
  final int? snoozeLimit;
  final Duration window;

  AlarmSettings copyWith({
    Duration? snooze,
    int? Function()? snoozeLimit,
    Duration? window,
  }) => AlarmSettings(
    snooze: snooze ?? this.snooze,
    snoozeLimit: snoozeLimit == null ? this.snoozeLimit : snoozeLimit(),
    window: window ?? this.window,
  );

  @override
  List<Object?> get props => [snooze, snoozeLimit, window];
}
