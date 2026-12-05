import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_entities.dart';
import '../../alarm/domain/alarm_usecases.dart';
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
    this.alarm,
    this.snooze = const Duration(minutes: 5),
  });

  final SleepPhase phase;
  final DateTime? startedAt;
  final DateTime? endedAt;

  /// Tonight's alarm, null until known; ringing or snoozed while [phase]
  /// is asleep, Sleep mode shows it ringing.
  final AlarmInfo? alarm;

  /// The snooze's length, for the Snooze pill.
  final Duration snooze;

  /// The night's analysis, running behind the check-in.
  final Future<Result<EndedNight>>? ending;

  /// The last discard failed; the night goes on.
  final bool discardFailed;

  SleepState copyWith({AlarmInfo? alarm, Duration? snooze}) => SleepState(
    phase: phase,
    startedAt: startedAt,
    endedAt: endedAt,
    ending: ending,
    discardFailed: discardFailed,
    alarm: alarm ?? this.alarm,
    snooze: snooze ?? this.snooze,
  );

  @override
  List<Object?> get props => [
    phase,
    startedAt,
    endedAt,
    ending,
    discardFailed,
    alarm,
    snooze,
  ];
}

/// Sleep mode: the running night until it is ended (held to the end, its
/// alarm stopped on the lock screen, or ended by itself), kept or
/// discarded. Follows tonight's alarm, rings it early by smart wake and
/// snoozes it.
class SleepCubit extends Cubit<SleepState> {
  SleepCubit(
    this._getNightStart,
    this._endNight,
    this._discardNight,
    this._watchAlarm,
    this._smartWake,
    this._snoozeAlarm,
    this._getAlarmSettings, {
    this._now = DateTime.now,
  }) : super(const SleepState());

  final GetNightStart _getNightStart;
  final EndNight _endNight;
  final DiscardNight _discardNight;
  final WatchAlarm _watchAlarm;
  final SmartWake _smartWake;
  final SnoozeAlarm _snoozeAlarm;
  final GetAlarmSettings _getAlarmSettings;
  final DateTime Function() _now;
  StreamSubscription<AlarmInfo>? _alarm;

  Future<void> start() async {
    _alarm ??= _watchAlarm().listen(_onAlarm, onError: (Object _) {});
    final settings = await _getAlarmSettings();
    if (isClosed) return;
    if (settings case Ok(:final value) when value.snooze != state.snooze) {
      emit(state.copyWith(snooze: value.snooze));
    }
    final started = await _getNightStart();
    if (isClosed) return;
    switch (started) {
      case Ok(value: final at?):
        emit(_with(SleepPhase.asleep, startedAt: at));
      case Ok():
        _end();
      case Err():
      // Unknown for now; the next check asks again.
    }
  }

  /// Ends the night if the session ended by itself (its 14 hours);
  /// otherwise lets smart wake ring the alarm early.
  Future<void> check() async {
    if (state.phase != SleepPhase.asleep) return;
    final started = await _getNightStart();
    if (isClosed || state.phase != SleepPhase.asleep) return;
    if (started case Ok(value: null)) return _end();
    final woke = await _smartWake();
    if (woke case Err(:final failure)) {
      Log.d('alarm', 'Smart wake failed: ${failure.message}');
    }
  }

  /// The Snooze pill of the ringing alarm.
  Future<void> snooze() async {
    final result = await _snoozeAlarm();
    if (result case Err(:final failure)) {
      Log.d('alarm', 'Snooze failed: ${failure.message}');
    }
  }

  /// The alarm stopped outside the app (its lock-screen alert) ends the
  /// night as holding to the end does, without the short-night question.
  void _onAlarm(AlarmInfo alarm) {
    emit(state.copyWith(alarm: alarm));
    if (alarm.phase == AlarmPhase.stopped && state.phase == SleepPhase.asleep) {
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
      if (at != null) emit(_with(SleepPhase.asleep, startedAt: at));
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
      alarm: state.alarm,
      snooze: state.snooze,
    ),
  );

  SleepState _with(
    SleepPhase phase, {
    DateTime? startedAt,
    bool discardFailed = false,
  }) => SleepState(
    phase: phase,
    startedAt: startedAt ?? state.startedAt,
    endedAt: state.endedAt,
    ending: state.ending,
    discardFailed: discardFailed,
    alarm: state.alarm,
    snooze: state.snooze,
  );

  @override
  Future<void> close() async {
    await _alarm?.cancel();
    return super.close();
  }
}
