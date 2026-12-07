import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../alarm/domain/alarm_usecases.dart';
import '../domain/night_usecases.dart';
import '../domain/sleep_targets.dart';

class SleepSettingsState extends Equatable {
  const SleepSettingsState({
    this.targets,
    this.bedTime,
    this.failure,
    this.reading = false,
  });

  /// Null until known.
  final UserTargets? targets;

  /// The target bed time, minutes after midnight; null until known.
  final int? bedTime;

  /// The last read or save that failed; cleared when a save starts.
  final Failure? failure;

  /// [failure] is from reading the targets, not from saving them.
  final bool reading;

  /// [failure] given as a function replaces the last failure, null
  /// included, with [reading] beside it.
  SleepSettingsState copyWith({
    UserTargets? targets,
    int? bedTime,
    Failure? Function()? failure,
    bool reading = false,
  }) => SleepSettingsState(
    targets: targets ?? this.targets,
    bedTime: bedTime ?? this.bedTime,
    failure: failure == null ? this.failure : failure(),
    reading: failure == null ? this.reading : reading,
  );

  @override
  List<Object?> get props => [targets, bedTime, failure, reading];
}

/// Settings › Sleep: the sleep goal and wake time as stored, and the
/// target bed time they and Settings' smart window give, both followed so
/// a change from anywhere shows at once. A pick is saved and shows when
/// the store gives it back; one that fails to save leaves the stored
/// targets shown.
class SleepSettingsCubit extends Cubit<SleepSettingsState> {
  SleepSettingsCubit(this._watchTargets, this._watchBedTime, this._save)
    : super(const SleepSettingsState());

  final WatchSleepTargets _watchTargets;
  final WatchTargetBedTime _watchBedTime;
  final SaveSleepTargets _save;
  StreamSubscription<UserTargets>? _targets;
  StreamSubscription<int>? _bedTime;

  void start() {
    _targets ??= _watchTargets().listen(
      (targets) => emit(state.copyWith(targets: targets)),
      onError: (Object error) => emit(
        state.copyWith(failure: () => UnknownFailure('$error'), reading: true),
      ),
    );
    // A failed read keeps the bed time shown.
    _bedTime ??= _watchBedTime().listen(
      (bed) => emit(state.copyWith(bedTime: bed)),
      onError: (Object _) {},
    );
  }

  Future<void> setGoal(Duration goal) => _pick(
    (t) => UserTargets(goalMinutes: goal.inMinutes, wakeTime: t.wakeTime),
  );

  /// [wake] in minutes after local midnight.
  Future<void> setWake(int wake) =>
      _pick((t) => UserTargets(goalMinutes: t.goalMinutes, wakeTime: wake));

  Future<void> _pick(UserTargets Function(UserTargets) change) async {
    final before = state.targets;
    if (before == null) return;
    final after = change(before);
    if (after == before) return;
    if (state.failure != null) emit(state.copyWith(failure: () => null));
    final result = await _save(after);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(state.copyWith(failure: () => failure));
    }
  }

  @override
  Future<void> close() async {
    await _targets?.cancel();
    await _bedTime?.cancel();
    return super.close();
  }
}
