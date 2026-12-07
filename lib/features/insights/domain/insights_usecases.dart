import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'factors.dart';
import 'period_summary.dart';

/// The summary of a period as its nights change; null while it has too
/// few nights ([summarizePeriod]).
class WatchPeriodSummary {
  WatchPeriodSummary(this._nights, this._targets, {this._now = DateTime.now});

  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  Stream<Result<PeriodSummary?>> call(InsightsPeriod period) {
    final today = _today(_now());
    final debtDay = today.isBefore(period.last) ? today : period.last;
    final debtFrom = DateTime.utc(
      debtDay.year,
      debtDay.month,
      debtDay.day - SleepConstants.sleepDebtDays + 1,
    );
    final from = debtFrom.isBefore(period.first) ? debtFrom : period.first;
    return _nights
        .watchSince(from)
        .asyncMap(
          (nights) async => (await _targets.get()).map(
            (targets) => summarizePeriod(
              nights,
              period: period,
              goalMinutes: targets.goalMinutes,
              today: today,
            ),
          ),
        );
  }
}

/// The factors of the last [InsightsConstants.factorDays] days as the
/// nights change. Tags and activity are given until they are stored.
class WatchFactors {
  WatchFactors(this._nights, {this._now = DateTime.now});

  final NightRepository _nights;
  final DateTime Function() _now;

  Stream<List<FactorResult>> call({
    required Map<DateTime, Set<NightTag>> tags,
    required List<DayActivity> activity,
  }) {
    final today = _today(_now());
    final from = DateTime.utc(
      today.year,
      today.month,
      today.day - InsightsConstants.factorDays + 1,
    );
    return _nights
        .watchSince(from)
        .map(
          (nights) => factorResults(
            nights,
            tags: tags,
            activity: activity,
            today: today,
          ),
        );
  }
}

/// The local date of [now] as a UTC midnight, as nights' days are.
DateTime _today(DateTime now) {
  final local = now.toLocal();
  return DateTime.utc(local.year, local.month, local.day);
}
