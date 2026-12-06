import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';

enum SleepPhase {
  /// The night runs.
  asleep,

  /// Under 20 minutes: asks whether to discard it.
  confirmShort,

  /// Ended: Morning check-in shows while [SleepState.ending] finishes.
  ended,
  discarding,
  discarded,
}

class SleepState extends Equatable {
  const SleepState({
    this.phase = SleepPhase.asleep,
    this.startedAt,
    this.endedAt,
    this.ending,
    this.discardFailed = false,
  });

  final SleepPhase phase;
  final DateTime? startedAt;
  final DateTime? endedAt;

  /// The night's analysis, running behind the check-in.
  final Future<Result<EndedNight>>? ending;

  /// The last discard failed; the night goes on.
  final bool discardFailed;

  @override
  List<Object?> get props => [phase, startedAt, endedAt, ending, discardFailed];
}

/// Sleep mode: the running night until it is ended (held to the end or
/// ended by itself), kept or discarded.
class SleepCubit extends Cubit<SleepState> {
  SleepCubit(
    this._getNightStart,
    this._endNight,
    this._discardNight, {
    this._now = DateTime.now,
  }) : super(const SleepState());

  final GetNightStart _getNightStart;
  final EndNight _endNight;
  final DiscardNight _discardNight;
  final DateTime Function() _now;

  Future<void> start() async {
    final started = await _getNightStart();
    if (isClosed) return;
    switch (started) {
      case Ok(value: final at?):
        emit(SleepState(startedAt: at));
      case Ok():
        _end();
      case Err():
      // Unknown for now; the next check asks again.
    }
  }

  /// Ends the night if the session ended by itself (its 14 hours).
  Future<void> check() async {
    if (state.phase != SleepPhase.asleep) return;
    final started = await _getNightStart();
    if (started case Ok(value: null) when state.phase == SleepPhase.asleep) {
      _end();
    }
  }

  /// The pill was held to the end.
  Future<void> held() async {
    if (state.phase != SleepPhase.asleep) return;
    var at = state.startedAt;
    if (at == null) {
      // The first read failed: ask again, so a short night is still asked.
      final started = await _getNightStart();
      if (isClosed || state.phase != SleepPhase.asleep) return;
      at = started.valueOrNull;
      if (at != null) emit(SleepState(startedAt: at));
    }
    if (at != null && _now().difference(at) < Night.shortest) {
      emit(_with(SleepPhase.confirmShort));
    } else {
      _end();
    }
  }

  /// A short night is kept: checked in and reported with its times.
  void keep() => _end();

  /// The short-night question was dismissed: the night goes on.
  void resume() {
    if (state.phase == SleepPhase.confirmShort) emit(_with(SleepPhase.asleep));
  }

  Future<void> discard() async {
    emit(_with(SleepPhase.discarding));
    final result = await _discardNight();
    if (isClosed) return;
    switch (result) {
      case Ok():
        emit(_with(SleepPhase.discarded));
      case Err(:final failure):
        Log.d('tracked night', 'Discard failed: ${failure.message}');
        emit(_with(SleepPhase.asleep, discardFailed: true));
    }
  }

  void _end() => emit(
    SleepState(
      phase: SleepPhase.ended,
      startedAt: state.startedAt,
      endedAt: _now(),
      ending: _endNight(),
    ),
  );

  SleepState _with(SleepPhase phase, {bool discardFailed = false}) =>
      SleepState(
        phase: phase,
        startedAt: state.startedAt,
        endedAt: state.endedAt,
        ending: state.ending,
        discardFailed: discardFailed,
      );
}
