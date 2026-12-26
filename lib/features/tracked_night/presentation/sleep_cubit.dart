import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_entities.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../analytics/domain/analytics.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../reminder/domain/reminder_usecases.dart';
import '../../soundscape/domain/soundscape_usecases.dart';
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
  SleepState({
    this.phase = SleepPhase.asleep,
    this.startedAt,
    this.endedAt,
    this.ending,
    this.discardFailed = false,
    this.alarm,
    this.canSnooze = false,
    this.targets = defaultTargets,
    int? bedTime,
  }) : bedTime = bedTime ?? defaultTargetBedTime;

  final SleepPhase phase;
  final DateTime? startedAt;
  final DateTime? endedAt;

  /// Tonight's alarm, null until known; ringing or snoozed while [phase]
  /// is asleep, Sleep mode shows it ringing.
  final AlarmInfo? alarm;

  /// The ringing [alarm] offers Snooze: below its snooze limit, and the
  /// snooze ends before the night ends itself ([ringsInNight]).
  final bool canSnooze;

  /// The night's analysis, running behind the check-in.
  final Future<Result<EndedNight>>? ending;

  /// The last discard failed; the night goes on.
  final bool discardFailed;

  /// The sleeper's targets, whose wake ends the scene's moon; the
  /// defaults until they are read.
  final UserTargets targets;

  /// The target bed time ([targetBedTime]), where the scene's moon starts;
  /// the default's until it is read.
  final int bedTime;

  SleepState copyWith({
    AlarmInfo? alarm,
    bool? canSnooze,
    UserTargets? targets,
    int? bedTime,
  }) => SleepState(
    phase: phase,
    startedAt: startedAt,
    endedAt: endedAt,
    ending: ending,
    discardFailed: discardFailed,
    alarm: alarm ?? this.alarm,
    canSnooze: canSnooze ?? this.canSnooze,
    targets: targets ?? this.targets,
    bedTime: bedTime ?? this.bedTime,
  );

  @override
  List<Object?> get props => [
    phase,
    startedAt,
    endedAt,
    ending,
    discardFailed,
    alarm,
    canSnooze,
    targets,
    bedTime,
  ];
}

/// Sleep mode: the running night until it is ended (held to the end, its
/// alarm stopped from its notification, or ended by itself), kept or
/// discarded. Follows tonight's alarm, rings it early by smart wake and
/// snoozes it; while it rings, capture cuts no sounds ([MuteNightSounds]).
/// A failed mute or unmute is tried again on the next alarm status and
/// minute check; closing unmutes. Each time it starts to ring, the app's
/// playing sounds stop ([StopSoundsForAlarm]); played again, they are left
/// until the next ring.
class SleepCubit extends Cubit<SleepState> {
  SleepCubit(
    this._getNightStart,
    this._endNight,
    this._discardNight,
    this._watchAlarm,
    this._smartWake,
    this._snoozeAlarm,
    this._muteNightSounds,
    this._stopSounds,
    this._watchTargets,
    this._watchBedTime,
    this._planReminders,
    this._analytics, {
    this._now = DateTime.now,
  }) : super(SleepState());

  final GetNightStart _getNightStart;
  final EndNight _endNight;
  final DiscardNight _discardNight;
  final WatchAlarm _watchAlarm;
  final SmartWake _smartWake;
  final SnoozeAlarm _snoozeAlarm;
  final MuteNightSounds _muteNightSounds;
  final StopSoundsForAlarm _stopSounds;
  final WatchSleepTargets _watchTargets;
  final WatchTargetBedTime _watchBedTime;
  final SyncBedtimeReminder _planReminders;
  final Analytics _analytics;
  final DateTime Function() _now;
  StreamSubscription<AlarmInfo>? _alarm;
  StreamSubscription<int>? _bedTime;
  StreamSubscription<UserTargets>? _targets;

  /// The alarm is alerting, so capture's sounds should be muted.
  bool _muteWanted = false;

  /// What capture last confirmed.
  bool _soundsMuted = false;
  Future<void>? _muting;

  Future<void> start() async {
    _alarm ??= _watchAlarm().listen(_onAlarm, onError: (Object _) {});
    // A failed read keeps the default targets.
    _targets ??= _watchTargets().listen(
      (targets) => emit(state.copyWith(targets: targets)),
      onError: (Object _) {},
    );
    // A failed read keeps the default bed time.
    _bedTime ??= _watchBedTime().listen(
      (bed) => emit(state.copyWith(bedTime: bed)),
      onError: (Object _) {},
    );
    final started = await _getNightStart();
    if (isClosed) return;
    switch (started) {
      case Ok(value: final at?):
        emit(_with(SleepPhase.asleep, startedAt: at));
        _replanReminders();
      case Ok():
        // Capture ended itself, at its 14 hours.
        _end(NightEndHow.limit);
      case Err():
      // Unknown for now; the next check asks again.
    }
  }

