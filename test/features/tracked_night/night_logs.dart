import 'dart:convert';

import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';

/// A night log that starts at 23:00 UTC with [epochs] 30-second epochs:
/// restless for the first half hour, then still with a turn every 20
/// minutes. [still] makes every epoch motionless (a phone off the bed).
/// [end] is the `end` line's reason, or null for none; [gap] adds a pause.
/// From epoch [restlessFrom] on, every epoch moves (light sleep or awake).
/// In the last [playing] epochs the app played, 20 dB louder; the [deaf]
/// ones from epoch 400 on had no microphone.
/// [events] are `event` lines' fields after `type`.
NightLog nightLog({
  int epochs = 960,
  String? end = 'stopped',
  bool still = false,
  bool gap = false,
  int? restlessFrom,
  int playing = 0,
  int deaf = 0,
  List<Map<String, Object?>> events = const [],
}) {
  final lines = <Object>[
    {
      'type': 'start',
      'version': 1,
      'startedAt': '2026-12-05T23:00:00.000+00:00',
      'epochSeconds': 30,
      'platform': 'ios',
      'device': 'test',
      'battery': null,
      'charging': null,
    },
  ];
  for (var i = 0; i < epochs; i++) {
    if (gap && i >= 300 && i < 310) continue;
    final restless =
        !still && i < 60 || restlessFrom != null && i >= restlessFrom;
    final turn = !still && i % 40 == 0;
    lines.add({
      'type': 'epoch',
      'i': i,
      'activity': still
          ? 0.0
          : (restless || turn ? 2.0 : 0.01 + (i % 7) / 1000),
      'moves': restless || turn ? 3 : 0,
      'levelMean': i >= 400 && i < 400 + deaf
          ? -120.0
          : (i < epochs - playing ? -60.0 : -40.0),
      'levelPeak': -50.0,
      if (i >= epochs - playing) 'playing': true,
    });
  }
  if (gap) {
    lines.add({'type': 'gap', 'fromI': 300, 'toI': 310, 'reason': 'call'});
  }
  for (final event in events) {
    lines.add({'type': 'event', ...event});
  }
  if (end != null) {
    lines.add({
      'type': 'end',
      'i': epochs,
      'reason': end,
      'offset': '+00:00',
      'battery': null,
      'charging': null,
    });
  }
  return NightLog.parse(lines.map(jsonEncode).join('\n'));
}

/// The phone night [nightLog] gives with the same options.
Night phoneNight({
  int epochs = 960,
  String? end = 'stopped',
  bool still = false,
}) {
  final log = nightLog(epochs: epochs, end: end, still: still);
  return trackedNight(
    log,
    analyseNight(log, scoredTargets),
    DateTime.utc(2026, 12, 6, 7),
  );
}

/// An `event` line's fields: [kind] at [at] seconds from the start, for
/// [seconds], with [clip] as its file.
Map<String, Object?> soundLine(
  String kind, {
  double at = 3600,
  double seconds = 12,
  double peak = -30,
  String? clip,
}) => {
  'at': at,
  'seconds': seconds,
  'kind': kind,
  'label': kind == 'noise' ? null : kind,
  'confidence': kind == 'noise' ? null : .8,
  'peak': peak,
  'clip': clip,
  'model': 'apple-sound-v1',
};

/// The default targets as scored, with a fixed bed of 23:00.
const scoredTargets = SleepTargets(
  goalMinutes: 8 * 60,
  bedTime: 23 * 60,
  wakeTime: 7 * 60,
);
