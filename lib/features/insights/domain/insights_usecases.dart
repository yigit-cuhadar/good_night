import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'period_summary.dart';

/// The [InsightsSpan] ending [back] whole periods before today, and the one
/// before it, as their nights change. The period follows the clock past
/// midnight.
class WatchInsights {
  WatchInsights(this._nights, this._targets, {this._now = DateTime.now});

  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  Stream<Result<PeriodInsights>> call(InsightsSpan span, {int back = 0}) {
    final period = InsightsPeriod.back(span, _today(_now()), back);
    final previous = period.previous;
    final debtFrom = DateTime.utc(
      previous.last.year,
      previous.last.month,
      previous.last.day - SleepConstants.sleepDebtDays + 1,
    );
    // A later day moves the periods on, so it only needs nights from [from]
    // on.
    final from = debtFrom.isBefore(previous.first) ? debtFrom : previous.first;
    return _nights
        .watchSince(from)
        .asyncMap(
          (nights) async => (await _targets.get()).map(
            (targets) => periodInsights(
              nights,
              period: InsightsPeriod.back(span, _today(_now()), back),
              targets: targets,
            ),
          ),
        );
  }
}

/// The local date of [now] as a UTC midnight, as nights' days are.
DateTime _today(DateTime now) {
  final local = now.toLocal();
  return DateTime.utc(local.year, local.month, local.day);
}
