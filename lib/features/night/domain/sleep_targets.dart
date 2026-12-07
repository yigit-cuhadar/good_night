import 'package:forge_sleep/forge_sleep.dart';

const _minutesPerDay = 24 * 60;

/// The user's targets, the sleep goal and the wake time (minutes after
/// midnight). Their bed is the wake less the goal; the bed shown, reminded
/// of and scored against counts the smart window too (`targetBedTime`).
SleepTargets sleepTargets({required int goalMinutes, required int wakeTime}) =>
    SleepTargets(
      goalMinutes: goalMinutes,
      bedTime: (wakeTime - goalMinutes) % _minutesPerDay,
      wakeTime: wakeTime,
    );

/// The targets until the user sets their own: eight hours, up at 07:00
/// (bed at 23:00, as [sleepTargets] derives it).
const defaultSleepTargets = SleepTargets(
  goalMinutes: 8 * 60,
  bedTime: 23 * 60,
  wakeTime: 7 * 60,
);
