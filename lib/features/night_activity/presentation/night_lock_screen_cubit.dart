import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_entities.dart';
import '../../tracked_night/presentation/sleep_cubit.dart';
import '../domain/night_activity_usecases.dart';
import '../domain/night_lock_screen.dart';

/// Keeps tonight's alarm on the lock screen while Sleep mode runs
/// ([NightLockScreen]), as [SleepCubit] follows it: the night with its
/// alarm time and smart window, the snooze, the ringing alarm with Snooze
/// and Stop; nothing for a night without an alarm, and removed once the
/// night ends or is discarded. The state is what it was last asked to
/// show (null: nothing). The first sync also replaces or removes one left
/// from an earlier night. A failed call is logged once and the same
/// content not tried again until [shown].
///
/// A press of Snooze or Stop does what the alarm's notification does,
/// through Sleep mode's own Snooze and stop, but only on the ring it was
/// made on: the alarm rings now and rang from before the press on, so a
/// press made on an earlier ring, or kept from before, is dropped. A
/// dropped press shows again what is true, as the Runner drew the press
/// at once.
class NightLockScreenCubit extends Cubit<NightActivity?> {
  NightLockScreenCubit(
    this._sleep,
    this._show,
    this._clear,
    WatchNightLockScreenPresses presses, {
    this._now = DateTime.now,
  }) : super(null) {
    _following = _sleep.stream.listen(_follow);
    _presses = presses().listen((press) => unawaited(_onPress(press)));
    _follow(_sleep.state);
  }

  final SleepCubit _sleep;
  final ShowNightOnLockScreen _show;
  final ClearNightLockScreen _clear;
  final DateTime Function() _now;
  late final StreamSubscription<SleepState> _following;
  late final StreamSubscription<NightActivityPress> _presses;

  /// Whether the state was asked of the lock screen yet.
  bool _known = false;

  /// Calls run one after another, so the last one wins.
  Future<void> _calls = Future.value();
  bool _failing = false;

  /// The ring now: its count of snoozes before it and when it began.
  ({int snoozes, DateTime since})? _ring;

  /// When the last snooze seen rings again: the next ring's start.
  DateTime? _ringsAgainAt;

  /// The app came to the front: shown again, so one swiped away or ended
  /// by the system after its 8 hours comes back (only possible in front).
  void shown() {
    final shown = state;
    if (_known && shown != null) _sync(shown, again: true);
  }

  void _follow(SleepState sleep) {
    final alarm = sleep.alarm;
    _followRing(alarm);
    if (sleep.phase == SleepPhase.ended ||
        sleep.phase == SleepPhase.discarded) {
      _sync(null);
    } else if (alarm != null) {
      _sync(NightActivity.of(alarm, canSnooze: sleep.canSnooze));
    }
    // Tonight's alarm not known yet: nothing changes.
  }

  void _followRing(AlarmInfo? alarm) {
    if (alarm == null || alarm.phase != AlarmPhase.alerting) {
      _ring = null;
      if (alarm?.ringsAgainAt case final at?) _ringsAgainAt = at;
      return;
    }
    if (_ring?.snoozes == alarm.snoozes) return;
    final since = alarm.snoozes == 0 ? alarm.rangAt : _ringsAgainAt;
    _ring = (snoozes: alarm.snoozes, since: since ?? _now());
  }

  void _sync(NightActivity? activity, {bool again = false}) {
    if (_known && activity == state && !again) return;
    _known = true;
    emit(activity);
    _calls = _calls.then((_) async {
      final result = await (activity == null ? _clear() : _show(activity));
      switch (result) {
        case Ok():
          _failing = false;
        case Err(:final failure):
          if (!_failing) {
            Log.e('night activity', 'Not shown: ${failure.message}');
          }
          _failing = true;
      }
    });
  }

  Future<void> _onPress(NightActivityPress press) async {
    final sleep = _sleep.state;
    final ring = _ring;
    final onThisRing =
        sleep.phase == SleepPhase.asleep &&
        sleep.alarm?.phase == AlarmPhase.alerting &&
        ring != null &&
        !press.at.isBefore(ring.since);
    switch (press.action) {
      case NightActivityAction.snooze when onThisRing && sleep.canSnooze:
        await _sleep.snooze();
      case NightActivityAction.stop when onThisRing:
        _sleep.stopAlarm();
      case NightActivityAction.snooze || NightActivityAction.stop:
        if (state case final shown?) _sync(shown, again: true);
    }
    press.handled();
  }

  @override
  Future<void> close() async {
    await _following.cancel();
    await _presses.cancel();
    return super.close();
  }
}
