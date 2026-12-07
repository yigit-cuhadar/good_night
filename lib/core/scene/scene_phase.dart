import 'package:forge_sun/sun.dart';

/// The part of the day the scene shows. [firstLight] is the warm horizon
/// before sunrise, the sun still behind the hills.
enum ScenePhase { dusk, night, firstLight, dawn, day }

/// How long before waking the evening starts, for the sky without a sun
/// and for Puff.
const eveningBefore = Duration(hours: 13);
const _minutesPerDay = 24 * 60;

/// The phase at [minuteOfDay] (minutes after midnight) for a sleeper who goes
/// to bed at [bedtime] and wakes at [wake], both minutes after midnight: dusk
/// from [eveningBefore] the wake (18:00 for a 07:00 wake) to bedtime, night
/// until an hour before waking, dawn until three hours after waking, day
/// until the evening. A bedtime after midnight works; one before the
/// evening does not. The sky without the real sun ([sunPhaseAt]).
ScenePhase scenePhaseAt(
  int minuteOfDay, {
  required int bedtime,
  required int wake,
}) {
  int sinceEvening(int minute) =>
      (minute - wake + eveningBefore.inMinutes) % _minutesPerDay;
  final now = sinceEvening(minuteOfDay);
  if (now < sinceEvening(bedtime)) return ScenePhase.dusk;
  if (now < sinceEvening(wake - 60)) return ScenePhase.night;
  if (now < sinceEvening(wake + 180)) return ScenePhase.dawn;
  return ScenePhase.day;
}

/// The phase at the local time [now] under the real sun of [now]'s day,
/// which rises and sets ([SunDay.polar] null): dusk from half an hour
/// before sunset, night from civil dusk, first light from an hour before
/// waking at [wake] (minutes after midnight) or from civil dawn, whichever
/// is earlier, dawn from sunrise, day from an hour after sunrise. Where
/// civil twilight lasts all night, night falls an hour after sunset and
/// first light comes an hour before sunrise at the latest. Last evening's
/// sunset or civil dusk past midnight still holds after it (taken as
/// today's a day earlier), and a wake within an hour after midnight brings
/// first light before it.
ScenePhase sunPhaseAt(DateTime now, SunDay sun, {required int wake}) {
  final sunrise = sun.sunrise!.toLocal();
  final sunset = sun.sunset!.toLocal();
  final dusk = sun.civilDusk?.toLocal() ?? sunset.add(_hour);
  final civilDawn = sun.civilDawn?.toLocal() ?? sunrise.subtract(_hour);
  DateTime hourBeforeWaking(int days) =>
      DateTime(now.year, now.month, now.day + days, 0, wake).subtract(_hour);
  final waking = hourBeforeWaking(0);
  final firstLight = waking.isBefore(civilDawn) ? waking : civilDawn;
  if (now.isBefore(firstLight)) {
    if (now.isBefore(_dayBefore(sunset).subtract(_halfHour))) {
      return ScenePhase.day;
    }
    if (now.isBefore(_dayBefore(dusk))) return ScenePhase.dusk;
    return ScenePhase.night;
  }
  if (now.isBefore(sunrise)) return ScenePhase.firstLight;
  if (now.isBefore(sunrise.add(_hour))) return ScenePhase.dawn;
  if (now.isBefore(sunset.subtract(_halfHour))) return ScenePhase.day;
  if (!now.isBefore(hourBeforeWaking(1))) return ScenePhase.firstLight;
  if (now.isBefore(dusk)) return ScenePhase.dusk;
  return ScenePhase.night;
}

/// [time]'s clock time a calendar day earlier.
DateTime _dayBefore(DateTime time) => DateTime(
  time.year,
  time.month,
  time.day - 1,
  time.hour,
  time.minute,
  time.second,
);

/// The scene's phase at [now]: [sunPhaseAt] under [sun], [now]'s day's
/// real sun, when it rises and sets; otherwise [scenePhaseAt] on the
/// sleeper's [bedtime] and [wake].
ScenePhase skyPhaseAt(
  DateTime now,
  SunDay? sun, {
  required int bedtime,
  required int wake,
}) => sun != null && sun.polar == null
    ? sunPhaseAt(now, sun, wake: wake)
    : scenePhaseAt(now.hour * 60 + now.minute, bedtime: bedtime, wake: wake);

/// Sleep mode's sky at rest at [now]: night until first light, first light
/// until sunrise, then the risen sun (dawn); night all along without the
/// real sun ([sun] null or polar). A night started in the evening before
/// the sun has set is night too: only the morning's day is the risen sun.
/// [wake] as in [sunPhaseAt].
ScenePhase sleepPhaseAt(DateTime now, SunDay? sun, {required int wake}) {
  if (sun == null || sun.polar != null) return ScenePhase.night;
  return switch (sunPhaseAt(now, sun, wake: wake)) {
    ScenePhase.firstLight => ScenePhase.firstLight,
    ScenePhase.dawn => ScenePhase.dawn,
    ScenePhase.day => now.hour < 12 ? ScenePhase.dawn : ScenePhase.night,
    ScenePhase.dusk || ScenePhase.night => ScenePhase.night,
  };
}

/// How far the moon has crossed its arc at [now], 0 rising on the left to
/// 1 setting on the right: it rises at [bedtime] and sets at [end], or
/// without one at the next [wake] (both minutes after midnight); before
/// bedtime it waits at 0, after [end] it stays at 1.
double moonArcAt(
  DateTime now, {
  required int bedtime,
  required int wake,
  DateTime? end,
}) {
  var setAt = end ?? DateTime(now.year, now.month, now.day, 0, wake);
  if (end == null && setAt.isBefore(now)) {
    setAt = DateTime(now.year, now.month, now.day + 1, 0, wake);
  }
  var rise = DateTime(setAt.year, setAt.month, setAt.day, 0, bedtime);
  if (!rise.isBefore(setAt)) {
    rise = DateTime(setAt.year, setAt.month, setAt.day - 1, 0, bedtime);
  }
  final elapsed = now.difference(rise).inSeconds;
  return (elapsed / setAt.difference(rise).inSeconds).clamp(0, 1).toDouble();
}

const _hour = Duration(hours: 1);
const _halfHour = Duration(minutes: 30);
