import 'package:forge_core/forge_core.dart';

import '../../insights/domain/period_summary.dart';
import '../../night/domain/night.dart';

/// The usual night the health store's recent nights give, for onboarding's
/// Your sleep so far. Minutes are after local midnight.
class HealthAverages extends Equatable {
  const HealthAverages({
    required this.bedMinute,
    required this.wakeMinute,
    required this.sourceName,
    required this.watchFound,
    required this.recent,
    required this.nights,
    required this.asleepMinutes,
  });

  /// The circular means of the nights' bed and wake times, to the nearest
  /// five minutes, as the time wheels offer them.
  final int bedMinute;
  final int wakeMinute;

  /// What measured the newest night; null when the store named nothing.
  final String? sourceName;

  /// A night has stages, which only a watch or band records.
  final bool watchFound;

  /// The bed and wake of each of the last [chartDays] wake days, oldest
  /// first, null for a day without a night.
  final List<({int bed, int wake})?> recent;

  /// The nights averaged, one a wake day.
  final int nights;

  /// Their mean time asleep, to the minute.
  final int asleepMinutes;

  /// Wake days averaged, today included: as many as the import reads
  /// (`ImportHealthNights.days`).
  static const days = 30;
  static const chartDays = 14;

  @override
  List<Object?> get props => [
    bedMinute,
    wakeMinute,
    sourceName,
    watchFound,
    recent,
    nights,
    asleepMinutes,
  ];
}

/// The averages of the health store's nights in [nights] that wake within
/// [HealthAverages.days] of [today] (a UTC midnight) and count as Insights
/// counts them; null with fewer than a period of Insights needs
/// ([InsightsConstants.periodNights]).
HealthAverages? healthAverages(List<Night> nights, DateTime today) {
  final first = DateTime.utc(
    today.year,
    today.month,
    today.day - HealthAverages.days + 1,
  );
  final counted = {
    for (final n in nights)
      if ((n.source == NightSource.health || n.source == NightSource.merged) &&
          countsInInsights(n) &&
          !n.day.isBefore(first) &&
          !n.day.isAfter(today))
        n.day: n,
  };
  if (counted.length < InsightsConstants.periodNights) return null;
  int minute(DateTime local) => local.hour * 60 + local.minute;
  int wheel(int minute) => (minute + 2) ~/ 5 * 5 % (24 * 60);
  final newest = counted.values.reduce((a, b) => a.day.isAfter(b.day) ? a : b);
  return HealthAverages(
    bedMinute: wheel(
      clockRange([for (final n in counted.values) minute(n.localStart)])
          .typical,
    ),
    wakeMinute: wheel(
      clockRange([for (final n in counted.values) minute(n.localEnd)]).typical,
    ),
    sourceName: newest.sourceName,
    watchFound: counted.values.any(
      (n) =>
          (n.lightMinutes ?? 0) + (n.deepMinutes ?? 0) + (n.remMinutes ?? 0) >
          0,
    ),
    recent: [
      for (var i = HealthAverages.chartDays - 1; i >= 0; i--)
        switch (counted[DateTime.utc(today.year, today.month, today.day - i)]) {
          final n? => (bed: minute(n.localStart), wake: minute(n.localEnd)),
          null => null,
        },
    ],
    nights: counted.length,
    asleepMinutes:
        (counted.values.fold(0, (sum, n) => sum + n.minutesAsleep) /
                counted.length)
            .round(),
  );
}
