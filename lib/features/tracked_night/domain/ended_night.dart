import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';

/// A tracked night as it ended. Not [saved] when its day already held a
/// tracked or wearable night: it is still checked in and reported.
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
  return Night(
    day: analysis.day,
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
    timeline: analysis.timeline,
    score: analysis.score,
    scoreVersion: SleepConstants.scoreVersion,
    interrupted: end == null || end.reason == NightEndReason.interrupted,
    lowSignal: analysis.lowSignal,
    updatedAt: now.toUtc(),
  );
}
