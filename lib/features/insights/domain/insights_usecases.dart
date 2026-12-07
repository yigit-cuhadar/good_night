import 'dart:async';

import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/sleep_targets.dart';
import '../../night/domain/sleep_targets_repository.dart';
import 'period_summary.dart';

/// The [InsightsSpan] ending [back] whole periods before today, and the one
/// before it, as their nights or the sleep targets change and again when
/// the local day changes, which moves the periods on. Targets that cannot
/// be read are an [Err].
class WatchInsights {
  WatchInsights(
    this._nights,
    this._targets, {
    this._now = DateTime.now,
    this._checkEvery = const Duration(minutes: 1),
  });

  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  /// How often the day is checked at most. A timer runs on the monotonic
  /// clock, which a device asleep or a new time zone leaves behind the
  /// wall clock, so it never waits for midnight alone.
  final Duration _checkEvery;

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
    final nightLists = onEachDay(
      _nights.watchSince(from),
      clock: _now,
      checkEvery: _checkEvery,
    );
    List<Night>? nights;
    UserTargets? targets;
    final subscriptions = <StreamSubscription<void>>[];
    late final StreamController<Result<PeriodInsights>> out;
    void update() {
      if ((nights, targets) case (final nights?, final targets?)) {
        out.add(
          Ok(
            periodInsights(
              nights,
              period: InsightsPeriod.back(span, _today(_now()), back),
              targets: targets,
            ),
          ),
        );
      }
    }

    out = StreamController(
      onListen: () => subscriptions.addAll([
        nightLists.listen((list) {
          nights = list;
          update();
        }, onError: out.addError),
        _targets.watch().listen(
          (watched) {
            targets = watched;
            update();
          },
          onError: (Object error) =>
              out.add(Err(UnknownFailure('targets: $error'))),
        ),
      ]),
      onCancel: () => Future.wait([for (final s in subscriptions) s.cancel()]),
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

/// [nights], with its latest list again whenever the local day has
/// changed since the last list went out, checked at least every
/// [checkEvery]: a timer runs on the monotonic clock, which a device
/// asleep or a new time zone leaves behind the wall [clock].
Stream<List<Night>> onEachDay(
  Stream<List<Night>> nights, {
  required DateTime Function() clock,
  required Duration checkEvery,
}) {
  late final StreamController<List<Night>> out;
  StreamSubscription<List<Night>>? subscription;
  Timer? timer;
  List<Night>? latest;
  DateTime? shownDay;
  void send(List<Night> list) {
    latest = list;
    shownDay = _today(clock());
    out.add(list);
  }

  void arm() {
    final now = clock().toLocal();
    final untilMidnight = DateTime(
      now.year,
      now.month,
      now.day + 1,
    ).difference(now);
    timer = Timer(untilMidnight < checkEvery ? untilMidnight : checkEvery, () {
      if ((latest, shownDay) case (final list?, final day?)
          when _today(clock()) != day) {
        send(list);
      }
      arm();
    });
  }

  out = StreamController(
    onListen: () {
      subscription = nights.listen(
        send,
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

/// The local date of [now] as a UTC midnight, as nights' days are.
DateTime _today(DateTime now) {
  final local = now.toLocal();
  return DateTime.utc(local.year, local.month, local.day);
}
