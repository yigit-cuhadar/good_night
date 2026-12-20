import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../../capture/domain/capture_usecases.dart';
import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../../night/domain/sleep_targets.dart';
import '../../onboarding/domain/onboarding_usecases.dart';
import '../../onboarding/domain/sleep_plan.dart';
import '../../tracked_night/domain/tracked_night_usecases.dart';

class TonightState extends Equatable {
  TonightState({
    this.targets = defaultTargets,
    int? bedTime,
    this.nights = const [],
    this.measurement = (watch: PlanWatch.none, measured: Measured.phone),
    this.saveFailure,
  }) : bedTime = bedTime ?? defaultTargetBedTime;

  final UserTargets targets;

  /// The target bed time ([targetBedTime]), minutes after midnight.
  final int bedTime;

  /// Yesterday's and today's nights, newest first.
  final List<Night> nights;

  /// What measures tonight; the phone until it is read.
  final Measurement measurement;

  /// The last wake or bed pick that failed to save; cleared when a save
  /// starts.
  final Failure? saveFailure;

  /// Start sleep shows only while the phone can measure: a refused
  /// microphone leaves the watch or the Journal (WT A).
  bool get phoneMeasures => switch (measurement.measured) {
    Measured.phone || Measured.watchAndPhone => true,
    Measured.watch || Measured.journal => false,
  };

  TonightState copyWith({
    UserTargets? targets,
    int? bedTime,
    List<Night>? nights,
    Measurement? measurement,
    Failure? Function()? saveFailure,
  }) => TonightState(
    targets: targets ?? this.targets,
    bedTime: bedTime ?? this.bedTime,
    nights: nights ?? this.nights,
    measurement: measurement ?? this.measurement,
    saveFailure: saveFailure == null ? this.saveFailure : saveFailure(),
  );

  @override
  List<Object?> get props => [
    targets,
    bedTime,
    nights,
    measurement,
    saveFailure,
  ];
}

/// What Tonight needs: the sleep targets and the target bed time, both
/// followed as they or Settings' window change, and the last two days'
/// nights; and what measures tonight, read again by [checkMeasurement].
/// A wake or bed picked on the card is saved and shows when the store
/// gives it back; a bed moves the sleep goal, the wake staying (TT).
class TonightCubit extends Cubit<TonightState> {
  TonightCubit(
    this._watchTargets,
    this._watchBedTime,
    this._watchNights,
    this._measurement,
    this._allowMicrophone,
    this._saveTargets,
    this._saveBedTime, {
    this._now = DateTime.now,
  }) : super(TonightState());

  final WatchSleepTargets _watchTargets;
  final WatchTargetBedTime _watchBedTime;
  final WatchNightsSince _watchNights;
  final GetMeasurement _measurement;
  final AllowMicrophone _allowMicrophone;
  final SaveSleepTargets _saveTargets;
  final SaveTargetBedTime _saveBedTime;
  final DateTime Function() _now;
  StreamSubscription<List<Night>>? _nights;
  StreamSubscription<int>? _bedTime;
  StreamSubscription<UserTargets>? _targets;

  Future<void> start() async {
    final now = _now();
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
    await _nights?.cancel();
    // A failed read leaves Tonight on its plan without last night.
    _nights = _watchNights(DateTime.utc(now.year, now.month, now.day - 1))
        .listen(
          (nights) => emit(state.copyWith(nights: nights)),
          onError: (Object _) {},
        );
    await checkMeasurement();
  }

  /// Reads what measures tonight again, as on a return to the app after
  /// the microphone was allowed in the system settings.
  Future<void> checkMeasurement() async {
    final read = await _measurement();
    if (isClosed) return;
    if (read case Ok(:final value) when value != state.measurement) {
      emit(state.copyWith(measurement: value));
    }
  }

  /// "Allow the microphone": asks for it, or opens the system settings once
  /// refused; allowed here, Start sleep comes back at once.
  Future<void> allowMicrophone() async {
    if (await _allowMicrophone(PermissionWhere.tonight) case Err(
      :final failure,
    )) {
      Log.e('tonight', 'microphone not asked: ${failure.message}');
    }
    await checkMeasurement();
  }

  /// [wake] in minutes after local midnight.
  Future<void> setWake(int wake) async {
    final after = UserTargets(
      goalMinutes: state.targets.goalMinutes,
      wakeTime: wake,
    );
    if (after == state.targets) return;
    await _save(() => _saveTargets(after));
  }

  /// [bed] in minutes after local midnight.
  Future<void> setBed(int bed) async {
    if (bed == state.bedTime) return;
    await _save(() => _saveBedTime(bed));
  }

  Future<void> _save(Future<Result<void>> Function() save) async {
    if (state.saveFailure != null) {
      emit(state.copyWith(saveFailure: () => null));
    }
    final result = await save();
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(state.copyWith(saveFailure: () => failure));
    }
  }

  @override
  Future<void> close() async {
    await _nights?.cancel();
    await _bedTime?.cancel();
    await _targets?.cancel();
    return super.close();
  }
}
