import 'dart:math' as math;

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';
import '../../night/domain/sleep_targets.dart';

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

/// How many nights a period of Insights covers.
enum InsightsSpan {
  week(7),
  month(30);

  const InsightsSpan(this.days);

  final int days;
}

/// A run of days, [first] to [last] inclusive, as UTC midnights like
/// [Night.day].
class InsightsPeriod extends Equatable {
  const InsightsPeriod(this.first, this.last);

  /// The [span]'s days ending [back] whole periods before [today] (a UTC
  /// midnight); 0 ends today.
  factory InsightsPeriod.back(InsightsSpan span, DateTime today, int back) {
    final last = DateTime.utc(
      today.year,
      today.month,
      today.day - back * span.days,
    );
    return InsightsPeriod(
      DateTime.utc(last.year, last.month, last.day - span.days + 1),
      last,
    );
  }

  final DateTime first;
  final DateTime last;

  /// Its days, oldest first.
  List<DateTime> get days => [
    for (
      var day = first;
      !day.isAfter(last);
      day = DateTime.utc(day.year, day.month, day.day + 1)
    )
      day,
  ];

  /// As many days, ending the day before [first].
  InsightsPeriod get previous {
    final length = days.length;
    return InsightsPeriod(
      DateTime.utc(first.year, first.month, first.day - length),
      DateTime.utc(first.year, first.month, first.day - 1),
    );
  }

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
    required this.bed,
    required this.wake,
    this.sun,
  });

  final DateTime day;
  final int score;
  final bool partial;
  final int minutesAsleep;

  /// Local clock times, in minutes after midnight.
  final int bed;
  final int wake;

  /// The sunrise and sunset of [day] where the night was kept, with its
  /// civil dawn and dusk when the night kept them, as local clock times at
  /// waking in minutes after midnight; null without sunrise and sunset.
  final ({int sunrise, int sunset, int? civilDawn, int? civilDusk})? sun;

  @override
  List<Object?> get props => [
    day,
    score,
    partial,
    minutesAsleep,
    bed,
    wake,
    sun,
  ];
}

/// The sun over a period's counted nights that kept their day's sunrise
/// and sunset: the day length of the oldest and the newest of them, and
/// where waking fell against sunrise.
class DaylightSummary extends Equatable {
  const DaylightSummary({
    required this.firstDay,
    required this.firstMinutes,
    required this.lastDay,
    required this.lastMinutes,
    required this.wakeAfterSunrise,
  });

  final DateTime firstDay;

  /// The day length of [firstDay], sunrise to sunset.
  final int firstMinutes;
  final DateTime lastDay;
  final int lastMinutes;

  /// The mean minutes from sunrise to waking; negative before sunrise.
  final double wakeAfterSunrise;

  @override
  List<Object?> get props => [
    firstDay,
    firstMinutes,
    lastDay,
    lastMinutes,
    wakeAfterSunrise,
  ];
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

/// The staged minutes of a period's nights, pooled over the [nights] that
/// have stages: each stage's share of them (the shares add up to 1) and its
/// minutes on an average one of those nights. REM comes only from a
/// wearable's nights: the phone counts it as light.
class StageShares extends Equatable {
  const StageShares({
    required this.awakeMinutes,
    required this.lightMinutes,
    required this.deepMinutes,
    this.remMinutes = 0,
    required this.nights,
  });

  /// Pooled over the [nights].
  final int awakeMinutes;
  final int lightMinutes;
  final int deepMinutes;
  final int remMinutes;
  final int nights;

  int get _total => awakeMinutes + lightMinutes + deepMinutes + remMinutes;

  double get awake => awakeMinutes / _total;
  double get light => lightMinutes / _total;
  double get deep => deepMinutes / _total;
  double get rem => remMinutes / _total;

  double get averageAwake => awakeMinutes / nights;
  double get averageLight => lightMinutes / nights;
  double get averageDeep => deepMinutes / nights;
  double get averageRem => remMinutes / nights;

  @override
  List<Object?> get props => [
    awakeMinutes,
    lightMinutes,
    deepMinutes,
    remMinutes,
    nights,
  ];
}

/// The sleep debt at the end of [period]
/// ([SleepConstants.sleepDebtDays] days), with each day's minutes asleep.
class DebtSummary extends Equatable {
  const DebtSummary({
    required this.period,
    required this.minutesAsleep,
    required this.minutes,
  });

  final InsightsPeriod period;

  /// One per day of [period], oldest first; null for a day with no counted
  /// night, which adds nothing.
  final List<int?> minutesAsleep;

  /// [sleepDebt] on the period's last day.
  final int minutes;

  @override
  List<Object?> get props => [period, minutesAsleep, minutes];
}

class PeriodSummary extends Equatable {
  const PeriodSummary({
    required this.period,
    required this.goalMinutes,
    required this.nights,
    required this.bed,
    required this.wake,
    required this.stages,
    required this.debt,
    this.daylight,
  });

  final InsightsPeriod period;
  final int goalMinutes;

  /// The counted nights, oldest first.
  final List<InsightsNight> nights;
  final ClockRange bed;
  final ClockRange wake;

  /// Null when no counted night has stages.
  final StageShares? stages;

  /// Over the [SleepConstants.sleepDebtDays] days ending on the period's
  /// last day.
  final DebtSummary debt;

  /// Null when no counted night kept its day's sun.
  final DaylightSummary? daylight;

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
    debt,
    daylight,
  ];
}

