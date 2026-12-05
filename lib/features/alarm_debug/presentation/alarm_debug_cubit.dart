import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_usecases.dart';
import '../../alarm/domain/alarm_entities.dart';

class AlarmDebugState extends Equatable {
  const AlarmDebugState({
    this.access,
    this.alarm = AlarmInfo.none,
    this.snooze = const Duration(minutes: 5),
    this.snoozeLimit,
    this.ringNowDue,
    this.ringNowCalled,
    this.busy = false,
    this.failure,
  });

  /// Null until known.
  final AlarmAccess? access;
  final AlarmInfo alarm;

  /// For the next alarm set.
  final Duration snooze;

  /// For the next alarm set; null for no limit.
  final int? snoozeLimit;

  /// When the delayed ring now is due, while it waits.
  final DateTime? ringNowDue;

  /// When the delayed ring now last ran: later than it was due when the
  /// app was suspended meanwhile.
  final DateTime? ringNowCalled;

  final bool busy;

  /// The last failure, for a snackbar; a new one replaces it.
  final Failure? failure;

  AlarmDebugState copyWith({
    AlarmAccess? access,
    AlarmInfo? alarm,
    Duration? snooze,
    int? Function()? snoozeLimit,
    DateTime? Function()? ringNowDue,
    DateTime? ringNowCalled,
    bool? busy,
    Failure? failure,
  }) => AlarmDebugState(
    access: access ?? this.access,
    alarm: alarm ?? this.alarm,
    snooze: snooze ?? this.snooze,
    snoozeLimit: snoozeLimit == null ? this.snoozeLimit : snoozeLimit(),
    ringNowDue: ringNowDue == null ? this.ringNowDue : ringNowDue(),
    ringNowCalled: ringNowCalled ?? this.ringNowCalled,
    busy: busy ?? this.busy,
    failure: failure ?? this.failure,
  );

  @override
  List<Object?> get props => [
    access,
    alarm,
    snooze,
    snoozeLimit,
    ringNowDue,
    ringNowCalled,
    busy,
    failure,
  ];
}

/// Drives the alarm debug page: follows the alarm while it lives, sets
/// alarms a few minutes ahead and rings them early. The delayed ring now
/// runs from a timer of this cubit, so it needs the page open and the
/// process running.
class AlarmDebugCubit extends Cubit<AlarmDebugState> {
  AlarmDebugCubit({
    required this._getAlarmAccess,
    required this._requestAlarmAccess,
    required this._scheduleAlarm,
    required this._ringAlarmNow,
    required this._cancelAlarm,
    required this._watchAlarm,
    this._now = DateTime.now,
    this._ringNowAfter = const Duration(seconds: 30),
  }) : super(const AlarmDebugState());

  final GetAlarmAccess _getAlarmAccess;
  final RequestAlarmAccess _requestAlarmAccess;
  final ScheduleAlarm _scheduleAlarm;
  final RingAlarmNow _ringAlarmNow;
  final CancelAlarm _cancelAlarm;
  final WatchAlarm _watchAlarm;
  final DateTime Function() _now;
  final Duration _ringNowAfter;
  StreamSubscription<AlarmInfo>? _subscription;
  Timer? _ringNowTimer;

  /// The delayed ring now's alarm, also its window.
  static const smartWakeIn = Duration(minutes: 2);

  Future<void> load() async {
    _subscription ??= _watchAlarm().listen(
      (alarm) => emit(state.copyWith(alarm: alarm)),
      onError: (Object error) => emit(
        state.copyWith(
          failure: error is Failure ? error : UnknownFailure('$error'),
        ),
      ),
    );
    final access = await _getAlarmAccess();
    if (isClosed) return;
    emit(
      state.copyWith(access: access.valueOrNull, failure: access.failureOrNull),
    );
  }

  Future<void> requestAccess() async {
    final access = await _requestAlarmAccess();
    if (isClosed) return;
    emit(
      state.copyWith(access: access.valueOrNull, failure: access.failureOrNull),
    );
  }

  void setSnooze(Duration snooze) => emit(state.copyWith(snooze: snooze));

  void setSnoozeLimit(int? limit) =>
      emit(state.copyWith(snoozeLimit: () => limit));

  /// Sets a plain alarm [after] from now.
  Future<void> ringIn(Duration after) => _run(() => _schedule(after));

  Future<void> ringNow() => _run(_ringAlarmNow.call);

  /// Sets an alarm [smartWakeIn] from now with that as its window, then
  /// rings it now 30 seconds later, as smart wake would.
  Future<void> scheduleThenRingNow() => _run(() async {
    final result = await _schedule(smartWakeIn, window: smartWakeIn);
    if (result.isOk && !isClosed) {
      _ringNowTimer = Timer(_ringNowAfter, _delayedRingNow);
      emit(state.copyWith(ringNowDue: () => _now().add(_ringNowAfter)));
    }
    return result;
  });

  Future<void> cancel() {
    _stopTimer();
    return _run(_cancelAlarm.call);
  }

  Future<Result<void>> _schedule(Duration after, {Duration? window}) {
    _stopTimer();
    return _scheduleAlarm(
      AlarmRequest(
        at: _now().add(after),
        window: window,
        snooze: state.snooze,
        snoozeLimit: state.snoozeLimit,
      ),
    );
  }

  Future<void> _delayedRingNow() async {
    emit(state.copyWith(ringNowDue: () => null, ringNowCalled: _now()));
    final result = await _ringAlarmNow();
    if (isClosed || result.isOk) return;
    emit(state.copyWith(failure: result.failureOrNull));
  }

  void _stopTimer() {
    _ringNowTimer?.cancel();
    _ringNowTimer = null;
    if (state.ringNowDue != null) emit(state.copyWith(ringNowDue: () => null));
  }

  Future<void> _run(Future<Result<void>> Function() action) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    final result = await action();
    if (isClosed) return;
    emit(state.copyWith(busy: false, failure: result.failureOrNull));
  }

  @override
  Future<void> close() {
    _ringNowTimer?.cancel();
    _subscription?.cancel();
    return super.close();
  }
}
