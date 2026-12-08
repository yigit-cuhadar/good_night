import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';

/// A night waking on [day] (a UTC midnight) at [wake] after going to bed
/// at [bed] the evening before (from noon on) or that morning, both
/// minutes after local midnight, in [offset] (and [wakeOffset] when the
/// clocks changed overnight). Phone nights have stages unless they are
/// null. [sun] is the day's sunrise and sunset, and [twilight] its civil
/// dawn and dusk, local minutes at waking.
Night insightsNight(
  DateTime day, {
  int bed = 23 * 60,
  int wake = 7 * 60,
  int? minutesAsleep,
  int score = 80,
  NightSource source = NightSource.phone,
  bool interrupted = false,
  (int, int, int)? stages = (30, 300, 90),
  Duration offset = Duration.zero,
  Duration? wakeOffset,
  ({int sunrise, int sunset})? sun,
  ({int dawn, int dusk})? twilight,
}) {
  DateTime? at(int? minute) => minute == null
      ? null
      : day.add(Duration(minutes: minute)).subtract(wakeOffset ?? offset);
  final localBed = DateTime.utc(
    day.year,
    day.month,
    day.day - (bed >= 12 * 60 ? 1 : 0),
  ).add(Duration(minutes: bed));
  final localWake = day.add(Duration(minutes: wake));
  final start = localBed.subtract(offset);
  final end = localWake.subtract(wakeOffset ?? offset);
  final manual = source == NightSource.manual;
  return Night(
    day: day,
    start: start,
    startOffset: offset,
    end: end,
    endOffset: wakeOffset ?? offset,
    source: source,
    minutesAsleep: minutesAsleep ?? end.difference(start).inMinutes,
    awakeMinutes: manual ? null : stages?.$1,
    lightMinutes: manual ? null : stages?.$2,
    deepMinutes: manual ? null : stages?.$3,
    score: SleepScore(
      total: score,
      partial: manual,
      duration: 40,
      efficiency: null,
      continuity: null,
      latency: null,
      regularity: 15,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    interrupted: interrupted,
    sunrise: at(sun?.sunrise),
    sunset: at(sun?.sunset),
    civilDawn: at(twilight?.dawn),
    civilDusk: at(twilight?.dusk),
    updatedAt: DateTime.utc(2026, 12, 1),
  );
}
