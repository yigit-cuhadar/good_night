import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import 'period_summary.dart';

/// Something that may go with a night: a tag the user sets or a factor
/// read from the day's activity.
sealed class Factor {}

/// What the user says about a night.
enum NightTag implements Factor {
  caffeineLate,
  alcohol,
  lateMeal,
  exercise,
  stress,
  screenInBed,
  nap,
  unwell,
}

/// What the health store says about the day before a night.
enum ActivityFactor implements Factor {
  /// At least [InsightsConstants.activeDaySteps] steps.
  activeDay,
  workout,

  /// A workout that ended within [InsightsConstants.lateWorkout] of bed.
  lateWorkout,
}

class Workout extends Equatable {
  const Workout({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  @override
  List<Object?> get props => [start, end];
}

/// The steps and workouts of one local [day] (a UTC midnight). It is the
/// day before the night that wakes on the next day.
class DayActivity extends Equatable {
  const DayActivity({
    required this.day,
    required this.steps,
    this.workouts = const [],
  });

  final DateTime day;
  final int steps;
  final List<Workout> workouts;

  @override
  List<Object?> get props => [day, steps, workouts];
}

/// How the counted nights with [factor] differ from those without it:
/// their mean score and mean minutes asleep, with minus without.
class FactorResult extends Equatable {
  const FactorResult({
    required this.factor,
    required this.nightsWith,
    required this.nightsWithout,
    required this.scoreDifference,
    required this.minutesAsleepDifference,
  });

  final Factor factor;
  final int nightsWith;
  final int nightsWithout;
  final double scoreDifference;
  final double minutesAsleepDifference;

  @override
  List<Object?> get props => [
    factor,
    nightsWith,
    nightsWithout,
    scoreDifference,
    minutesAsleepDifference,
  ];
}

/// The activity factors of [night], given the [activity] of the day before
/// it.
Set<ActivityFactor> activityFactors(Night night, DayActivity activity) => {
  if (activity.steps >= InsightsConstants.activeDaySteps)
    ActivityFactor.activeDay,
  if (activity.workouts.isNotEmpty) ActivityFactor.workout,
  if (activity.workouts.any(
    (w) =>
        w.start.isBefore(night.start) &&
        w.end.isAfter(night.start.subtract(InsightsConstants.lateWorkout)),
  ))
    ActivityFactor.lateWorkout,
};

/// The factors with enough counted nights both ways among the
/// [InsightsConstants.factorDays] days ending [today] (a UTC midnight),
/// tags first, each in its declared order. A night missing from [tags] has
/// none. A night with no [activity] for the day before it counts neither
/// with nor without an activity factor.
List<FactorResult> factorResults(
  List<Night> nights, {
  required Map<DateTime, Set<NightTag>> tags,
  required List<DayActivity> activity,
  required DateTime today,
}) {
  final from = DateTime.utc(
    today.year,
    today.month,
    today.day - InsightsConstants.factorDays + 1,
  );
  final counted = [
    for (final n in nights)
      if (countsInInsights(n) && !n.day.isBefore(from) && !n.day.isAfter(today))
        n,
  ];
  final activityByDay = {for (final a in activity) a.day: a};
  final marked = <({Night night, bool hasActivity, Set<Factor> factors})>[];
  for (final n in counted) {
    final a =
        activityByDay[DateTime.utc(n.day.year, n.day.month, n.day.day - 1)];
    marked.add((
      night: n,
      hasActivity: a != null,
      factors: {...?tags[n.day], if (a != null) ...activityFactors(n, a)},
    ));
  }
  final results = <FactorResult>[];
  for (final factor in <Factor>[...NightTag.values, ...ActivityFactor.values]) {
    final eligible = marked.where((m) => factor is NightTag || m.hasActivity);
    final withIt = [
      for (final m in eligible)
        if (m.factors.contains(factor)) m.night,
    ];
    final without = [
      for (final m in eligible)
        if (!m.factors.contains(factor)) m.night,
    ];
    if (withIt.length < InsightsConstants.factorNights ||
        without.length < InsightsConstants.factorNights) {
      continue;
    }
    results.add(
      FactorResult(
        factor: factor,
        nightsWith: withIt.length,
        nightsWithout: without.length,
        scoreDifference:
            _mean(withIt, (n) => n.score.total) -
            _mean(without, (n) => n.score.total),
        minutesAsleepDifference:
            _mean(withIt, (n) => n.minutesAsleep) -
            _mean(without, (n) => n.minutesAsleep),
      ),
    );
  }
  return results;
}

double _mean(List<Night> nights, int Function(Night) value) =>
    nights.fold(0, (sum, n) => sum + value(n)) / nights.length;
