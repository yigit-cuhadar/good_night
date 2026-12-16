import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../analytics/domain/analytics.dart';
import '../../capture/domain/capture_entities.dart';
import '../../capture/domain/capture_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../night/domain/night_tag.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/tracked_night_usecases.dart';

/// [confirming]: Start found the alarm's notifications refused and waits
/// for Start anyway or Turn on.
enum NightSetupStatus { ready, starting, confirming, started, failed }

class NightSetupState extends Equatable {
  const NightSetupState({
    this.status = NightSetupStatus.ready,
    this.charging = false,
    this.alarm,
    this.alarmTooLate = false,
    this.notificationsOff = false,
    this.tags = const {},
    this.tagOrder = NightTag.values,
    this.failure,
  });

  final NightSetupStatus status;
  final bool charging;

  /// The alarm's notifications are known to be refused: it rings, but the
  /// locked phone shows no Snooze or Stop. Read again on resume.
  final bool notificationsOff;

  /// Whether the alarm card says that notifications are off.
  bool get showNotificationsOff => notificationsOff && (alarm?.on ?? false);

  /// Tonight's alarm; null until loaded.
  final AlarmPlan? alarm;

  /// The alarm is on and due after the night would end itself
  /// ([ringsInNight]): Start stays off until it is moved or turned off, or
  /// the time passes into reach. Checked again each minute.
  final bool alarmTooLate;

  /// Tonight's tags.
  final Set<NightTag> tags;

  /// The order the tags show in: onboarding's picks first.
  final List<NightTag> tagOrder;

  /// Why the night did not start, when [status] is failed.
  final Failure? failure;

  NightSetupState copyWith({
    NightSetupStatus? status,
    bool? charging,
    AlarmPlan? alarm,
    bool? alarmTooLate,
    bool? notificationsOff,
    Set<NightTag>? tags,
    List<NightTag>? tagOrder,
    Failure? failure,
  }) => NightSetupState(
    status: status ?? this.status,
    charging: charging ?? this.charging,
    alarm: alarm ?? this.alarm,
    alarmTooLate: alarmTooLate ?? this.alarmTooLate,
    notificationsOff: notificationsOff ?? this.notificationsOff,
    tags: tags ?? this.tags,
    tagOrder: tagOrder ?? this.tagOrder,
    failure: failure,
  );

  @override
  List<Object?> get props => [
    status,
    charging,
    alarm,
    alarmTooLate,
    notificationsOff,
    tags,
    tagOrder,
    failure,
  ];
}

/// Night setup: follows the charger, holds tonight's alarm and tags and
/// starts the night. Tags start unpicked each night. The alarm starts at the wake target with Settings' default
/// window; what is changed here holds for tonight only. Each minute it
/// checks again whether the alarm is in reach of a night started now.
class NightSetupCubit extends Cubit<NightSetupState> {
  NightSetupCubit(
    this._watchCharging,
    this._startNight,
    this._getTargets,
    this._getAlarmSettings,
    this._notificationsRefused,
    this._askNotifications,
    this._openAlarmSettings,
    this._pickedTags,
    this._microphoneAsked,
    this._microphoneGranted,
    this._analytics, {
    this._now = DateTime.now,
  }) : super(const NightSetupState());

  final WatchCharging _watchCharging;
  final StartNight _startNight;
  final GetSleepTargets _getTargets;
  final GetAlarmSettings _getAlarmSettings;
  final AlarmNotificationsRefused _notificationsRefused;
  final AskAlarmNotifications _askNotifications;
  final OpenAlarmSettings _openAlarmSettings;
  final GetPickedTags _pickedTags;
  final MicrophoneAsked _microphoneAsked;
  final GetMicrophoneAccess _microphoneGranted;
  final Analytics _analytics;
  final DateTime Function() _now;

