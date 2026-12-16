import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../sounds/domain/sound_usecases.dart';

/// One month of the Journal: its nights, newest first, and their averages.
class JournalMonth extends Equatable {
  const JournalMonth({
    required this.year,
    required this.month,
    required this.nights,
  });

  final int year;
  final int month;

  /// Never empty.
  final List<Night> nights;

  /// Over the scored nights; null when none is.
  int? get averageScore {
    final scored = [
      for (final n in nights)
        if (n.scored) n.score.total,
    ];
    if (scored.isEmpty) return null;
    return (scored.fold(0, (sum, s) => sum + s) / scored.length).round();
  }

  Duration get averageLength => Duration(
    minutes: (nights.fold(0, (sum, n) => sum + n.minutesAsleep) / nights.length)
        .round(),
  );

  @override
  List<Object?> get props => [year, month, nights];
}

enum JournalStatus { loading, ready, failed }

class JournalState extends Equatable {
  const JournalState({
    required this.status,
    this.months = const [],
    this.failedDeletes = 0,
  });

  final JournalStatus status;

  /// Newest first.
  final List<JournalMonth> months;

  /// Counts deletes that failed; each new one is told once.
  final int failedDeletes;

  @override
  List<Object?> get props => [status, months, failedDeletes];
}

/// Every night on the device as months, newest first: it follows the months
/// that hold nights and each month's nights.
class JournalCubit extends Cubit<JournalState> {
  JournalCubit(
    this._watchMonths,
    this._watchMonth,
    this._deleteNight,
    this._analytics,
  ) : super(const JournalState(status: JournalStatus.loading));

  final WatchMonths _watchMonths;
  final WatchMonth _watchMonth;
  final DeleteNightAndSounds _deleteNight;
  final Analytics _analytics;

  StreamSubscription<List<NightMonth>>? _monthsSubscription;
  final _monthSubscriptions = <NightMonth, StreamSubscription<List<Night>>>{};
  final _nights = <NightMonth, List<Night>>{};
  var _order = const <NightMonth>[];

  /// Starts following the nights, or starts again after a failure.
  Future<void> start() async {
    await _cancel();
    _order = const [];
    _nights.clear();
    emit(const JournalState(status: JournalStatus.loading));
    _monthsSubscription = _watchMonths().listen(_onMonths, onError: _failed);
  }

  Future<void> delete(Night night) async {
    final result = await _deleteNight(night.day);
    if (result.isOk) {
      unawaited(_analytics.nightDelete(night.source, NightDeleteWhere.journal));
    }
    if (result.isOk || isClosed) return;
    emit(
      JournalState(
        status: state.status,
        months: state.months,
        failedDeletes: state.failedDeletes + 1,
      ),
    );
  }

  void _onMonths(List<NightMonth> months) {
    _order = months;
    for (final gone in [
      for (final month in _monthSubscriptions.keys)
        if (!months.contains(month)) month,
    ]) {
      unawaited(_monthSubscriptions.remove(gone)!.cancel());
      _nights.remove(gone);
    }
    for (final month in months) {
      _monthSubscriptions[month] ??= _watchMonth(month.year, month.month)
          .listen((nights) {
            _nights[month] = nights;
            _publish();
          }, onError: _failed);
    }
    _publish();
  }

  /// Waits until every month has its nights, so a new month never shows
  /// half loaded.
  void _publish() {
    if (state.status == JournalStatus.failed) return;
    if (_order.any((month) => !_nights.containsKey(month))) return;
    emit(
      JournalState(
        status: JournalStatus.ready,
        failedDeletes: state.failedDeletes,
        months: [
          for (final month in _order)
            if (_nights[month]!.isNotEmpty)
              JournalMonth(
                year: month.year,
                month: month.month,
                nights: _nights[month]!,
              ),
        ],
      ),
    );
  }

  /// Stops following the store: the failure stays until [start] again.
  void _failed(Object error) {
    unawaited(_cancel());
    emit(const JournalState(status: JournalStatus.failed));
  }

  Future<void> _cancel() async {
    final subscriptions = [?_monthsSubscription, ..._monthSubscriptions.values];
    _monthsSubscription = null;
    _monthSubscriptions.clear();
    for (final subscription in subscriptions) {
      await subscription.cancel();
    }
  }

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
