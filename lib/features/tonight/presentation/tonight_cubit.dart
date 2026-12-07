import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../tracked_night/domain/tracked_night_usecases.dart';

class TonightState extends Equatable {
  TonightState({
    this.targets = defaultSleepTargets,
    int? bedTime,
    this.nights = const [],
  }) : bedTime = bedTime ?? defaultTargetBedTime;

  final SleepTargets targets;

  /// The target bed time ([targetBedTime]), minutes after midnight.
  final int bedTime;

  /// Yesterday's and today's nights, newest first.
  final List<Night> nights;

  TonightState copyWith({
    SleepTargets? targets,
    int? bedTime,
    List<Night>? nights,
  }) => TonightState(
    targets: targets ?? this.targets,
    bedTime: bedTime ?? this.bedTime,
    nights: nights ?? this.nights,
  );

  @override
  List<Object?> get props => [targets, bedTime, nights];
}

/// What Tonight needs: the sleep targets, the target bed time as Settings'
/// window moves it, and the last two days' nights.
class TonightCubit extends Cubit<TonightState> {
  TonightCubit(
    this._getTargets,
    this._watchBedTime,
    this._watchNights, {
    this._now = DateTime.now,
  }) : super(TonightState());

  final GetSleepTargets _getTargets;
  final WatchTargetBedTime _watchBedTime;
  final WatchNightsSince _watchNights;
  final DateTime Function() _now;
  StreamSubscription<List<Night>>? _nights;
  StreamSubscription<int>? _bedTime;

  Future<void> start() async {
    final now = _now();
    // A failed read keeps the default bed time.
    _bedTime ??= _watchBedTime().listen(
      (bed) => emit(state.copyWith(bedTime: bed)),
      onError: (Object _) {},
    );
    await _nights?.cancel();
    // A failed read leaves Tonight on its plan without last night.
    _nights = _watchNights(DateTime.utc(now.year, now.month, now.day - 1))
        .listen(
          (nights) => emit(state.copyWith(nights: nights)),
          onError: (Object _) {},
        );
    final targets = await _getTargets();
    if (targets case Ok(:final value) when !isClosed) {
      emit(state.copyWith(targets: value));
    }
  }

  @override
  Future<void> close() async {
    await _nights?.cancel();
    await _bedTime?.cancel();
    return super.close();
  }
}
