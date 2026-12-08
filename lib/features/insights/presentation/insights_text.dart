import '../../../core/widgets/widgets.dart';
import '../../night/domain/night_tag.dart';
import '../../night/presentation/night_tag_text.dart';
import '../domain/factors.dart';
import '../domain/period_summary.dart';

/// "1 – 7 Dec", "8 Nov – 7 Dec", "29 Dec 2026 – 4 Jan 2027".
String periodLabel(InsightsPeriod period) {
  final InsightsPeriod(:first, :last) = period;
  if (first.year != last.year) {
    return '${gnFormatShortDate(first)} ${first.year} – '
        '${gnFormatShortDate(last)} ${last.year}';
  }
  if (first.month == last.month) {
    return '${first.day} – ${gnFormatShortDate(last)}';
  }
  return '${gnFormatShortDate(first)} – ${gnFormatShortDate(last)}';
}

/// "1 night", "7 nights".
String nightsLabel(int count) => '$count ${count == 1 ? 'night' : 'nights'}';

/// "Two more nights", for the 1 to 3 nights the first period still needs.
String nightsToGoTitle(int count) =>
    '${const ['One', 'Two', 'Three'][count - 1]} more '
    '${count == 1 ? 'night' : 'nights'}';

/// "Only 2 nights this week", for a later period with fewer than three;
/// "No nights this week" without any.
String fewNightsTitle(int count, String span) => count == 0
    ? 'No nights this $span'
    : 'Only ${nightsLabel(count)} this $span';

/// A whole-number difference with its sign: "+4", "−3" (a minus sign).
String signed(int difference) =>
    difference < 0 ? '−${-difference}' : '+$difference';

/// "47 min under your 8 h goal", "12 min over your 8 h goal", "exactly your
/// goal".
String goalDistance(int minutesAsleep, int goalMinutes) {
  final goal = gnFormatDuration(Duration(minutes: goalMinutes));
  final off = minutesAsleep - goalMinutes;
  if (off == 0) return 'exactly your goal';
  final distance = gnFormatDuration(Duration(minutes: off.abs()));
  return '$distance ${off < 0 ? 'under' : 'over'} your $goal goal';
}

/// How a spread moved from [before] to [now], whole minutes: "8 min
/// steadier", "5 min less steady", "As steady as before".
String spreadChange(int now, int before) {
  if (now == before) return 'As steady as before';
  final by = gnFormatDuration(Duration(minutes: (now - before).abs()));
  return now < before ? '$by steadier' : '$by less steady';
}

/// How a score's average compares with the previous [span]'s: "+4 against
/// the week before", "Same as the month before".
String scoreChange(int now, int before, String span) => now == before
    ? 'Same as the $span before'
    : '${signed(now - before)} against the $span before';

/// "Alcohol", "Workout", as a factor's row reads.
String factorName(Factor factor) => switch (factor) {
  TagFactor(:final tag) => tagLabel(tag),
  ActivityFactor.activeDay => 'Active day',
  ActivityFactor.workout => 'Workout',
  ActivityFactor.lateWorkout => 'Late workout',
};

/// "with alcohol", "after a workout": the nights a factor went with.
String _factorNights(Factor factor) => switch (factor) {
  TagFactor(tag: NightTag.caffeineLate) => 'with late caffeine',
  TagFactor(tag: NightTag.alcohol) => 'with alcohol',
  TagFactor(tag: NightTag.lateMeal) => 'with a late meal',
  TagFactor(tag: NightTag.exercise) => 'with exercise',
  TagFactor(tag: NightTag.stress) => 'with stress',
  TagFactor(tag: NightTag.screenInBed) => 'with a screen in bed',
  TagFactor(tag: NightTag.nap) => 'after a nap',
  TagFactor(tag: NightTag.unwell) => 'when you felt unwell',
  ActivityFactor.activeDay => 'after an active day',
  ActivityFactor.workout => 'after a workout',
  ActivityFactor.lateWorkout => 'after a late workout',
};

/// What happened on a factor's nights, never a cause: "On the 9 nights
/// with alcohol, your score was 11 lower and you slept 34 min less." An
/// activity factor first names [healthSource].
String factorSentence(FactorResult result, {required String healthSource}) {
  final score = result.scoreDifference.round();
  final minutes = result.minutesAsleepDifference.round();
  final scorePart = score == 0
      ? 'your score was the same'
      : 'your score was ${score.abs()} ${score < 0 ? 'lower' : 'higher'}';
  final sleptPart = minutes == 0
      ? 'you slept as long'
      : 'you slept ${gnFormatDuration(Duration(minutes: minutes.abs()))} '
            '${minutes < 0 ? 'less' : 'more'}';
  return [
    if (result.factor is ActivityFactor) 'From $healthSource.',
    'On the ${nightsLabel(result.nightsWith)} '
        '${_factorNights(result.factor)}, $scorePart and $sleptPart.',
  ].join(' ');
}

/// "4 of 5 nights with", "1 of 5 nights without": the side a factor is
/// still short on.
String factorProgress(FactorProgress progress) {
  final (:withIt, :nights) = progress.missing;
  return '$nights of ${InsightsConstants.factorNights} nights '
      '${withIt ? 'with' : 'without'}';
}

/// "Late meal, stress and 3 more tags are still gathering nights.", for
/// the tags not ready; null for none.
String? gatheringLine(List<NightTag> tags) {
  if (tags.isEmpty) return null;
  final names = [
    for (final (i, tag) in tags.take(2).indexed)
      i == 0 ? tagLabel(tag) : tagLabel(tag).toLowerCase(),
  ];
  final more = tags.length - names.length;
  final subject = switch (more) {
    0 => names.join(' and '),
    _ => '${names.join(', ')} and $more more ${more == 1 ? 'tag' : 'tags'}',
  };
  return '$subject ${tags.length == 1 ? 'is' : 'are'} still gathering nights.';
}

/// Where waking fell against sunrise, to the nearest 5 minutes: "You wake
/// about 45 min before sunrise.", "You wake around sunrise."
String wakeAgainstSunrise(double minutesAfter) {
  final rounded = (minutesAfter / 5).round() * 5;
  if (rounded == 0) return 'You wake around sunrise.';
  final by = gnFormatDuration(Duration(minutes: rounded.abs()));
  return 'You wake about $by ${rounded < 0 ? 'before' : 'after'} sunrise.';
}

/// How the newest day's length compares with the oldest's: "Days are 47
/// min shorter than on 6 November."; null when they are the same day.
String? dayLengthChange(DaylightSummary daylight) {
  final DaylightSummary(:firstDay, :lastDay) = daylight;
  if (firstDay == lastDay) return null;
  final on = firstDay.year == lastDay.year
      ? gnFormatDate(firstDay)
      : '${gnFormatDate(firstDay)} ${firstDay.year}';
  final change = daylight.lastMinutes - daylight.firstMinutes;
  if (change == 0) return 'Days are as long as on $on.';
  final by = gnFormatDuration(Duration(minutes: change.abs()));
  return 'Days are $by ${change < 0 ? 'shorter' : 'longer'} than on $on.';
}
