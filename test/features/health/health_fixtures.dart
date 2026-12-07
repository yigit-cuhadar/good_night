import 'package:forge_health/forge_health.dart';

const watch = SleepSource('com.apple.health.watch', 'Apple Watch');
const phone = SleepSource('com.apple.health.phone', 'iPhone');

/// Local [hour]:[minute] on the evening of 5 December 2026 (hours from 24
/// on are the morning after).
DateTime at(int hour, [int minute = 0]) => DateTime(2026, 12, 5, hour, minute);

SleepSample sample(
  SleepStage stage,
  DateTime start,
  DateTime end, {
  SleepSource source = watch,
}) => SleepSample(source: source, start: start, end: end, stage: stage);

/// A watch's night waking on 6 December at 07:00, in bed from 22:30 as
/// the phone noted: 30 minutes in bed before sleep, light 4 h 55 min, deep
/// 1 h, REM 2 h 50 min, 5 minutes awake and 10 minutes without data.
List<SleepSample> watchNight() => [
  sample(SleepStage.inBed, at(22, 30), at(31, 5), source: phone),
  sample(SleepStage.light, at(23), at(25)),
  sample(SleepStage.deep, at(25), at(26)),
  sample(SleepStage.rem, at(26), at(27)),
  sample(SleepStage.awake, at(27), at(27, 5)),
  sample(SleepStage.light, at(27, 5), at(29)),
  sample(SleepStage.rem, at(29, 10), at(31)),
];
