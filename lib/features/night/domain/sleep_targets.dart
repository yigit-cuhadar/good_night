import 'package:forge_core/forge_core.dart';

/// The user's targets: the sleep goal and the wake time. They hold no bed:
/// the bed shown, reminded of and scored against is computed with the
/// smart window (`targetBedTime`), and only scoring builds `forge_sleep`'s
/// `SleepTargets` with it (`scoringTargets`).
class UserTargets extends Equatable {
  const UserTargets({required this.goalMinutes, required this.wakeTime});

  /// The wake times offered, minutes after midnight (D2b A).
  static const earliestWake = 4 * 60;
  static const latestWake = 12 * 60;

  /// The sleep goals offered, in minutes.
  static const shortestGoal = 4 * 60;
  static const longestGoal = 12 * 60;

  static bool offersWake(int wakeTime) =>
      wakeTime >= earliestWake && wakeTime <= latestWake;

  static bool offersGoal(int minutes) =>
      minutes >= shortestGoal && minutes <= longestGoal;

  /// Minutes asleep a night.
  final int goalMinutes;

  /// Minutes after local midnight.
  final int wakeTime;

  @override
  List<Object?> get props => [goalMinutes, wakeTime];
}

/// The targets until the user sets their own: eight hours, up at 07:00.
const defaultTargets = UserTargets(goalMinutes: 8 * 60, wakeTime: 7 * 60);
