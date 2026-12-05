import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import 'night.dart';
import 'night_repository.dart';
import 'sleep_targets_repository.dart';

/// Bed and wake as the device's local times (not UTC), so their UTC
/// offsets, daylight saving included, come from the device's time zone.
typedef ManualNightTimes = ({DateTime bed, DateTime wake});

/// New times for the night of [day] ([Night.day]).
typedef ManualNightEdit = ({DateTime day, DateTime bed, DateTime wake});

/// Why a manual night was refused, carried as a [ValidationFailure]'s
/// message.
enum NightInvalid {
  wakeNotAfterBed,
  tooLong,
  inFuture,
  dayTaken,
  notManual;

  /// The reason behind [failure], or null for any other failure.
  static NightInvalid? of(Failure failure) =>
      failure is ValidationFailure ? values.asNameMap()[failure.message] : null;

  ValidationFailure get failure => ValidationFailure(name);
}

abstract class _ManualNightUseCase {
  _ManualNightUseCase(this._nights, this._targets, this._now);

  static const maxLength = Duration(hours: 16);

  final NightRepository _nights;
  final SleepTargetsRepository _targets;
  final DateTime Function() _now;

  Future<Result<Night>> _build(
    ManualNightTimes times, {
    required bool edited,
  }) async {
    final start = times.bed.toUtc();
    final end = times.wake.toUtc();
    final length = end.difference(start);
    if (length <= Duration.zero) {
      return Err(NightInvalid.wakeNotAfterBed.failure);
    }
    if (length > maxLength) return Err(NightInvalid.tooLong.failure);
    if (end.isAfter(_now().toUtc())) return Err(NightInvalid.inFuture.failure);
    final targets = await _targets.get();
    return targets.map(
      (targets) => Night(
        day: DateTime.utc(times.wake.year, times.wake.month, times.wake.day),
        start: start,
        startOffset: times.bed.timeZoneOffset,
        end: end,
        endOffset: times.wake.timeZoneOffset,
        source: NightSource.manual,
        minutesAsleep: length.inMinutes,
        score: scoreManualNight(times.bed, times.wake, targets),
        scoreVersion: SleepConstants.scoreVersion,
        edited: edited,
        updatedAt: _now().toUtc(),
      ),
    );
  }

  /// Ok(null) when [day] is free, [NightInvalid.dayTaken] when it holds a
  /// night.
  Future<Result<void>> _checkFree(DateTime day) async =>
      switch (await _nights.get(day)) {
        Ok() => Err(NightInvalid.dayTaken.failure),
        Err(failure: NotFoundFailure()) => const Ok(null),
        Err(:final failure) => Err(failure),
      };
}

/// Adds a night known only by its bed and wake times, on the day of the
/// wake.
class AddManualNight extends _ManualNightUseCase
    implements UseCase<Night, ManualNightTimes> {
  AddManualNight(
    NightRepository nights,
    SleepTargetsRepository targets, {
    DateTime Function() now = DateTime.now,
  }) : super(nights, targets, now);

  @override
  Future<Result<Night>> call(ManualNightTimes params) async {
    final built = await _build(params, edited: false);
    if (built case Err(:final failure)) return Err(failure);
    final night = built.valueOrNull!;
    if (await _checkFree(night.day) case Err(:final failure)) {
      return Err(failure);
    }
    return (await _nights.save(night)).map((_) => night);
  }
}

/// Gives a manual night new times. A wake on another, free day moves the
/// night there and leaves a tombstone on the old day.
class EditManualNight extends _ManualNightUseCase
    implements UseCase<Night, ManualNightEdit> {
  EditManualNight(
    NightRepository nights,
    SleepTargetsRepository targets, {
    DateTime Function() now = DateTime.now,
  }) : super(nights, targets, now);

  @override
  Future<Result<Night>> call(ManualNightEdit params) async {
    final existing = await _nights.get(params.day);
    if (existing case Err(:final failure)) return Err(failure);
    if (existing.valueOrNull!.source != NightSource.manual) {
      return Err(NightInvalid.notManual.failure);
    }
    final built = await _build((
      bed: params.bed,
      wake: params.wake,
    ), edited: true);
    if (built case Err(:final failure)) return Err(failure);
    final night = built.valueOrNull!;
    if (night.day == params.day) {
      return (await _nights.save(night)).map((_) => night);
    }
    if (await _checkFree(night.day) case Err(:final failure)) {
      return Err(failure);
    }
    return (await _nights.replace(params.day, night)).map((_) => night);
  }
}

/// Deletes the night of a day ([Night.day]), leaving a tombstone.
class DeleteNight implements UseCase<void, DateTime> {
  const DeleteNight(this._nights);
  final NightRepository _nights;

  @override
  Future<Result<void>> call(DateTime params) => _nights.delete(params);
}

class WatchMonth {
  const WatchMonth(this._nights);
  final NightRepository _nights;

  Stream<List<Night>> call(int year, int month) =>
      _nights.watchMonth(year, month);
}

class WatchMonths {
  const WatchMonths(this._nights);
  final NightRepository _nights;

  Stream<List<NightMonth>> call() => _nights.watchMonthsWithNights();
}
