import '../../../core/widgets/widgets.dart';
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

/// "Two more nights", for the 1 to 3 nights a period still needs.
String nightsToGoTitle(int count) =>
    '${const ['One', 'Two', 'Three'][count - 1]} more '
    '${count == 1 ? 'night' : 'nights'}';

/// A whole-number difference with its sign: "+4", "−3" (a minus sign).
String signed(int difference) =>
    difference < 0 ? '−${-difference}' : '+$difference';

/// "47 min under your 8 h goal", "12 min over your 8 h goal".
String goalDistance(int minutesAsleep, int goalMinutes) {
  final goal = gnFormatDuration(Duration(minutes: goalMinutes));
  final off = minutesAsleep - goalMinutes;
  if (off == 0) return 'Right on your $goal goal';
  final distance = gnFormatDuration(Duration(minutes: off.abs()));
  return '$distance ${off < 0 ? 'under' : 'over'} your $goal goal';
}

/// How a spread moved from [before] to [now], whole minutes: "8 min
/// steadier", "5 min less steady"; null when it held.
String? spreadChange(int now, int before) {
  if (now == before) return null;
  final by = gnFormatDuration(Duration(minutes: (now - before).abs()));
  return now < before ? '$by steadier' : '$by less steady';
}
