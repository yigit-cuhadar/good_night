import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets_repository.dart';
import '../../tracked_night/domain/tracked_night_usecases.dart';

class TonightState extends Equatable {
  const TonightState({
    this.targets = defaultSleepTargets,
    this.nights = const [],
  });

  final SleepTargets targets;

  /// Yesterday's and today's nights, newest first.
  final List<Night> nights;

  @override
  List<Object?> get props => [targets, nights];
}

/// What Tonight needs: the sleep targets and the last two days' nights.
class TonightCubit extends Cubit<TonightState> {
  TonightCubit(this._getTargets, this._watchNights, {this._now = DateTime.now})
    : super(const TonightState());

  final GetSleepTargets _getTargets;
  final WatchNightsSince _watchNights;
  final DateTime Function() _now;
  StreamSubscription<List<Night>>? _subscription;

  Future<void> start() async {
    final now = _now();
    await _subscription?.cancel();
    // A failed read leaves Tonight on its plan without last night.
    _subscription = _watchNights(DateTime.utc(now.year, now.month, now.day - 1))
        .listen(
          (nights) =>
              emit(TonightState(targets: state.targets, nights: nights)),
          onError: (Object _) {},
        );
    final targets = await _getTargets();
    if (targets case Ok(:final value) when !isClosed) {
      emit(TonightState(targets: value, nights: state.nights));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
