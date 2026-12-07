import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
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
    // The day moves on while the stream is open; a later debt day only
    // needs nights from [from] on.
    return _nights
        .watchSince(from)
        .asyncMap(
          (nights) async => (await _targets.get()).map(
            (targets) => summarizePeriod(
              nights,
              period: period,
              goalMinutes: targets.goalMinutes,
              today: _today(_now()),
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
