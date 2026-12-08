import 'package:good_night/features/night/domain/night.dart';

import '../night/night_fixtures.dart';

/// A measured night waking on [day], from [source].
Night measuredNight(DateTime day, NightSource source) {
  final manual = manualNight(day);
  return Night(
    day: day,
    start: manual.start,
    startOffset: const Duration(hours: 1),
    end: manual.end,
    endOffset: const Duration(hours: 1),
    source: source,
    minutesAsleep: 450,
    lightMinutes: 300,
    deepMinutes: 90,
    remMinutes: source == NightSource.phone ? null : 60,
    timeline: [NightSegment(manual.start, manual.end, NightStage.light)],
    score: manual.score,
    scoreVersion: manual.scoreVersion,
    mood: 4,
    note: 'Slept badly',
    sourceName: source == NightSource.phone ? null : 'Apple Watch',
    updatedAt: manual.updatedAt,
  );
}
