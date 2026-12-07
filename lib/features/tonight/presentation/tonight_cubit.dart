import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../tracked_night/domain/tracked_night_usecases.dart';

class TonightState extends Equatable {
  TonightState({
    this.targets = defaultTargets,
    int? bedTime,
    this.nights = const [],
  }) : bedTime = bedTime ?? defaultTargetBedTime;

  final UserTargets targets;

  /// The target bed time ([targetBedTime]), minutes after midnight.
  final int bedTime;

  /// Yesterday's and today's nights, newest first.
  final List<Night> nights;

  TonightState copyWith({
    UserTargets? targets,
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

/// What Tonight needs: the sleep targets and the target bed time, both
/// followed as they or Settings' window change, and the last two days'
/// nights.
class TonightCubit extends Cubit<TonightState> {
  TonightCubit(
    this._watchTargets,
    this._watchBedTime,
    this._watchNights, {
    this._now = DateTime.now,
  }) : super(TonightState());

  final WatchSleepTargets _watchTargets;
  final WatchTargetBedTime _watchBedTime;
  final WatchNightsSince _watchNights;
  final DateTime Function() _now;
  StreamSubscription<List<Night>>? _nights;
  StreamSubscription<int>? _bedTime;
  StreamSubscription<UserTargets>? _targets;

  Future<void> start() async {
    final now = _now();
    // A failed read keeps the default targets.
    _targets ??= _watchTargets().listen(
      (targets) => emit(state.copyWith(targets: targets)),
      onError: (Object _) {},
    );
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
  }

  @override
  Future<void> close() async {
    await _nights?.cancel();
    await _bedTime?.cancel();
    await _targets?.cancel();
    return super.close();
  }
}
