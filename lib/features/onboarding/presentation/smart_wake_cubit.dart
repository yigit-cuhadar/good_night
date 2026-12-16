import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../../analytics/domain/analytics.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets.dart';

class SmartWakeState extends Equatable {
  const SmartWakeState({
    this.targets,
    this.window = const Duration(minutes: 30),
    this.systemAsks = false,
    this.saving = false,
    this.done = false,
    this.failure,
  });

  /// Null while loading.
  final UserTargets? targets;

  /// The smart window picked; zero is Off.
  final Duration window;

  /// Whether Set alarm leads to the system's notifications ask: they are
  /// not allowed and were never asked here.
  final bool systemAsks;

  final bool saving;

  /// The targets and window are saved and the ask is answered: the flow
  /// moves on.
  final bool done;

  /// Saving failed; Set alarm tries again.
  final Failure? failure;

  /// The computed bed (wake − window − goal), minutes after midnight.
  int? get bed => switch (targets) {
    final targets? => targetBedTime(targets, window),
    null => null,
  };

  SmartWakeState copyWith({
    UserTargets? targets,
    Duration? window,
    bool? systemAsks,
    bool? saving,
    bool? done,
    Failure? Function()? failure,
  }) => SmartWakeState(
    targets: targets ?? this.targets,
    window: window ?? this.window,
    systemAsks: systemAsks ?? this.systemAsks,
    saving: saving ?? this.saving,
    done: done ?? this.done,
    failure: failure == null ? this.failure : failure(),
  );

  @override
  List<Object?> get props => [
    targets,
    window,
    systemAsks,
    saving,
    done,
    failure,
  ];
}

/// Onboarding's Smart wake: "Wake up by" and the window, starting from the
/// stored targets and Settings' window. A new wake keeps the goal, so the
/// computed bed moves. Set alarm saves the targets and the window as
/// Night setup's default and asks for notifications unless they are
/// allowed; it sets no alarm, which Start does each night (Studio › D3 A).
/// A refusal is kept by the notifications' own "asked" marker.
class SmartWakeCubit extends Cubit<SmartWakeState> {
  SmartWakeCubit(
    this._getTargets,
    this._saveTargets,
    this._getAlarmSettings,
    this._saveAlarmSettings,
    this._getAccess,
    this._getAsked,
    this._requestAccess,
    this._analytics,
  ) : super(const SmartWakeState());

  final GetSleepTargets _getTargets;
  final SaveSleepTargets _saveTargets;
  final GetAlarmSettings _getAlarmSettings;
  final SaveAlarmSettings _saveAlarmSettings;
  final GetNotificationAccess _getAccess;
  final GetNotificationsAsked _getAsked;
  final RequestNotificationAccess _requestAccess;
  final Analytics _analytics;

  /// Unreadable targets or settings start from the defaults.
  Future<void> load() async {
    var targets = defaultTargets;
    switch (await _getTargets()) {
      case Ok(:final value):
        targets = value;
      case Err(:final failure):
        Log.e('onboarding', 'targets not read: ${failure.message}');
    }
    final settings =
        (await _getAlarmSettings()).valueOrNull ?? const AlarmSettings();
    final systemAsks = await _systemAsks();
    if (isClosed) return;
    emit(
      state.copyWith(
        targets: UserTargets(
          goalMinutes: targets.goalMinutes,
          wakeTime: _offered(targets.wakeTime),
        ),
        window: settings.window,
        systemAsks: systemAsks,
      ),
    );
  }

  /// [wake] in minutes after midnight, pulled into the wakes offered.
  void setWake(int wake) {
    final targets = state.targets;
    if (targets == null || state.saving) return;
    emit(
      state.copyWith(
        targets: UserTargets(
          goalMinutes: targets.goalMinutes,
          wakeTime: _offered(wake),
        ),
      ),
    );
  }

  void setWindow(Duration window) {
    if (state.saving) return;
    emit(state.copyWith(window: window));
  }

  Future<void> setAlarm() async {
    final targets = state.targets;
    if (targets == null || state.saving || state.done) return;
    emit(state.copyWith(saving: true, failure: () => null));
    final saved = await _saveTargets(targets);
    if (saved case Err(:final failure)) return _failed(failure);
    final settings =
        (await _getAlarmSettings()).valueOrNull ?? const AlarmSettings();
    final windowSaved = await _saveAlarmSettings(
      settings.copyWith(window: state.window),
    );
    if (windowSaved case Err(:final failure)) return _failed(failure);
    if (!((await _getAccess(const NoParams())).valueOrNull ?? false)) {
      // A refusal or failure still moves on: the alarm rings in the app.
      final asked = await _requestAccess(const NoParams());
      switch (asked) {
        case Ok(:final value) when state.systemAsks:
          unawaited(
            _analytics.permissionResult(
              PermissionKind.notifications,
              value ? PermissionResult.allowed : PermissionResult.refused,
              PermissionWhere.onboarding,
            ),
          );
        case Ok():
          break;
        case Err(:final failure):
          Log.e('onboarding', 'notifications not asked: ${failure.message}');
      }
    }
    if (isClosed) return;
    emit(state.copyWith(saving: false, done: true));
  }

  void _failed(Failure failure) {
    Log.e('onboarding', 'smart wake not saved: ${failure.message}');
    if (isClosed) return;
    emit(state.copyWith(saving: false, failure: () => failure));
  }

  /// Unknown is no ask.
  Future<bool> _systemAsks() async {
    if ((await _getAccess(const NoParams())).valueOrNull ?? true) return false;
    return !((await _getAsked(const NoParams())).valueOrNull ?? true);
  }

  static int _offered(int wake) =>
      wake.clamp(UserTargets.earliestWake, UserTargets.latestWake);
}