  /// The microphone was never asked for, so Start's ask is the system's;
  /// null until read.
  bool? _microphoneNew;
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
    final targets = (await _getTargets()).valueOrNull ?? defaultTargets;
    final settings =
        (await _getAlarmSettings()).valueOrNull ?? const AlarmSettings();
    if (isClosed) return;
    final window = settings.window;
    _setAlarm(
      AlarmPlan(
        wake: targets.wakeTime,
        // Off by default rings at the wake time.
        window: window == AlarmSettings.off ? null : window,
      ),
    );
    _tickEachMinute();
  }

  /// Puts the tags of onboarding's answers first.
  Future<void> loadTagOrder() async {
    final picked = (await _pickedTags()).valueOrNull ?? const {};
    if (isClosed) return;
    emit(state.copyWith(tagOrder: tagOrder(picked), failure: state.failure));
  }

  /// Picks [tag] for tonight, or unpicks it; not once the night is on its
  /// way.
  void toggleTag(NightTag tag) {
    if (state.status != NightSetupStatus.ready &&
        state.status != NightSetupStatus.failed) {
      return;
    }
    emit(
      state.copyWith(
        tags: state.tags.contains(tag)
            ? ({...state.tags}..remove(tag))
            : {...state.tags, tag},
        failure: state.failure,
      ),
    );
  }

  /// Reads whether the alarm's notifications are refused; at load and on
  /// resume, as they may have been turned on in Settings meanwhile. Unknown
  /// keeps what was known.
  Future<void> checkNotifications() async {
    final refused = (await _notificationsRefused()).valueOrNull;
    if (isClosed || refused == null) return;
    emit(state.copyWith(notificationsOff: refused, failure: state.failure));
  }

  /// Reads whether the microphone was ever asked for, before Start asks.
  Future<void> checkMicrophone() async {
    final asked = (await _microphoneAsked()).valueOrNull;
    _microphoneNew = asked == null ? null : !asked;
  }

  /// Opens the app's settings, where notifications are turned on, without
  /// starting the night; from Start's question, leaves it. Nothing while
  /// the night is starting.
  Future<void> turnOnNotifications() async {
    if (isClosed || state.status == NightSetupStatus.starting) return;
    if (state.status == NightSetupStatus.confirming) {
      emit(state.copyWith(status: NightSetupStatus.ready));
    }
    final opened = await _openAlarmSettings();
    if (opened.failureOrNull case final failure?) {
      Log.e('night setup', 'settings not opened: ${failure.message}');
    }
  }

  /// Leaves the notifications-off question without starting.
  void stayInSetup() {
    if (isClosed || state.status != NightSetupStatus.confirming) return;
    emit(state.copyWith(status: NightSetupStatus.ready));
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
  /// have passed today since it was set. With the alarm on, asks for its
  /// notifications if never asked; refused, now or before, it waits in
  /// [NightSetupStatus.confirming] for [startAnyway] or
  /// [turnOnNotifications].
  Future<void> start() async {
    final alarm = state.alarm;
    if (alarm == null ||
        state.status == NightSetupStatus.starting ||
        state.status == NightSetupStatus.confirming) {
      return;
    }
    _setAlarm(alarm);
    if (state.alarmTooLate) return;
    emit(state.copyWith(status: NightSetupStatus.starting));
    if (alarm.on) {
      // Unknown keeps what was known.
      final refused =
          (await _askNotifications()).valueOrNull ?? state.notificationsOff;
      if (isClosed) return;
      emit(state.copyWith(notificationsOff: refused));
      if (refused) {
        emit(state.copyWith(status: NightSetupStatus.confirming));
        return;
      }
    }
    await _begin(alarm);
  }

  /// Starts the night with the alarm's notifications refused.
  Future<void> startAnyway() async {
    final alarm = state.alarm;
    if (isClosed ||
        alarm == null ||
        state.status != NightSetupStatus.confirming) {
      return;
    }
    emit(state.copyWith(status: NightSetupStatus.starting));
    await _begin(alarm);
  }

  Future<void> _begin(AlarmPlan alarm) async {
    final result = await _startNight((alarm: alarm, tags: state.tags));
    _logStart(alarm, result);
    if (isClosed) return;
    emit(switch (result) {
      Ok() => state.copyWith(status: NightSetupStatus.started),
      Err(:final failure) => state.copyWith(
        status: NightSetupStatus.failed,
        failure: failure,
      ),
    });
  }

  /// `night_start` or `night_start_fail`, and the system's answer when
  /// Start asked for the microphone for the first time.
  void _logStart(AlarmPlan alarm, Result<void> result) {
    unawaited(_logMicrophone(result));
    unawaited(switch (result) {
      Ok() => _analytics.nightStart(
        alarm: alarm.on,
        smartWake: alarm.on && alarm.window != null,
      ),
      Err(:final failure) => _analytics.nightStartFail(failure),
    });
  }

  /// Once: refused, or allowed when Start got past the ask, a later
  /// failure of the alarm or the capture included. An ask that failed
  /// without an answer leaves it to the next Start.
  Future<void> _logMicrophone(Result<void> result) async {
    if (_microphoneNew != true) return;
    _microphoneNew = false;
    final allowed = switch (result) {
      Ok() => true,
      Err(
        failure: CaptureFailure(reason: CaptureFailureReason.microphoneDenied),
      ) =>
        false,
      Err() => (await _microphoneGranted()).valueOrNull == true ? true : null,
    };
    if (allowed == null) {
      _microphoneNew = true;
      return;
    }
    await _analytics.permissionResult(
      PermissionKind.microphone,
      allowed ? PermissionResult.allowed : PermissionResult.refused,
      PermissionWhere.nightSetup,
    );
  }

  @override
  Future<void> close() async {
    _minute?.cancel();
    await _charging?.cancel();
    return super.close();
  }
}
