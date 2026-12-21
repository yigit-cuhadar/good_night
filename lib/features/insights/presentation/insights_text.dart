import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night_tag.dart';
import '../domain/factors.dart';
import '../domain/period_summary.dart';

// Text made here is in the app's language now (`currentLocalizations`), as
// the formatters' is.

/// "1 – 7 Dec", "8 Nov – 7 Dec", "29 Dec 2026 – 4 Jan 2027". Within one
/// month the month is written once, beside the day it stands next to in
/// the language's dates: "14 – 20 Dec", but "12月14日～20日".
String periodLabel(InsightsPeriod period) {
  final l10n = currentLocalizations();
  final InsightsPeriod(:first, :last) = period;
  if (first.year != last.year) {
    return l10n.insightsPeriodAcrossYears(
      gnFormatShortDate(first),
      first.year,
      gnFormatShortDate(last),
      last.year,
    );
  }
  if (first.month == last.month) {
    return gnMonthFirst()
        ? l10n.insightsPeriod(
            gnFormatShortDate(first),
            gnFormatDayOfMonth(last),
          )
        : l10n.insightsPeriodSameMonth(first.day, gnFormatShortDate(last));
  }
  return l10n.insightsPeriod(gnFormatShortDate(first), gnFormatShortDate(last));
}

/// "1 night", "7 nights".
String nightsLabel(int count) => currentLocalizations().insightsNights(count);

/// "Two more nights", for the 1 to 3 nights the first period still needs.
String nightsToGoTitle(int count) =>
    currentLocalizations().insightsNightsToGo(count);

/// "Only 2 nights this week", for a later period with fewer than three;
/// "No nights this week" without any.
String fewNightsTitle(int count, InsightsSpan span) {
  final l10n = currentLocalizations();
  return switch (span) {
    InsightsSpan.week => l10n.insightsFewNightsWeek(count),
    InsightsSpan.month => l10n.insightsFewNightsMonth(count),
  };
}

/// A whole-number difference with its sign: "+4", "−3" (a minus sign).
String signed(int difference) =>
    difference < 0 ? '−${-difference}' : '+$difference';

/// "47 min under your 8 h goal", "12 min over your 8 h goal", "exactly your
/// goal".
String goalDistance(int minutesAsleep, int goalMinutes) {
  final l10n = currentLocalizations();
  final goal = gnFormatDuration(Duration(minutes: goalMinutes));
  final off = minutesAsleep - goalMinutes;
  if (off == 0) return l10n.insightsGoalExact;
  final distance = gnFormatDuration(Duration(minutes: off.abs()));
  return off < 0
      ? l10n.insightsGoalUnder(distance, goal)
      : l10n.insightsGoalOver(distance, goal);
}

/// How a spread moved from [before] to [now], whole minutes: "8 min
/// steadier", "5 min less steady", "As steady as before".
String spreadChange(int now, int before) {
  final l10n = currentLocalizations();
  if (now == before) return l10n.insightsSpreadSame;
  final by = gnFormatDuration(Duration(minutes: (now - before).abs()));
  return now < before
      ? l10n.insightsSpreadSteadier(by)
      : l10n.insightsSpreadLessSteady(by);
}

/// How a score's average compares with the previous [span]'s: "+4 against
/// the week before", "Same as the month before".
String scoreChange(int now, int before, InsightsSpan span) {
  final l10n = currentLocalizations();
  final change = signed(now - before);
  return switch ((span, now == before)) {
    (InsightsSpan.week, true) => l10n.insightsScoreSameWeek,
    (InsightsSpan.month, true) => l10n.insightsScoreSameMonth,
    (InsightsSpan.week, false) => l10n.insightsScoreChangeWeek(change),
    (InsightsSpan.month, false) => l10n.insightsScoreChangeMonth(change),
  };
}

/// "Alcohol", "Workout", as a factor's row reads.
String factorName(Factor factor) {
  final l10n = currentLocalizations();
  return switch (factor) {
    TagFactor(:final tag) => switch (tag) {
      NightTag.caffeineLate => l10n.insightsTagCaffeineLate,
      NightTag.alcohol => l10n.insightsTagAlcohol,
      NightTag.lateMeal => l10n.insightsTagLateMeal,
      NightTag.exercise => l10n.insightsTagExercise,
      NightTag.stress => l10n.insightsTagStress,
      NightTag.screenInBed => l10n.insightsTagScreenInBed,
      NightTag.nap => l10n.insightsTagNap,
      NightTag.unwell => l10n.insightsTagUnwell,
    },
    ActivityFactor.activeDay => l10n.insightsFactorActiveDay,
    ActivityFactor.workout => l10n.insightsFactorWorkout,
    ActivityFactor.lateWorkout => l10n.insightsFactorLateWorkout,
  };
}

/// A tag's name inside a sentence, after another: "stress".
String _tagInSentence(AppLocalizations l10n, NightTag tag) => switch (tag) {
  NightTag.caffeineLate => l10n.insightsTagInSentenceCaffeineLate,
  NightTag.alcohol => l10n.insightsTagInSentenceAlcohol,
  NightTag.lateMeal => l10n.insightsTagInSentenceLateMeal,
  NightTag.exercise => l10n.insightsTagInSentenceExercise,
  NightTag.stress => l10n.insightsTagInSentenceStress,
  NightTag.screenInBed => l10n.insightsTagInSentenceScreenInBed,
  NightTag.nap => l10n.insightsTagInSentenceNap,
  NightTag.unwell => l10n.insightsTagInSentenceUnwell,
};

