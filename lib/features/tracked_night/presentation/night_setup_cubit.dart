import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/tracked_night_usecases.dart';

enum NightSetupStatus { ready, starting, started, failed }

class NightSetupState extends Equatable {
  const NightSetupState({
    this.status = NightSetupStatus.ready,
    this.charging = false,
    this.alarm,
    this.alarmTooLate = false,
    this.notificationsOff = false,
    this.failure,
  });

  final NightSetupStatus status;
  final bool charging;

  /// Started with the alarm's notifications refused: it rings, but the
  /// locked phone shows no Stop.
  final bool notificationsOff;

  /// Tonight's alarm; null until loaded.
  final AlarmPlan? alarm;

  /// The alarm is on and due after the night would end itself
  /// ([ringsInNight]): Start stays off until it is moved or turned off, or
  /// the time passes into reach. Checked again each minute.
  final bool alarmTooLate;

  /// Why the night did not start, when [status] is failed.
  final Failure? failure;

  NightSetupState copyWith({
    NightSetupStatus? status,
    bool? charging,
    AlarmPlan? alarm,
    bool? alarmTooLate,
    bool? notificationsOff,
    Failure? failure,
  }) => NightSetupState(
    status: status ?? this.status,
    charging: charging ?? this.charging,
    alarm: alarm ?? this.alarm,
    alarmTooLate: alarmTooLate ?? this.alarmTooLate,
    notificationsOff: notificationsOff ?? this.notificationsOff,
    failure: failure,
  );

  @override
  List<Object?> get props => [
    status,
    charging,
    alarm,
    alarmTooLate,
    notificationsOff,
    failure,
  ];
}

/// Night setup: follows the charger, holds tonight's alarm and starts the
/// night. The alarm starts at the wake target with Settings' default
/// window; what is changed here holds for tonight only. Each minute it
/// checks again whether the alarm is in reach of a night started now.
class NightSetupCubit extends Cubit<NightSetupState> {
  NightSetupCubit(
    this._watchCharging,
    this._startNight,
    this._getTargets,
    this._getAlarmSettings, {
    this._now = DateTime.now,
  }) : super(const NightSetupState());

  final WatchCharging _watchCharging;
  final StartNight _startNight;
  final GetSleepTargets _getTargets;
  final GetAlarmSettings _getAlarmSettings;
  final DateTime Function() _now;
  StreamSubscription<bool>? _charging;
  Timer? _minute;

  void watchCharger() {
    // Unknown charging reads as not charging: the charger is only asked for.
    _charging = _watchCharging().listen(
      (charging) => emit(state.copyWith(charging: charging)),
      onError: (Object _) {},
    );
  }

  /// Unreadable targets or settings fall back to the defaults.
  Future<void> loadAlarm() async {
    final targets = (await _getTargets()).valueOrNull ?? defaultSleepTargets;
    final settings =
        (await _getAlarmSettings()).valueOrNull ?? const AlarmSettings();
    if (isClosed) return;
    _setAlarm(AlarmPlan(wake: targets.wakeTime, window: settings.window));
    _tickEachMinute();
  }

  /// The wake the "Wake up by" wheel settles on for [wake], on its
  /// [step]-minute clock: the latest that rings when the alarm is on and
  /// [wake] would not ([wakeInReach]).
  int settleWake(int wake, int step) =>
      (state.alarm?.on ?? false) ? wakeInReach(wake, _now(), step) : wake;

  void setAlarmOn(bool on) => _change((a) => a.copyWith(on: on));

  /// [wake] in minutes after local midnight.
  void setWake(int wake) => _change((a) => a.copyWith(wake: wake));

  /// Null is no smart wake.
  void setWindow(Duration? window) =>
      _change((a) => a.copyWith(window: () => window));

  void _change(AlarmPlan Function(AlarmPlan) change) {
    final alarm = state.alarm;
    if (alarm != null) _setAlarm(change(alarm));
  }

  void _setAlarm(AlarmPlan alarm) =>
      emit(state.copyWith(alarm: alarm, alarmTooLate: _tooLate(alarm)));

  bool _tooLate(AlarmPlan alarm) {
    final now = _now();
    return alarm.on && !ringsInNight(alarm.at(now), now);
  }

  /// On the minute, when [ringsInNight] can change for a wake in minutes.
  void _tickEachMinute() {
    _minute?.cancel();
    _minute = Timer(Duration(seconds: 60 - _now().second), () {
      final alarm = state.alarm;
      if (alarm != null && _tooLate(alarm) != state.alarmTooLate) {
        emit(
          state.copyWith(
            alarmTooLate: !state.alarmTooLate,
            failure: state.failure,
          ),
        );
      }
      _tickEachMinute();
    });
  }

  /// Refused while the alarm is too late, checked again now: the time may
  /// have passed today since it was set.
  Future<void> start() async {
    final alarm = state.alarm;
    if (alarm == null || state.status == NightSetupStatus.starting) return;
    _setAlarm(alarm);
    if (state.alarmTooLate) return;
    emit(state.copyWith(status: NightSetupStatus.starting));
    final result = await _startNight(alarm);
    if (isClosed) return;
    emit(switch (result) {
      Ok(:final value) => state.copyWith(
        status: NightSetupStatus.started,
        notificationsOff: !value,
      ),
      Err(:final failure) => state.copyWith(
        status: NightSetupStatus.failed,
        failure: failure,
      ),
    });
  }

  @override
  Future<void> close() async {
    _minute?.cancel();
    await _charging?.cancel();
    return super.close();
  }
}
