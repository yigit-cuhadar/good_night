import 'dart:async';

import 'package:forge_core/forge_core.dart';

import '../../health/domain/day_activity.dart';
import '../../health/domain/health_usecases.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/night_usecases.dart';
import 'factors.dart';
import 'insights_usecases.dart';
import 'period_summary.dart';

/// The factors of the last [InsightsConstants.factorDays] days, again as
/// the nights change and when the local day does. The day's activity and
/// onboarding's picked tags are read once, when it is listened to; without
/// them it goes on with none.
class WatchFactors {
  WatchFactors(
    this._nights,
    this._activity,
    this._pickedTags, {
    this._now = DateTime.now,
    this._checkEvery = const Duration(minutes: 1),
  });

  final NightRepository _nights;
  final ReadDayActivity _activity;
  final GetPickedTags _pickedTags;
  final DateTime Function() _now;
  final Duration _checkEvery;

  Stream<FactorsSummary> call() {
    final today = _today(_now());
    final from = DateTime.utc(
      today.year,
      today.month,
      today.day - InsightsConstants.factorDays + 1,
    );
    late final StreamController<FactorsSummary> out;
    StreamSubscription<List<Night>>? subscription;
    out = StreamController(
      onListen: () async {
        final picked = (await _pickedTags()).valueOrNull ?? const {};
        // The day before the first night's.
        final activity = await _activity((
          first: from.subtract(const Duration(days: 1)),
          last: today,
        ));
        if (activity case Err(:final failure)) {
          Log.d('insights', 'Activity not read: ${failure.message}');
        }
        if (out.isClosed) return;
        subscription =
            onEachDay(
              _nights.watchSince(from),
              clock: _now,
              checkEvery: _checkEvery,
            ).listen(
              (nights) => out.add(
                factorsSummary(
                  nights,
                  activity: activity.valueOrNull ?? const <DayActivity>[],
                  today: _today(_now()),
                  picked: picked,
                ),
              ),
              onError: out.addError,
            );
      },
      onCancel: () => subscription?.cancel(),
    );
    return out.stream;
  }
}

DateTime _today(DateTime now) {
  final local = now.toLocal();
  return DateTime.utc(local.year, local.month, local.day);
}
