import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../analytics/domain/analytics.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets.dart';

enum ManualNightStatus { loading, editing, saving, saved, deleted }

class ManualNightState extends Equatable {
  const ManualNightState({
    required this.status,
    required this.day,
    required this.bedMinute,
    required this.wakeMinute,
    this.editing,
    this.timesInvalid,
    this.taken,
    this.failed = false,
  });

  final ManualNightStatus status;

  /// The night being edited; null while adding one.
  final Night? editing;

  /// The local date of the wake.
  final DateTime day;

  /// Clock times in minutes after midnight.
  final int bedMinute;
  final int wakeMinute;

  /// What is wrong with the times; shown under the wheels.
  final NightInvalid? timesInvalid;

  /// The night already on [day]; shown under the date.
  final Night? taken;

  /// A save or delete failed for a reason the user cannot fix here.
  final bool failed;

  ManualNightTimes get times =>
      manualNightTimes(day, bedMinute: bedMinute, wakeMinute: wakeMinute);

  Duration get inBed => times.wake.toUtc().difference(times.bed.toUtc());

  bool get canSave =>
      status == ManualNightStatus.editing &&
      timesInvalid == null &&
      taken == null;

  ManualNightState _with({
    ManualNightStatus? status,
    DateTime? day,
    int? bedMinute,
    int? wakeMinute,
    NightInvalid? timesInvalid,
    Night? taken,
    bool failed = false,
  }) => ManualNightState(
    status: status ?? this.status,
    editing: editing,
    day: day ?? this.day,
    bedMinute: bedMinute ?? this.bedMinute,
    wakeMinute: wakeMinute ?? this.wakeMinute,
    timesInvalid: timesInvalid,
    taken: taken,
    failed: failed,
  );

  @override
  List<Object?> get props => [
    status,
    editing,
    day,
    bedMinute,
    wakeMinute,
    timesInvalid,
    taken,
    failed,
  ];
}

/// The Add night and Edit night sheet: the wake day and the bed and wake
/// times, checked as they change; the use cases have the last word.
class ManualNightCubit extends Cubit<ManualNightState> {
  /// Edits [night] when given, else adds one.
  ManualNightCubit(
    this._add,
    this._edit,
    this._delete,
    this._getNight,
    this._getTargets,
    this._getBedTime,
    this._analytics, {
    Night? night,
    DateTime Function() now = DateTime.now,
  }) : _now = now,
       super(_initial(night, now()));

  final AddManualNight _add;
  final EditManualNight _edit;
  final DeleteNight _delete;
  final GetNight _getNight;
  final GetSleepTargets _getTargets;
  final GetTargetBedTime _getBedTime;
  final Analytics _analytics;
  final DateTime Function() _now;

  /// Counts day checks, so an older answer never overwrites a newer one.
  int _dayCheck = 0;

  static ManualNightState _initial(Night? night, DateTime now) {
    if (night == null) {
      return ManualNightState(
        status: ManualNightStatus.loading,
        day: DateTime(now.year, now.month, now.day),
        bedMinute: 0,
        wakeMinute: 0,
      );
    }
    final bed = night.localStart;
    final wake = night.localEnd;
    return ManualNightState(
      status: ManualNightStatus.loading,
      editing: night,
      day: DateTime(wake.year, wake.month, wake.day),
      bedMinute: bed.hour * 60 + bed.minute,
      wakeMinute: wake.hour * 60 + wake.minute,
    );
  }

  /// A new night starts from the target bed time ([targetBedTime]) and
  /// the wake target; the defaults' when they cannot be read.
  Future<void> start() async {
    var next = state._with(status: ManualNightStatus.editing);
    if (state.editing == null) {
      final targets = (await _getTargets()).valueOrNull ?? defaultTargets;
      final bed = (await _getBedTime()).valueOrNull ?? defaultTargetBedTime;
      next = next._with(bedMinute: bed, wakeMinute: targets.wakeTime);
    }
    await _check(next);
  }

  Future<void> setDay(DateTime day) =>
      _check(state._with(day: DateTime(day.year, day.month, day.day)));

  Future<void> setBed(int minute) => _check(state._with(bedMinute: minute));

  Future<void> setWake(int minute) => _check(state._with(wakeMinute: minute));

  Future<void> save() async {
    if (!state.canSave) return;
    final times = state.times;
    final editing = state.editing;
    emit(state._with(status: ManualNightStatus.saving));
    final result = editing == null
        ? await _add(times)
        : await _edit((day: editing.day, bed: times.bed, wake: times.wake));
    if (isClosed) return;
    switch (result) {
      case Ok():
        emit(state._with(status: ManualNightStatus.saved));
      case Err(:final failure):
        final editingAgain = state._with(status: ManualNightStatus.editing);
        switch (NightInvalid.of(failure)) {
          case NightInvalid.dayTaken:
            await _check(editingAgain);
          case final invalid? when invalid != NightInvalid.notManual:
            emit(editingAgain._with(timesInvalid: invalid));
          case _:
            emit(editingAgain._with(failed: true));
        }
    }
  }

  /// Deletes the night being edited; the sheet asks first.
  Future<void> delete() async {
    final editing = state.editing;
    if (editing == null || state.status != ManualNightStatus.editing) return;
    final before = state;
    emit(
      before._with(
        status: ManualNightStatus.saving,
        timesInvalid: before.timesInvalid,
        taken: before.taken,
      ),
    );
    final result = await _delete(editing.day);
    if (result.isOk) {
      unawaited(
        _analytics.nightDelete(editing.source, NightDeleteWhere.journal),
      );
    }
    if (isClosed) return;
    emit(
      result.isOk
          ? state._with(status: ManualNightStatus.deleted)
          : before._with(
              timesInvalid: before.timesInvalid,
              taken: before.taken,
              failed: true,
            ),
    );
  }

  /// Shows [next] with what is wrong with its times, then looks up whether
  /// its day already holds another night. On the same day the night found
  /// before stays shown meanwhile.
  Future<void> _check(ManualNightState next) async {
    final times = next.times;
    emit(
      next._with(
        timesInvalid: checkManualNight(times, _now()),
        taken: next.day == state.day ? state.taken : null,
      ),
    );
    final day = DateTime.utc(times.wake.year, times.wake.month, times.wake.day);
    // Counted first, so a lookup still running for another day is dropped.
    final check = ++_dayCheck;
    if (day == next.editing?.day) return;
    final found = await _getNight(day);
    if (isClosed || check != _dayCheck) return;
    emit(
      state._with(timesInvalid: state.timesInvalid, taken: found.valueOrNull),
    );
  }
}
