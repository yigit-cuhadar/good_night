import 'package:forge_core/forge_core.dart';

import '../../health/domain/day_activity.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_tag.dart';
import 'period_summary.dart';

/// Something that may go with a night: a tag the user sets or a factor
/// read from the day's activity.
sealed class Factor {}

/// What the user says about a night ([Night.tags]).
final class TagFactor extends Equatable implements Factor {
  const TagFactor(this.tag);

  final NightTag tag;

  @override
  List<Object?> get props => [tag];
}

/// What the health store says about the day before a night.
enum ActivityFactor implements Factor {
  /// At least [InsightsConstants.activeDaySteps] steps.
  activeDay,
  workout,

  /// A workout that ended within [InsightsConstants.lateWorkout] of bed.
  lateWorkout,
}

/// How many counted nights went with [factor] and how many without it.
class FactorProgress extends Equatable {
  const FactorProgress({
    required this.factor,
    required this.nightsWith,
    required this.nightsWithout,
  });

  final Factor factor;
  final int nightsWith;
  final int nightsWithout;

  /// Whether it has enough nights both ways to be compared.
  bool get ready =>
      nightsWith >= InsightsConstants.factorNights &&
      nightsWithout >= InsightsConstants.factorNights;

  /// The side still short of [InsightsConstants.factorNights] nights,
  /// nights with it first: whether it is the nights with, and their count.
  ({bool withIt, int nights}) get missing =>
      nightsWith < InsightsConstants.factorNights
      ? (withIt: true, nights: nightsWith)
      : (withIt: false, nights: nightsWithout);

  @override
  List<Object?> get props => [factor, nightsWith, nightsWithout];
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

/// The factors of the last [InsightsConstants.factorDays] days.
class FactorsSummary extends Equatable {
  const FactorsSummary({
    required this.ready,
    required this.gathering,
    required this.gatheringTags,
  });

  /// The factors with enough nights both ways, the largest score
  /// difference first.
  final List<FactorResult> ready;

  /// The factors short of nights with at least one night with them, the
  /// nearest to ready first.
  final List<FactorProgress> gathering;

  /// Every tag not ready, with or without nights, in its order.
  final List<NightTag> gatheringTags;

  @override
  List<Object?> get props => [ready, gathering, gatheringTags];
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

/// The factors among the counted nights of the
/// [InsightsConstants.factorDays] days ending [today] (a UTC midnight).
/// A night with no [activity] for the day before it counts neither with
/// nor without an activity factor. The factors of the [picked] tags come
/// first in each list, then the rest; the tags in [NightTag]'s order,
/// then the activity factors.
FactorsSummary factorsSummary(
  List<Night> nights, {
  required List<DayActivity> activity,
  required DateTime today,
  required Set<NightTag> picked,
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
      factors: {
        for (final t in n.tags) TagFactor(t),
        if (a != null) ...activityFactors(n, a),
      },
    ));
  }
  final ready = <FactorResult>[];
  final gathering = <FactorProgress>[];
  final gatheringTags = <NightTag>[];
  for (final factor in <Factor>[
    for (final t in tagOrder(picked)) TagFactor(t),
    ...ActivityFactor.values,
  ]) {
    final eligible = marked.where((m) => factor is TagFactor || m.hasActivity);
    final withIt = [
      for (final m in eligible)
        if (m.factors.contains(factor)) m.night,
    ];
    final without = [
      for (final m in eligible)
        if (!m.factors.contains(factor)) m.night,
    ];
    final progress = FactorProgress(
      factor: factor,
      nightsWith: withIt.length,
      nightsWithout: without.length,
    );
    if (!progress.ready) {
      if (factor case TagFactor(:final tag)) gatheringTags.add(tag);
      if (withIt.isNotEmpty) gathering.add(progress);
      continue;
    }
    ready.add(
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
  bool isPicked(Factor f) => f is TagFactor && picked.contains(f.tag);
  // The picked first, then by size; in order where they tie.
  List<T> sorted<T>(
    List<T> list,
    Factor Function(T) factor,
    num Function(T) size,
  ) {
    final at = {for (final (i, item) in list.indexed) item: i};
    return [...list]..sort((a, b) {
      final p = (isPicked(factor(a)) ? 0 : 1) - (isPicked(factor(b)) ? 0 : 1);
      if (p != 0) return p;
      final s = size(b).compareTo(size(a));
      return s != 0 ? s : at[a]!.compareTo(at[b]!);
    });
  }

  return FactorsSummary(
    ready: sorted(ready, (r) => r.factor, (r) => r.scoreDifference.abs()),
    gathering: sorted(gathering, (g) => g.factor, (g) => g.missing.nights),
    gatheringTags: gatheringTags,
  );
}

double _mean(List<Night> nights, int Function(Night) value) =>
    nights.fold(0, (sum, n) => sum + value(n)) / nights.length;
