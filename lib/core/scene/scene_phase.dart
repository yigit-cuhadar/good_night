/// The part of the day the scene shows.
enum ScenePhase { dusk, night, dawn, day }

const _eveningStart = 18 * 60;
const _minutesPerDay = 24 * 60;

/// The phase at [minuteOfDay] (minutes after midnight) for a sleeper who goes
/// to bed at [bedtime] and wakes at [wake], both minutes after midnight: dusk
/// from 18:00 to bedtime, night until an hour before waking, dawn until three
/// hours after waking, day until 18:00. A bedtime after midnight works; a
/// bedtime before 18:00 or a wake time that puts dawn past 18:00 does not.
ScenePhase scenePhaseAt(
  int minuteOfDay, {
  required int bedtime,
  required int wake,
}) {
  int sinceEvening(int minute) => (minute - _eveningStart) % _minutesPerDay;
  final now = sinceEvening(minuteOfDay);
  if (now < sinceEvening(bedtime)) return ScenePhase.dusk;
  if (now < sinceEvening(wake - 60)) return ScenePhase.night;
  if (now < sinceEvening(wake + 180)) return ScenePhase.dawn;
  return ScenePhase.day;
}
