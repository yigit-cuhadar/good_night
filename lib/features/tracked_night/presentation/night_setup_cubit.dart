import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/tracked_night_usecases.dart';

enum NightSetupStatus { ready, starting, started, failed }

class NightSetupState extends Equatable {
  const NightSetupState({
    this.status = NightSetupStatus.ready,
    this.charging = false,
    this.failure,
  });

  final NightSetupStatus status;
  final bool charging;

  /// Why the night did not start, when [status] is failed.
  final Failure? failure;

  NightSetupState copyWith({
    NightSetupStatus? status,
    bool? charging,
    Failure? failure,
  }) => NightSetupState(
    status: status ?? this.status,
    charging: charging ?? this.charging,
    failure: failure,
  );

  @override
  List<Object?> get props => [status, charging, failure];
}

/// Night setup: follows the charger and starts the night.
class NightSetupCubit extends Cubit<NightSetupState> {
  NightSetupCubit(this._watchCharging, this._startNight)
    : super(const NightSetupState());

  final WatchCharging _watchCharging;
  final StartNight _startNight;
  StreamSubscription<bool>? _charging;

  void watchCharger() {
    // Unknown charging reads as not charging: the charger is only asked for.
    _charging = _watchCharging().listen(
      (charging) => emit(state.copyWith(charging: charging)),
      onError: (Object _) {},
    );
  }

  Future<void> start() async {
    if (state.status == NightSetupStatus.starting) return;
    emit(state.copyWith(status: NightSetupStatus.starting));
    final result = await _startNight();
    if (isClosed) return;
    emit(switch (result) {
      Ok() => state.copyWith(status: NightSetupStatus.started),
      Err(:final failure) => state.copyWith(
        status: NightSetupStatus.failed,
        failure: failure,
      ),
    });
  }

  @override
  Future<void> close() async {
    await _charging?.cancel();
    return super.close();
  }
}
