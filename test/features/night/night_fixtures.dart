import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';

/// A manual night waking on [day] at 07:00 UTC after eight hours.
Night manualNight(DateTime day, {DateTime? updatedAt}) {
  final end = day.add(const Duration(hours: 7));
  return Night(
    day: day,
    start: end.subtract(const Duration(hours: 8)),
    startOffset: Duration.zero,
    end: end,
    endOffset: Duration.zero,
    source: NightSource.manual,
    minutesAsleep: 480,
    score: const SleepScore(
      total: 100,
      partial: true,
      duration: 40,
      efficiency: null,
      continuity: null,
      latency: null,
      regularity: 15,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    updatedAt: updatedAt ?? DateTime.utc(2026, 12, 5, 9),
  );
}