/// "with alcohol", "after a workout": the nights a factor went with.
String _factorNights(AppLocalizations l10n, Factor factor) => switch (factor) {
  TagFactor(tag: NightTag.caffeineLate) => l10n.insightsNightsWithCaffeineLate,
  TagFactor(tag: NightTag.alcohol) => l10n.insightsNightsWithAlcohol,
  TagFactor(tag: NightTag.lateMeal) => l10n.insightsNightsWithLateMeal,
  TagFactor(tag: NightTag.exercise) => l10n.insightsNightsWithExercise,
  TagFactor(tag: NightTag.stress) => l10n.insightsNightsWithStress,
  TagFactor(tag: NightTag.screenInBed) => l10n.insightsNightsWithScreenInBed,
  TagFactor(tag: NightTag.nap) => l10n.insightsNightsAfterNap,
  TagFactor(tag: NightTag.unwell) => l10n.insightsNightsWhenUnwell,
  ActivityFactor.activeDay => l10n.insightsNightsAfterActiveDay,
  ActivityFactor.workout => l10n.insightsNightsAfterWorkout,
  ActivityFactor.lateWorkout => l10n.insightsNightsAfterLateWorkout,
};

/// What happened on a factor's nights, never a cause: "On the 9 nights
/// with alcohol, your score was 11 lower and you slept 34 min less." An
/// activity factor first names [healthSource].
String factorSentence(FactorResult result, {required String healthSource}) {
  final l10n = currentLocalizations();
  final score = result.scoreDifference.round();
  final minutes = result.minutesAsleepDifference.round();
  final nights = _factorNights(l10n, result.factor);
  final scoreWay = switch (score) {
    < 0 => 'lower',
    > 0 => 'higher',
    _ => 'same',
  };
  final sleptWay = switch (minutes) {
    < 0 => 'less',
    > 0 => 'more',
    _ => 'same',
  };
  final duration = gnFormatDuration(Duration(minutes: minutes.abs()));
  return result.factor is ActivityFactor
      ? l10n.insightsFactorSentenceFromSource(
          result.nightsWith,
          nights,
          scoreWay,
          score.abs(),
          sleptWay,
          duration,
          healthSource,
        )
      : l10n.insightsFactorSentence(
          result.nightsWith,
          nights,
          scoreWay,
          score.abs(),
          sleptWay,
          duration,
        );
}

/// "4 of 5 nights with", "1 of 5 nights without": the side a factor is
/// still short on.
String factorProgress(FactorProgress progress) {
  final l10n = currentLocalizations();
  final (:withIt, :nights) = progress.missing;
  const total = InsightsConstants.factorNights;
  return withIt
      ? l10n.insightsFactorProgressWith(nights, total)
      : l10n.insightsFactorProgressWithout(nights, total);
}

/// "Late meal, stress and 3 more tags are still gathering nights.", for
/// the tags not ready; null for none.
String? gatheringLine(List<NightTag> tags) {
  final l10n = currentLocalizations();
  return switch (tags) {
    [] => null,
    [final first] => l10n.insightsGatheringOne(factorName(TagFactor(first))),
    [final first, final second] => l10n.insightsGatheringTwo(
      factorName(TagFactor(first)),
      _tagInSentence(l10n, second),
    ),
    [final first, final second, ...final rest] => l10n.insightsGatheringMore(
      factorName(TagFactor(first)),
      _tagInSentence(l10n, second),
      rest.length,
    ),
  };
}

/// Where waking fell against sunrise, to the nearest 5 minutes: "You wake
/// about 45 min before sunrise.", "You wake around sunrise."
String wakeAgainstSunrise(double minutesAfter) {
  final l10n = currentLocalizations();
  final rounded = (minutesAfter / 5).round() * 5;
  if (rounded == 0) return l10n.insightsWakeAroundSunrise;
  final by = gnFormatDuration(Duration(minutes: rounded.abs()));
  return rounded < 0
      ? l10n.insightsWakeBeforeSunrise(by)
      : l10n.insightsWakeAfterSunrise(by);
}

/// How the newest day's length compares with the oldest's: "Days are 47
/// min shorter than on 6 November."; null when they are the same day.
String? dayLengthChange(DaylightSummary daylight) {
  final l10n = currentLocalizations();
  final DaylightSummary(:firstDay, :lastDay) = daylight;
  if (firstDay == lastDay) return null;
  final on = firstDay.year == lastDay.year
      ? gnFormatDate(firstDay)
      : l10n.insightsDayInYear(gnFormatDate(firstDay), firstDay.year);
  final change = daylight.lastMinutes - daylight.firstMinutes;
  if (change == 0) return l10n.insightsDaysAsLong(on);
  final by = gnFormatDuration(Duration(minutes: change.abs()));
  return change < 0
      ? l10n.insightsDaysShorter(by, on)
      : l10n.insightsDaysLonger(by, on);
}
