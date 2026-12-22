import 'dart:math' as math;

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';

/// A tracked night as it ended, merged into its day's wearable night when
/// there was one. Not [saved] when the night its day held already stays:
/// it is still checked in and reported, and leaving the report says so.
class EndedNight extends Equatable {
  const EndedNight(this.night, {required this.saved});

  final Night night;
  final bool saved;

  @override
  List<Object?> get props => [night, saved];
}

/// The phone night [log] gives through [analysis]. Interrupted only when
/// the app died during it: a pause (a gap) still has a known wake.
Night trackedNight(NightLog log, NightAnalysis analysis, DateTime now) {
  final metrics = analysis.metrics;
  final end = log.end;
  // The wake is the end of the last sleep, as a wearable's night ends with
  // its last sleep sample, so a Stop a while after waking files the night
  // on the same day as the watch's; without stages it is the Stop.
  final wake =
      analysis.timeline
          .where(
            (s) => s.stage == SleepStage.light || s.stage == SleepStage.deep,
          )
          .lastOrNull
          ?.end ??
      analysis.end;
  return Night(
    // forge_sleep files a night by the date of its wake; the app files a
    // wake after 18:00 on the next day, as a wearable's.
    day: nightDay(wake.add(analysis.wakeOffset)),
    start: analysis.start,
    startOffset: analysis.offset,
    end: analysis.end,
    endOffset: analysis.wakeOffset,
    source: NightSource.phone,
    minutesAsleep:
        metrics?.minutesAsleep ??
        analysis.end.difference(analysis.start).inMinutes,
    minutesAwakeAfterOnset: metrics?.minutesAwakeAfterOnset,
    latencyMinutes: metrics?.latencyMinutes,
    awakenings: metrics?.awakenings,
    efficiency: metrics?.efficiency,
    awakeMinutes: metrics?.awakeMinutes,
    lightMinutes: metrics?.lightMinutes,
    deepMinutes: metrics?.deepMinutes,
    timeline: [
      for (final s in analysis.timeline)
        NightSegment(s.start, s.end, switch (s.stage) {
          SleepStage.awake => NightStage.awake,
          SleepStage.light => NightStage.light,
          SleepStage.deep => NightStage.deep,
          SleepStage.unknown => NightStage.unknown,
        }),
    ],
    score: analysis.score,
    scoreVersion: SleepConstants.scoreVersion,
    interrupted: end == null || end.reason == NightEndReason.interrupted,
    lowSignal: analysis.lowSignal,
    sounds: soundSummary(log),
    updatedAt: now.toUtc(),
  );
}

/// What [log] heard. Snoring counts in whole minutes of its events, at
/// least one when there was any; talking is the speech events. The mean
/// noise leaves out the epochs the app played in, which are not the room's.
SoundSummary soundSummary(NightLog log) {
  int count(String kind) => log.events.where((e) => e.kind == kind).length;
  final snoring = log.events
      .where((e) => e.kind == 'snoring')
      .fold(0.0, (sum, e) => sum + e.seconds);
  final levels = [
    for (final e in log.epochs)
      if (!e.playing) e.levelMean,
  ];
  return SoundSummary(
    snoringMinutes: snoring == 0 ? 0 : math.max(1, (snoring / 60).round()),
    coughs: count('cough'),
    talking: count('speech'),
    meanNoise: levels.isEmpty
        ? null
        : levels.reduce((a, b) => a + b) / levels.length,
  );
}