  /// Ends the night if the session ended by itself (its 14 hours);
  /// otherwise lets smart wake ring the alarm early. Snooze goes once its
  /// snooze would end past the night.
  Future<void> check() async {
    if (state.phase != SleepPhase.asleep) return;
    _syncSounds();
    final canSnooze = _canSnooze(state.alarm, state.startedAt);
    if (canSnooze != state.canSnooze) {
      emit(state.copyWith(canSnooze: canSnooze));
    }
    final started = await _getNightStart();
    if (isClosed || state.phase != SleepPhase.asleep) return;
    if (started case Ok(value: null)) return _end(NightEndHow.limit);
    final woke = await _smartWake();
    if (woke case Err(:final failure)) {
      Log.d('alarm', 'Smart wake failed: ${failure.message}');
    }
  }

  /// The Snooze pill of the ringing alarm.
  Future<void> snooze() async {
    if (!_canSnooze(state.alarm, state.startedAt)) return;
    final result = await _snoozeAlarm();
    if (result case Err(:final failure)) {
      Log.d('alarm', 'Snooze failed: ${failure.message}');
    }
  }

  /// Hold to stop on the ringing alarm ends the night at once, as a stop
  /// from its notification does: no short-night question while it rings.
  void stopAlarm() {
    if (state.phase == SleepPhase.asleep) _end(NightEndHow.alarmScreen);
  }

  /// The alarm stopped outside the app (its notification) ends the
  /// night as holding to the end does, without the short-night question.
  /// Capture's sounds are muted exactly while it is alerting.
  void _onAlarm(AlarmInfo alarm) {
    emit(
      state.copyWith(
        alarm: alarm,
        canSnooze: _canSnooze(alarm, state.startedAt),
      ),
    );
    final alerting = alarm.phase == AlarmPhase.alerting;
    final startsToRing = alerting && !_muteWanted;
    _muteWanted = alerting;
    // Before the sounds let go of theirs, so capture stays muted, and its
    // session in the mode that plays the tone at its level.
    _syncSounds();
    if (startsToRing) unawaited(_makeWay());
    if (alarm.phase == AlarmPhase.stopped && state.phase == SleepPhase.asleep) {
      _end(NightEndHow.alarmNotification);
    }
  }

  /// An unknown start offers the snooze the alarm allows.
  bool _canSnooze(AlarmInfo? alarm, DateTime? startedAt) {
    final snooze = alarm?.snooze;
    if (alarm == null || !alarm.canSnooze || snooze == null) return false;
    return startedAt == null || ringsInNight(_now().add(snooze), startedAt);
  }

  Future<void> _makeWay() async {
    if (await _stopSounds() case Err(:final failure)) {
      Log.e('tracked night', 'Sounds not stopped for the alarm', failure);
    }
  }

  /// One call at a time; the state is set only once capture confirms it.
  void _syncSounds() {
    if (_muting != null || _muteWanted == _soundsMuted) return;
    _muting = _setSoundsMuted(_muteWanted);
  }

  Future<void> _setSoundsMuted(bool muted) async {
    final result = await _muteNightSounds(muted);
    _muting = null;
    switch (result) {
      case Ok():
        _soundsMuted = muted;
        _syncSounds();
      case Err(:final failure):
        Log.d('tracked night', 'Sounds not muted ($muted): ${failure.message}');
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
      _end(NightEndHow.hold);
    }
  }

  /// A short night is kept: checked in and reported with its times.
  void keep() => _end(NightEndHow.hold);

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
        _replanReminders();
        unawaited(
          _analytics.nightEnd(
            NightEndHow.hold,
            NightEndResult.notKept,
            snoozes: state.alarm?.snoozes ?? 0,
          ),
        );
      case Err(:final failure):
        Log.d('tracked night', 'Discard failed: ${failure.message}');
        emit(_with(SleepPhase.asleep, discardFailed: true));
    }
  }

  /// Ends the night, and logs how and what became of it once it has,
  /// with the snoozes until now.
  void _end(NightEndHow how) {
    final ending = _endNight();
    final snoozes = state.alarm?.snoozes ?? 0;
    unawaited(
      ending.then((ended) {
        _replanReminders();
        return _analytics.nightEnd(
          how,
          nightEndResult(ended),
          snoozes: snoozes,
        );
      }),
    );
    emit(
      SleepState(
        phase: SleepPhase.ended,
        startedAt: state.startedAt,
        endedAt: _now(),
        ending: ending,
        alarm: state.alarm,
        // The ringing screen stays as it was while the dawn fills.
        canSnooze: state.canSnooze,
        targets: state.targets,
        bedTime: state.bedTime,
      ),
    );
  }

  /// Tonight's bedtime reminder goes while the night runs and comes back
  /// once it is discarded ([SyncBedtimeReminder]).
  void _replanReminders() => unawaited(
    _planReminders().then((result) {
      if (result.failureOrNull case final failure?) {
        Log.d('tracked night', 'Reminders not planned: ${failure.message}');
      }
    }),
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
    canSnooze: _canSnooze(state.alarm, startedAt ?? state.startedAt),
    targets: state.targets,
    bedTime: state.bedTime,
  );

  /// Unmutes capture if it muted it, best effort.
  @override
  Future<void> close() async {
    await _alarm?.cancel();
    await _bedTime?.cancel();
    await _targets?.cancel();
    _muteWanted = false;
    _syncSounds();
    for (var muting = _muting; muting != null; muting = _muting) {
      await muting;
    }
    return super.close();
  }
}
