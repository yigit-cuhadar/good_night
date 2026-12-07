import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'period_summary.dart';

/// The [InsightsSpan] ending [back] whole periods before today, and the one
/// before it, as their nights change and again at each local midnight,
/// when the periods move on a day.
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
    return _atEachMidnight(_nights.watchSince(from)).asyncMap(
      (nights) async => (await _targets.get()).map(
        (targets) => periodInsights(
          nights,
          period: InsightsPeriod.back(span, _today(_now()), back),
          targets: targets,
        ),
      ),
    );
  }

  /// [nights], with its latest list again at each local midnight.
  Stream<List<Night>> _atEachMidnight(Stream<List<Night>> nights) {
    late final StreamController<List<Night>> out;
    StreamSubscription<List<Night>>? subscription;
    Timer? timer;
    List<Night>? latest;
    void arm() {
      final now = _now().toLocal();
      final midnight = DateTime(now.year, now.month, now.day + 1);
      timer = Timer(midnight.difference(now), () {
        if (latest case final nights?) out.add(nights);
        arm();
      });
    }

    out = StreamController(
      onListen: () {
        subscription = nights.listen(
          (list) => out.add(latest = list),
          onError: out.addError,
          onDone: out.close,
        );
        arm();
      },
      onCancel: () async {
        timer?.cancel();
        await subscription?.cancel();
      },
    );
    return out.stream;
  }
}

/// The day of the oldest night Insights counts; null with none.
class WatchFirstInsightsDay {
  const WatchFirstInsightsDay(this._nights);

  final NightRepository _nights;

  Stream<DateTime?> call() => _nights.watchFirstScoredDay();
}

/// The local date of [now] as a UTC midnight, as nights' days are.
DateTime _today(DateTime now) {
  final local = now.toLocal();
  return DateTime.utc(local.year, local.month, local.day);
}
