import 'package:forge_core/forge_core.dart';

/// Tonight's alarm as Night setup holds it: the latest wake on the local
/// clock, the smart window before it, and whether it is on at all. Off
/// keeps the time.
class AlarmPlan extends Equatable {
  const AlarmPlan({required this.wake, this.on = true, this.window});

  /// Minutes after local midnight.
  final int wake;
  final bool on;

  /// Null is no smart wake: it rings at the set time.
  final Duration? window;

  /// The first [wake] on the local clock after [now].
  DateTime at(DateTime now) {
    final today = DateTime(now.year, now.month, now.day, wake ~/ 60, wake % 60);
    return today.isAfter(now)
        ? today
        : DateTime(now.year, now.month, now.day + 1, wake ~/ 60, wake % 60);
  }

  AlarmPlan copyWith({int? wake, bool? on, Duration? Function()? window}) =>
      AlarmPlan(
        wake: wake ?? this.wake,
        on: on ?? this.on,
        window: window == null ? this.window : window(),
      );

  @override
  List<Object?> get props => [wake, on, window];
}
