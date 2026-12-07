import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:forge_sun/sun.dart';

enum NightSource { phone, health, merged, manual }

/// What a score means, in four bands: poor under 60, fair from 60, good
/// from 80, great from 90.
enum ScoreBand {
  poor,
  fair,
  good,
  great;

  static ScoreBand of(int score) => switch (score) {
    >= 90 => great,
    >= 80 => good,
    >= 60 => fair,
    _ => poor,
  };
}

/// A tracked night's alarm: the set time, its smart window (null for
/// none), when it first rang (null when it never did) and its snoozes.
class WakeAlarm extends Equatable {
  const WakeAlarm({
    required this.at,
    this.window,
    this.rangAt,
    this.snoozes = 0,
  });

  final DateTime at;
  final Duration? window;
  final DateTime? rangAt;
  final int snoozes;

  @override
  List<Object?> get props => [at, window, rangAt, snoozes];
}

/// What a phone night heard, kept in its summary so a night restored
/// without its events still has it: minutes of snoring, coughs, stretches
/// of talking, and the mean of its epochs' sound levels in dBFS (null
/// without epochs).
class SoundSummary extends Equatable {
  const SoundSummary({
    required this.snoringMinutes,
    required this.coughs,
    required this.talking,
    this.meanNoise,
  });

  final int snoringMinutes;
  final int coughs;
  final int talking;
  final double? meanNoise;

  @override
  List<Object?> get props => [snoringMinutes, coughs, talking, meanNoise];
}

/// A month that holds at least one night.
typedef NightMonth = ({int year, int month});

/// One night's summary. A manual night has only its times, duration and
/// a partial score; the other values are null and its timeline is empty.
class Night extends Equatable {
  const Night({
    required this.day,
    required this.start,
    required this.startOffset,
    required this.end,
    required this.endOffset,
    required this.source,
    required this.minutesAsleep,
    this.minutesAwakeAfterOnset,
    this.latencyMinutes,
    this.awakenings,
    this.efficiency,
    this.awakeMinutes,
    this.lightMinutes,
    this.deepMinutes,
    this.timeline = const [],
    required this.score,
    required this.scoreVersion,
    this.edited = false,
    this.interrupted = false,
    this.lowSignal = false,
    this.alarm,
    this.sounds,
    this.mood,
    this.note,
    this.reportSeen = false,
    this.sunrise,
    this.sunset,
    required this.updatedAt,
  });

  /// A phone night shorter than this is too short to measure: it keeps its
  /// times and has no score.
  static const shortest = Duration(minutes: 20);

  /// The local date of the final wake, as a UTC midnight. One night a day.
  final DateTime day;

  /// Start and end in UTC, with the UTC offsets in force at each: local
  /// clock time is the instant plus its offset.
  final DateTime start;
  final Duration startOffset;
  final DateTime end;
  final Duration endOffset;

  final NightSource source;
  final int minutesAsleep;
  final int? minutesAwakeAfterOnset;
  final int? latencyMinutes;
  final int? awakenings;

  /// Minutes asleep over minutes in bed, 0-1.
  final double? efficiency;
  final int? awakeMinutes;
  final int? lightMinutes;
  final int? deepMinutes;
  final List<StageSegment> timeline;

  /// Its [SleepScore.partial] is the night's partial flag.
  final SleepScore score;
  final int scoreVersion;
  final bool edited;
  final bool interrupted;
  final bool lowSignal;

  /// The alarm set for a tracked night; null without one.
  final WakeAlarm? alarm;

  /// What a phone night heard; null for a night the phone did not listen
  /// to.
  final SoundSummary? sounds;

  /// The morning check-in: how the night felt, 1 (awful) to 5 (great), and
  /// a note; null until checked in.
  final int? mood;
  final String? note;

  /// The report was opened once, so it no longer replays the night.
  final bool reportSeen;

  /// The sunrise and sunset of [day] where the night was kept, in UTC;
  /// null in polar day or night or before any place was known.
  final DateTime? sunrise;
  final DateTime? sunset;
  final DateTime updatedAt;

  /// Whether the night shows its score: not when the app was killed during
  /// it (its wake time is unknown) nor when a phone night was too short.
  bool get scored => !interrupted && !short;

  /// A phone night under [shortest]: kept only by its times.
  bool get short =>
      source == NightSource.phone && end.difference(start) < shortest;

  /// [start] and [end] on the local clock, as UTC values whose fields are
  /// the wall-clock time.
  DateTime get localStart => start.add(startOffset);
  DateTime get localEnd => end.add(endOffset);

  /// This night with the morning check-in; an empty [note] is none.
  Night withCheckIn({
    required int mood,
    required String? note,
    required DateTime updatedAt,
  }) => _copy(
    mood: mood,
    note: note == null || note.trim().isEmpty ? null : note.trim(),
    reportSeen: reportSeen,
    updatedAt: updatedAt,
  );

  Night withReportSeen() =>
      _copy(mood: mood, note: note, reportSeen: true, updatedAt: updatedAt);

  Night withAlarm(WakeAlarm? alarm) => _copy(
    alarm: () => alarm,
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    updatedAt: updatedAt,
  );

  /// This night with [sun]'s sunrise and sunset.
  Night withSun(SunDay? sun) => _copy(
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    updatedAt: updatedAt,
    sun: () => (sun?.sunrise, sun?.sunset),
  );

  Night _copy({
    WakeAlarm? Function()? alarm,
    (DateTime?, DateTime?) Function()? sun,
    required int? mood,
    required String? note,
    required bool reportSeen,
    required DateTime updatedAt,
  }) => Night(
    day: day,
    start: start,
    startOffset: startOffset,
    end: end,
    endOffset: endOffset,
    source: source,
    minutesAsleep: minutesAsleep,
    minutesAwakeAfterOnset: minutesAwakeAfterOnset,
    latencyMinutes: latencyMinutes,
    awakenings: awakenings,
    efficiency: efficiency,
    awakeMinutes: awakeMinutes,
    lightMinutes: lightMinutes,
    deepMinutes: deepMinutes,
    timeline: timeline,
    score: score,
    scoreVersion: scoreVersion,
    edited: edited,
    interrupted: interrupted,
    lowSignal: lowSignal,
    alarm: alarm == null ? this.alarm : alarm(),
    sounds: sounds,
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    sunrise: sun == null ? sunrise : sun().$1,
    sunset: sun == null ? sunset : sun().$2,
    updatedAt: updatedAt,
  );

  @override
  List<Object?> get props => [
    day,
    start,
    startOffset,
    end,
    endOffset,
    source,
    minutesAsleep,
    minutesAwakeAfterOnset,
    latencyMinutes,
    awakenings,
    efficiency,
    awakeMinutes,
    lightMinutes,
    deepMinutes,
    timeline,
    score,
    scoreVersion,
    edited,
    interrupted,
    lowSignal,
    alarm,
    sounds,
    mood,
    note,
    reportSeen,
    sunrise,
    sunset,
    updatedAt,
  ];
}
