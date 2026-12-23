import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_tag.dart';

/// A merged night on [day] holding every field the cloud keeps, written
/// at [updatedAt].
Night fullNight(DateTime day, {DateTime? updatedAt}) {
  final end = day.add(const Duration(hours: 6, minutes: 30));
  final start = end.subtract(const Duration(hours: 8));
  return Night(
    day: day,
    start: start,
    startOffset: const Duration(minutes: 60),
    end: end,
    endOffset: const Duration(minutes: 60),
    source: NightSource.merged,
    minutesAsleep: 440,
    minutesAwakeAfterOnset: 25,
    latencyMinutes: 15,
    awakenings: 3,
    efficiency: .917,
    awakeMinutes: 40,
    lightMinutes: 250,
    deepMinutes: 90,
    remMinutes: 100,
    timeline: [
      NightSegment(
        start,
        start.add(const Duration(hours: 1)),
        NightStage.light,
      ),
      NightSegment(start.add(const Duration(hours: 1)), end, NightStage.deep),
    ],
    score: const SleepScore(
      total: 84,
      partial: false,
      duration: 36.5,
      efficiency: 18,
      continuity: 12.25,
      latency: 8,
      regularity: 9.5,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    edited: true,
    lowSignal: true,
    alarm: WakeAlarm(
      at: end,
      window: const Duration(minutes: 30),
      rangAt: end.subtract(const Duration(minutes: 12)),
      snoozes: 1,
    ),
    sounds: const SoundSummary(
      snoringMinutes: 3,
      coughs: 2,
      talking: 1,
      meanNoise: -48.5,
    ),
    mood: 4,
    note: 'Coffee after 4 pm.',
    sourceName: 'Apple Watch',
    phoneStart: start.add(const Duration(minutes: 5)),
    sunrise: day.add(const Duration(hours: 7, minutes: 39)),
    sunset: day.add(const Duration(hours: 16, minutes: 14)),
    civilDawn: day.add(const Duration(hours: 7, minutes: 3)),
    civilDusk: day.add(const Duration(hours: 16, minutes: 50)),
    tags: const {NightTag.caffeineLate, NightTag.stress},
    soundsPlayed: [
      (from: start, to: start.add(const Duration(minutes: 45))),
      (
        from: start.add(const Duration(hours: 2)),
        to: start.add(const Duration(hours: 2, minutes: 20)),
      ),
    ],
    updatedAt: updatedAt ?? day.add(const Duration(hours: 8, milliseconds: 5)),
  );
}

/// The night of [day] as the health import makes it: [fullNight]'s
/// measurement and nothing the user or the phone added.
Night importedNight(DateTime day, {DateTime? updatedAt}) {
  final full = fullNight(day);
  return Night(
    day: day,
    start: full.start,
    startOffset: full.startOffset,
    end: full.end,
    endOffset: full.endOffset,
    source: NightSource.health,
    minutesAsleep: full.minutesAsleep,
    lightMinutes: full.lightMinutes,
    deepMinutes: full.deepMinutes,
    remMinutes: full.remMinutes,
    timeline: full.timeline,
    score: full.score,
    scoreVersion: full.scoreVersion,
    sourceName: full.sourceName,
    updatedAt: updatedAt ?? full.updatedAt,
  );
}
