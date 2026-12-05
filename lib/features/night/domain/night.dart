import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

enum NightSource { phone, health, merged, manual }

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
    required this.updatedAt,
  });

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
  final DateTime updatedAt;

  /// [start] and [end] on the local clock, as UTC values whose fields are
  /// the wall-clock time.
  DateTime get localStart => start.add(startOffset);
  DateTime get localEnd => end.add(endOffset);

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
    updatedAt,
  ];
}
