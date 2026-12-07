import 'dart:math' as math;

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';

/// The numbers Insights is built on.
abstract final class InsightsConstants {
  /// Counted nights a period needs before it is summarised.
  static const periodNights = 3;

  /// Counted nights a factor needs both with it and without it.
  static const factorNights = 5;

  /// Days, today included, that factors look back over.
  static const factorDays = 90;

  /// Steps that make the day before a night an active day.
  static const activeDaySteps = 10000;

  /// How close to bed a workout must end to count as late.
  static const lateWorkout = Duration(hours: 3);
}

/// The nights Insights counts: those that show a score ([Night.scored]).
/// An interrupted night's wake is unknown and a too-short one is not a
/// night's sleep, so neither counts anywhere.
bool countsInInsights(Night night) => night.scored;

/// A run of days, [first] to [last] inclusive, as UTC midnights like
/// [Night.day].
class InsightsPeriod extends Equatable {
  const InsightsPeriod(this.first, this.last);

  /// Seven days from [first]; which day a week starts on is the caller's.
  InsightsPeriod.week(DateTime first)
    : this(_date(first), DateTime.utc(first.year, first.month, first.day + 6));

  InsightsPeriod.month(int year, int month)
    : this(DateTime.utc(year, month), DateTime.utc(year, month + 1, 0));

  final DateTime first;
  final DateTime last;

  bool contains(DateTime day) => !day.isBefore(first) && !day.isAfter(last);

  @override
  List<Object?> get props => [first, last];
}

/// One counted night of a period.
class InsightsNight extends Equatable {
  const InsightsNight({
    required this.day,
    required this.score,
    required this.partial,
    required this.minutesAsleep,
  });

  final DateTime day;
  final int score;
  final bool partial;
  final int minutesAsleep;

  @override
  List<Object?> get props => [day, score, partial, minutesAsleep];
}

/// Clock times of a period, in minutes after local midnight. Times are
/// placed on the 24-hour circle around their circular mean, so 23:30 and
/// 00:30 are an hour apart and centre on 00:00.
class ClockRange extends Equatable {
  const ClockRange({
    required this.earliest,
    required this.latest,
    required this.typical,
    required this.spread,
  });

  final int earliest;
  final int latest;

  /// The circular mean.
  final int typical;

  /// The root mean square of the times' distances from [typical], in
  /// minutes.
  final double spread;

  @override
  List<Object?> get props => [earliest, latest, typical, spread];
}

/// Each stage's share of the staged minutes of a period's nights, pooled
/// over [nights] nights; the shares add up to 1. REM comes only from a
/// wearable's nights: the phone counts it as light.
class StageShares extends Equatable {
  const StageShares({
    required this.awake,
    required this.light,
    required this.deep,
    this.rem = 0,
    required this.nights,
  });

  final double awake;
  final double light;
  final double deep;
  final double rem;
  final int nights;

  @override
  List<Object?> get props => [awake, light, deep, rem, nights];
}

class PeriodSummary extends Equatable {
  const PeriodSummary({
    required this.period,
    required this.goalMinutes,
    required this.nights,
    required this.bed,
    required this.wake,
    required this.stages,
    required this.debtMinutes,
  });

  final InsightsPeriod period;
  final int goalMinutes;

  /// The counted nights, oldest first.
  final List<InsightsNight> nights;
  final ClockRange bed;
  final ClockRange wake;

  /// Null when no counted night has stages.
  final StageShares? stages;

  /// [sleepDebt] on the period's last day, or today while it runs.
  final int debtMinutes;

  double get meanScore => _mean(nights.map((n) => n.score));

  double get meanMinutesAsleep => _mean(nights.map((n) => n.minutesAsleep));

  /// The mean of the bed and wake spreads, in minutes; lower is steadier.
  double get regularity => (bed.spread + wake.spread) / 2;

  @override
  List<Object?> get props => [
    period,
    goalMinutes,
    nights,
    bed,
    wake,
    stages,
    debtMinutes,
  ];
}

/// The summary of [period] from [nights] (any order, any days), or null
/// with fewer than [InsightsConstants.periodNights] counted nights in it.
/// [today] is the local date as a UTC midnight; sleep debt needs the
/// nights of the 14 days before the period's end, which [nights] holds.
PeriodSummary? summarizePeriod(
  List<Night> nights, {
  required InsightsPeriod period,
  required int goalMinutes,
  required DateTime today,
}) {
  final counted = nights.where(countsInInsights).toList()
    ..sort((a, b) => a.day.compareTo(b.day));
  final inPeriod = [
    for (final n in counted)
      if (period.contains(n.day)) n,
  ];
  if (inPeriod.length < InsightsConstants.periodNights) return null;
  final debtDay = today.isBefore(period.last) ? today : period.last;
  return PeriodSummary(
    period: period,
    goalMinutes: goalMinutes,
    nights: [
      for (final n in inPeriod)
        InsightsNight(
          day: n.day,
          score: n.score.total,
          partial: n.score.partial,
          minutesAsleep: n.minutesAsleep,
        ),
    ],
    bed: clockRange([for (final n in inPeriod) _minuteOfDay(n.localStart)]),
    wake: clockRange([for (final n in inPeriod) _minuteOfDay(n.localEnd)]),
    stages: _stageShares(inPeriod),
    debtMinutes: sleepDebt(
      {for (final n in counted) n.day: n.minutesAsleep},
      goalMinutes,
      debtDay,
    ),
  );
}

/// The range of [minutes] (each 0-1439, at least one) on the 24-hour
/// circle.
ClockRange clockRange(List<int> minutes) {
  const day = 24 * 60;
  var sin = 0.0;
  var cos = 0.0;
  for (final m in minutes) {
    final angle = m / day * 2 * math.pi;
    sin += math.sin(angle);
    cos += math.cos(angle);
  }
  final centre = (math.atan2(sin, cos) / (2 * math.pi) * day) % day;
  // Each time as its signed distance from the centre, within half a day.
  final offsets = [
    for (final m in minutes) (m - centre + day / 2) % day - day / 2,
  ];
  final variance = _mean(offsets.map((o) => o * o));
  int clock(double offset) => (centre + offset).round() % day;
  return ClockRange(
    earliest: clock(offsets.reduce(math.min)),
    latest: clock(offsets.reduce(math.max)),
    typical: clock(0),
    spread: math.sqrt(variance),
  );
}

StageShares? _stageShares(List<Night> nights) {
  var awake = 0;
  var light = 0;
  var deep = 0;
  var rem = 0;
  var staged = 0;
  for (final n in nights) {
    final r = n.remMinutes ?? 0;
    if ((n.awakeMinutes, n.lightMinutes, n.deepMinutes)
        case (final a?, final l?, final d?) when a + l + d + r > 0) {
      awake += a;
      light += l;
      deep += d;
      rem += r;
      staged++;
    }
  }
  if (staged == 0) return null;
  final total = awake + light + deep + rem;
  return StageShares(
    awake: awake / total,
    light: light / total,
    deep: deep / total,
    rem: rem / total,
    nights: staged,
  );
}

int _minuteOfDay(DateTime local) => local.hour * 60 + local.minute;

DateTime _date(DateTime day) => DateTime.utc(day.year, day.month, day.day);

double _mean(Iterable<num> values) =>
    values.fold<double>(0, (sum, v) => sum + v) / values.length;
