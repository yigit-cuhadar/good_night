import 'dart:convert';

import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/sleep_targets_repository.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';

/// A night log that starts at 23:00 UTC with [epochs] 30-second epochs:
/// restless for the first half hour, then still with a turn every 20
/// minutes. [still] makes every epoch motionless (a phone off the bed).
/// [end] is the `end` line's reason, or null for none; [gap] adds a pause.
/// From epoch [restlessFrom] on, every epoch moves (light sleep or awake).
NightLog nightLog({
  int epochs = 960,
  String? end = 'stopped',
  bool still = false,
  bool gap = false,
  int? restlessFrom,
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
      'levelMean': -60.0,
      'levelPeak': -50.0,
    });
  }
  if (gap) {
    lines.add({'type': 'gap', 'fromI': 300, 'toI': 310, 'reason': 'call'});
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
    analyseNight(log, defaultSleepTargets),
    DateTime.utc(2026, 12, 6, 7),
  );
}
