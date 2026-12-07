import 'dart:math' as math;

import 'package:forge_health/domain.dart' as health;
import 'package:forge_sleep/forge_sleep.dart'
    show SleepConstants, SleepTargets, clockMinutes, fullScore;

import '../../night/domain/night.dart';

/// The health store's [night] as a [Night] of source health, scored by the
/// phone's formula against [targets]. In bed starts with the earliest
/// in-bed time before the first sleep, which then counts as awake and is
/// the latency; without in-bed time the night starts asleep and its
/// latency is unknown (null), scored as no wait. The night's day is
/// [nightDay] of its wake, as for the phone. Stretches between samples
/// are not measured; unstaged sleep stays asleep, and a night without
/// light, deep or REM has no stage minutes.
Night wearableNight(
  health.SleepNight night,
  SleepTargets targets,
  DateTime now,
) {
  final asleepAt = night.start.toUtc();
  final end = night.end.toUtc();
  final start = [
    asleepAt,
    for (final s in night.inBed) s.start.toUtc(),
  ].reduce((a, b) => a.isBefore(b) ? a : b);
  final timeline = <NightSegment>[
    if (start.isBefore(asleepAt))
      NightSegment(start, asleepAt, NightStage.awake),
  ];
  var cursor = asleepAt;
  for (final s in night.samples) {
    final from = s.start.toUtc();
    final to = s.end.toUtc();
    if (from.isAfter(cursor)) {
      timeline.add(NightSegment(cursor, from, NightStage.unknown));
    }
    timeline.add(NightSegment(from, to, _stage(s.stage)));
    if (to.isAfter(cursor)) cursor = to;
  }

  int minutes(Duration length) => (length.inSeconds / 60).round();
  final staged = night.staged > Duration.zero;
  int? stageMinutes(health.SleepStage stage) =>
      staged ? minutes(night.timeIn(stage)) : null;
  final asleep = night.asleep;
  final awake = minutes(night.timeIn(health.SleepStage.awake));
  final latency = start.isBefore(asleepAt)
      ? minutes(asleepAt.difference(start))
      : null;
  final efficiency = math.min(
    1.0,
    asleep.inSeconds / end.difference(start).inSeconds,
  );
  final awakenings = night.samples
      .where(
        (s) =>
            s.stage == health.SleepStage.awake &&
            s.duration.inMinutes >= SleepConstants.awakeningMinMinutes,
      )
      .length;
  return Night(
    day: nightDay(end.toLocal()),
    start: start,
    startOffset: start.toLocal().timeZoneOffset,
    end: end,
    endOffset: end.toLocal().timeZoneOffset,
    source: NightSource.health,
    minutesAsleep: minutes(asleep),
    minutesAwakeAfterOnset: awake,
    latencyMinutes: latency,
    awakenings: awakenings,
    efficiency: efficiency,
    // In bed before the first sleep is awake too, though not after onset.
    awakeMinutes: staged ? awake + (latency ?? 0) : null,
    lightMinutes: stageMinutes(health.SleepStage.light),
    deepMinutes: stageMinutes(health.SleepStage.deep),
    remMinutes: stageMinutes(health.SleepStage.rem),
    timeline: timeline,
    score: fullScore(
      minutesAsleep: asleep.inSeconds / 60,
      efficiency: efficiency,
      minutesAwakeAfterOnset: awake.toDouble(),
      latency: (latency ?? 0).toDouble(),
      bedClock: clockMinutes(start.toLocal()),
      wakeClock: clockMinutes(end.toLocal()),
      targets: targets,
    ),
    scoreVersion: SleepConstants.scoreVersion,
    sourceName: night.source.name,
    updatedAt: now.toUtc(),
  );
}

NightStage _stage(health.SleepStage stage) => switch (stage) {
  health.SleepStage.awake => NightStage.awake,
  health.SleepStage.light => NightStage.light,
  health.SleepStage.deep => NightStage.deep,
  health.SleepStage.rem => NightStage.rem,
  // buildNight keeps in-bed apart from the samples.
  health.SleepStage.asleep || health.SleepStage.inBed => NightStage.asleep,
};
