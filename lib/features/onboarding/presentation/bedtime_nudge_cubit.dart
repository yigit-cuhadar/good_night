import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../../analytics/domain/analytics.dart';
import '../domain/onboarding_usecases.dart';
import '../domain/sleep_plan.dart';

/// What the bedtime nudge's panel offers.
enum NudgeAsk {
  /// Never asked: the story, then Allow notifications.
  allow,

  /// Asked at Smart wake and not allowed (R8 A): "Notifications are off"
  /// at once, with Turn on and Not now.
  refusedAtAlarm,

  /// Refused here: the way to Settings, and Continue.
  declined,
}

class BedtimeNudgeState extends Equatable {
  const BedtimeNudgeState({
    this.plan,
    this.ask,
    this.asking = false,
    this.done = false,
  });

  /// The bed and reminder times the story tells; null until read.
  final SleepPlan? plan;

  /// Null until known.
  final NudgeAsk? ask;

  /// The system's prompt is open.
  final bool asking;

  /// Allowed, or passed with Not now or Continue: the flow moves on.
  final bool done;

  BedtimeNudgeState copyWith({
    SleepPlan? plan,
    NudgeAsk? ask,
    bool? asking,
    bool? done,
  }) => BedtimeNudgeState(
    plan: plan ?? this.plan,
    ask: ask ?? this.ask,
    asking: asking ?? this.asking,
    done: done ?? this.done,
  );

  @override
  List<Object?> get props => [plan, ask, asking, done];
}

/// Onboarding's bedtime nudge (Studio › R1 B, R5 B, R8 A). Notifications
/// refused at Smart wake are read as asked and not allowed, as nothing
/// before it asks. Allowing asks the system; coming back from Settings
/// with notifications allowed moves on. Not now stores nothing, so the
/// reminder stays on by default for whenever notifications are allowed.
class BedtimeNudgeCubit extends Cubit<BedtimeNudgeState> {
  BedtimeNudgeCubit(
    this._plan,
    this._getAccess,
    this._getAsked,
    this._requestAccess,
    this._openSettings,
    this._analytics,
  ) : super(const BedtimeNudgeState());

  final GetSleepPlan _plan;
  final GetNotificationAccess _getAccess;
  final GetNotificationsAsked _getAsked;
  final RequestNotificationAccess _requestAccess;
  final OpenNotificationSettings _openSettings;
  final Analytics _analytics;

  /// Unknown access is not allowed, and an unknown ask is none.
  Future<void> load() async {
    final plan = (await _plan()).valueOrNull;
    if (await _allowed()) {
      if (!isClosed) emit(state.copyWith(plan: plan, done: true));
      return;
    }
    final asked = (await _getAsked(const NoParams())).valueOrNull ?? false;
    if (isClosed) return;
    emit(
      state.copyWith(
        plan: plan,
        ask: asked ? NudgeAsk.refusedAtAlarm : NudgeAsk.allow,
      ),
    );
  }

  /// Asks the system; refused, the panel says where Settings has it.
  Future<void> allow() async {
    if (state.asking || state.done) return;
    emit(state.copyWith(asking: true));
    final asked = await _requestAccess(const NoParams());
    switch (asked) {
      case Ok(:final value):
        // Allow shows only when never asked: the system asked.
        unawaited(
          _analytics.permissionResult(
            PermissionKind.notifications,
            value ? PermissionResult.allowed : PermissionResult.refused,
            PermissionWhere.onboarding,
          ),
        );
      case Err(:final failure):
        Log.e('onboarding', 'notifications not asked: ${failure.message}');
    }
    if (isClosed) return;
    emit(
      asked.valueOrNull ?? false
          ? state.copyWith(asking: false, done: true)
          : state.copyWith(asking: false, ask: NudgeAsk.declined),
    );
  }

  /// Turn on: the app's page in the system's Settings.
  Future<void> openSettings() async {
    final opened = await _openSettings(const NoParams());
    if (opened.failureOrNull case final failure?) {
      Log.e('onboarding', 'settings not opened: ${failure.message}');
    }
  }

  /// Back in the app: allowed meanwhile, the step moves on.
  Future<void> resumed() async {
    if (state.asking || state.done) return;
    if (await _allowed() && !isClosed && !state.done) {
      emit(state.copyWith(done: true));
    }
  }

  /// Not now, or Continue once refused: on without storing anything.
  /// Only Not now (refused at the alarm) logs `not_now`.
  void notNow() {
    if (state.done) return;
    if (state.ask == NudgeAsk.refusedAtAlarm) {
      unawaited(
        _analytics.permissionResult(
          PermissionKind.notifications,
          PermissionResult.notNow,
          PermissionWhere.onboarding,
        ),
      );
    }
    emit(state.copyWith(done: true));
  }

  Future<bool> _allowed() async =>
      (await _getAccess(const NoParams())).valueOrNull ?? false;
}