/// A period of Insights: its counted nights, its summary once it has
/// [InsightsConstants.periodNights] of them, and the previous period's to
/// compare with.
class PeriodInsights extends Equatable {
  const PeriodInsights({
    required this.period,
    required this.targets,
    required this.nights,
    required this.summary,
    required this.previous,
  });

  final InsightsPeriod period;
  final UserTargets targets;

  /// The counted nights, oldest first, however few.
  final List<InsightsNight> nights;

  /// Null with fewer than [InsightsConstants.periodNights] counted nights.
  final PeriodSummary? summary;

  /// The summary of [InsightsPeriod.previous], when it has one.
  final PeriodSummary? previous;

  /// Counted nights still missing before the period is summarised.
  int get nightsToGo =>
      math.max(0, InsightsConstants.periodNights - nights.length);

  @override
  List<Object?> get props => [period, targets, nights, summary, previous];
}

/// [period] and the one before it from [nights] (any order, any days, those
/// of the [SleepConstants.sleepDebtDays] days before each period's end
/// included).
PeriodInsights periodInsights(
  List<Night> nights, {
  required InsightsPeriod period,
  required UserTargets targets,
}) {
  final counted = nights.where(countsInInsights).toList()
    ..sort((a, b) => a.day.compareTo(b.day));
  return PeriodInsights(
    period: period,
    targets: targets,
    nights: [
      for (final n in counted)
        if (period.contains(n.day)) _insightsNight(n),
    ],
    summary: summarizePeriod(
      counted,
      period: period,
      goalMinutes: targets.goalMinutes,
    ),
    previous: summarizePeriod(
      counted,
      period: period.previous,
      goalMinutes: targets.goalMinutes,
    ),
  );
}

/// The summary of [period] from [nights] (any order, any days), or null
/// with fewer than [InsightsConstants.periodNights] counted nights in it.
/// Sleep debt needs the nights of the 14 days before the period's end,
/// which [nights] holds.
PeriodSummary? summarizePeriod(
  List<Night> nights, {
  required InsightsPeriod period,
  required int goalMinutes,
}) {
  final counted = nights.where(countsInInsights).toList()
    ..sort((a, b) => a.day.compareTo(b.day));
  final inPeriod = [
    for (final n in counted)
      if (period.contains(n.day)) n,
  ];
  if (inPeriod.length < InsightsConstants.periodNights) return null;
  final asleep = {for (final n in counted) n.day: n.minutesAsleep};
  final last = period.last;
  final debtPeriod = InsightsPeriod(
    DateTime.utc(
      last.year,
      last.month,
      last.day - SleepConstants.sleepDebtDays + 1,
    ),
    last,
  );
  return PeriodSummary(
    period: period,
    goalMinutes: goalMinutes,
    nights: [for (final n in inPeriod) _insightsNight(n)],
    bed: clockRange([for (final n in inPeriod) _minuteOfDay(n.localStart)]),
    wake: clockRange([for (final n in inPeriod) _minuteOfDay(n.localEnd)]),
    stages: _stageShares(inPeriod),
    debt: DebtSummary(
      period: debtPeriod,
      minutesAsleep: [for (final day in debtPeriod.days) asleep[day]],
      minutes: sleepDebt(asleep, goalMinutes, last),
    ),
    daylight: _daylight(inPeriod),
  );
}

InsightsNight _insightsNight(Night n) => InsightsNight(
  day: n.day,
  score: n.score.total,
  partial: n.score.partial,
  minutesAsleep: n.minutesAsleep,
  bed: _minuteOfDay(n.localStart),
  wake: _minuteOfDay(n.localEnd),
  sun: switch ((n.sunrise, n.sunset)) {
    (final sunrise?, final sunset?) => (
      sunrise: _minuteOfDay(sunrise.add(n.endOffset)),
      sunset: _minuteOfDay(sunset.add(n.endOffset)),
      civilDawn: switch (n.civilDawn) {
        final dawn? => _minuteOfDay(dawn.add(n.endOffset)),
        null => null,
      },
      civilDusk: switch (n.civilDusk) {
        final dusk? => _minuteOfDay(dusk.add(n.endOffset)),
        null => null,
      },
    ),
    _ => null,
  },
);

/// [nights] (counted, oldest first) that kept their day's sun, summed up;
/// null without any.
DaylightSummary? _daylight(List<Night> nights) {
  final withSun = [
    for (final n in nights)
      if ((n.sunrise, n.sunset) case (final sunrise?, final sunset?))
        (night: n, sunrise: sunrise, length: sunset.difference(sunrise)),
  ];
  if (withSun.isEmpty) return null;
  final first = withSun.first;
  final last = withSun.last;
  return DaylightSummary(
    firstDay: first.night.day,
    firstMinutes: first.length.inMinutes,
    lastDay: last.night.day,
    lastMinutes: last.length.inMinutes,
    wakeAfterSunrise: _mean(
      withSun.map((s) => s.night.end.difference(s.sunrise).inMinutes),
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
  return StageShares(
    awakeMinutes: awake,
    lightMinutes: light,
    deepMinutes: deep,
    remMinutes: rem,
    nights: staged,
  );
}

int _minuteOfDay(DateTime local) => local.hour * 60 + local.minute;

double _mean(Iterable<num> values) =>
    values.fold<double>(0, (sum, v) => sum + v) / values.length;
