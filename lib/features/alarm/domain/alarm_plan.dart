import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/sleep_targets.dart';
import 'alarm_settings.dart';

/// Night capture ends itself this long after Start
/// (`forge_night_capture`), so a ring due later never sounds: no such
/// alarm is set and no such snooze offered (the owner's call, 2026-12-07).
const longestNight = Duration(hours: 14);

const _minutesPerDay = 24 * 60;

/// The target bed time, minutes after midnight: the wake target less the
/// smart [window] and the sleep goal, which counts to the window's start.
/// Shown, reminded of and scored against ([scoringTargets]).
int targetBedTime(UserTargets targets, Duration window) =>
    (targets.wakeTime - window.inMinutes - targets.goalMinutes) %
    _minutesPerDay;

/// [targets] as a night is scored against them: the bed is
/// [targetBedTime], so regularity measures against the bed the reminder,
/// Tonight and the scenes show.
SleepTargets scoringTargets(UserTargets targets, Duration window) =>
    SleepTargets(
      goalMinutes: targets.goalMinutes,
      bedTime: targetBedTime(targets, window),
      wakeTime: targets.wakeTime,
    );

/// The sleep goal that makes [bed] the target bed time ([targetBedTime])
/// with [wake] and the smart [window], all in minutes after midnight but
/// the window. A goal outside the goals offered becomes the nearer of
/// the shortest and the longest, nearer as a bed on the clock, so the bed
/// it gives is the one closest to [bed].
int goalForBed(int bed, {required int wake, required Duration window}) {
  final goal = (wake - window.inMinutes - bed) % _minutesPerDay;
  if (goal >= UserTargets.shortestGoal && goal <= UserTargets.longestGoal) {
    return goal;
  }
  int apart(int a, int b) {
    final d = (a - b).abs();
    return d < _minutesPerDay - d ? d : _minutesPerDay - d;
  }

  return apart(goal, UserTargets.shortestGoal) <=
          apart(goal, UserTargets.longestGoal)
      ? UserTargets.shortestGoal
      : UserTargets.longestGoal;
}

/// [targetBedTime] of the default targets and window: 22:30.
final defaultTargetBedTime = targetBedTime(
  defaultTargets,
  const AlarmSettings().window,
);

/// Whether a ring at [at] comes before the night started at [start] ends
/// itself.
bool ringsInNight(DateTime at, DateTime start) =>
    !at.isAfter(start.add(longestNight));

/// [wake] in minutes after local midnight, or when it would ring after the
/// night started at [start] ends itself, the latest wake on a [step]-minute
/// clock that still rings.
int wakeInReach(int wake, DateTime start, int step) {
  if (ringsInNight(AlarmPlan(wake: wake).at(start), start)) return wake;
  final latest = start.add(longestNight);
  final minutes = latest.hour * 60 + latest.minute;
  return minutes - minutes % step;
}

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
