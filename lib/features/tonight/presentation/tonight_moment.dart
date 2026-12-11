import 'package:forge_sun/sun.dart';

import '../../../core/mascot/puff.dart';
import '../../../core/scene/night_scene.dart';
import '../../../core/widgets/gn_time_format.dart';
import '../../night/domain/night.dart';
import '../../sun/domain/sky.dart';
import '../../night/domain/sleep_targets.dart';

/// The night Tonight speaks of as last night at [now]: today's once it
/// has ended, or yesterday's until an hour before the wake target.
Night? lastNight(DateTime now, UserTargets targets, List<Night> nights) {
  final today = DateTime.utc(now.year, now.month, now.day);
  final ended = nights.where((n) => n.day == today).firstOrNull;
  if (ended != null) return ended;
  if (now.hour * 60 + now.minute >= targets.wakeTime - 60) return null;
  final yesterday = DateTime.utc(now.year, now.month, now.day - 1);
  return nights.where((n) => n.day == yesterday).firstOrNull;
}

/// Whether Tonight shows last night's card instead of tonight's plan: once
/// today's night has ended, until 18:00.
bool showsLastNight(DateTime now, List<Night> nights) {
  final today = DateTime.utc(now.year, now.month, now.day);
  return now.hour < 18 && nights.any((n) => n.day == today);
}

/// Today's sun for Tonight's morning light line at [now]: shown from
/// waking (today's night has ended) until noon, when the sun rises today;
/// null otherwise.
SunDay? morningLight(DateTime now, List<Night> nights, SunDay? sun) {
  if (now.hour >= 12 || sun == null || sun.polar != null) return null;
  return showsLastNight(now, nights) ? sun : null;
}

/// Puff's state at [minuteOfDay] by the sleeper's [bedtime] and [wake]
/// (all minutes after midnight), whatever the sky does: idle until an hour
/// before bed, sleepy until an hour before waking, waking for three hours
/// after, then idle. As [scenePhaseAt], the evening starts [eveningBefore]
/// the wake; a bedtime less than an hour after it does not work.
PuffState puffAt(int minuteOfDay, {required int bedtime, required int wake}) {
  int sinceEvening(int minute) =>
      (minute - wake + eveningBefore.inMinutes) % (24 * 60);
  final now = sinceEvening(minuteOfDay);
  if (now < sinceEvening(bedtime - 60)) return PuffState.idle;
  if (now < sinceEvening(wake - 60)) return PuffState.sleepy;
  if (now < sinceEvening(wake + 180)) return PuffState.waking;
  return PuffState.idle;
}

/// What Tonight shows at a moment: the scene's phase under [sky]'s real
/// sun, the moon of the night and how far it has crossed from bedtime to
/// waking, Puff's state by the sleeper's target [bedtime] and [wake]
/// (minutes after midnight), the greeting and the day.
class TonightMoment {
  factory TonightMoment.at(
    DateTime time, {
    required int bedtime,
    required int wake,
    required Sky sky,
  }) => TonightMoment._(
    phase: skyPhaseAt(time, sky.on(time), bedtime: bedtime, wake: wake),
    moon: SceneMoon.of(sky.moonAt(time)),
    arc: moonArcAt(time, bedtime: bedtime, wake: wake),
    puff: puffAt(time.hour * 60 + time.minute, bedtime: bedtime, wake: wake),
    greeting: switch (time.hour) {
      >= 5 && < 12 => Greeting.morning,
      >= 12 && < 18 => Greeting.afternoon,
      _ => Greeting.evening,
    },
    weekday: weekdayOf(time),
  );

  const TonightMoment._({
    required this.phase,
    required this.moon,
    required this.arc,
    required this.puff,
    required this.greeting,
    required this.weekday,
  });

  /// "Monday" for a [time] on a Monday, in the app's language.
  static String weekdayOf(DateTime time) => gnFormatWeekday(time);

  final ScenePhase phase;
  final SceneMoon moon;
  final double arc;
  final PuffState puff;
  final Greeting greeting;
  final String weekday;
}

/// Tonight's greeting by the time of day.
enum Greeting { morning, afternoon, evening }
