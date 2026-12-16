import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/widgets/mood_slider.dart';
import '../../analytics/domain/analytics.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';

enum CheckInStatus { loading, editing, saving, done, failed }

class CheckInState extends Equatable {
  const CheckInState({
    this.status = CheckInStatus.loading,
    this.mood = MoodSlider.start,
    this.note = '',
    this.ended,
  });

  final CheckInStatus status;

  /// 1 to 5.
  final int mood;
  final String note;

  /// The night to report once [status] is done; with prefill, the stored
  /// night from the start.
  final EndedNight? ended;

  CheckInState copyWith({
    CheckInStatus? status,
    int? mood,
    String? note,
    EndedNight? ended,
  }) => CheckInState(
    status: status ?? this.status,
    mood: mood ?? this.mood,
    note: note ?? this.note,
    ended: ended ?? this.ended,
  );

  @override
  List<Object?> get props => [status, mood, note, ended];
}

/// Morning check-in. [_load] gives the night: at the end of the night the
/// analysis still running behind the check-in, later a stored night whose
/// answers it starts from ([prefill]).
class CheckInCubit extends Cubit<CheckInState> {
  CheckInCubit(
    this._load,
    this._checkIn,
    this._analytics, {
    this.prefill = false,
  }) : super(const CheckInState());

  final Future<Result<EndedNight>> Function() _load;
  final CheckInNight _checkIn;
  final Analytics _analytics;
  final bool prefill;
  late Future<Result<EndedNight>> _night;

  Future<void> start() async {
    _night = _load();
    if (!prefill) return emit(state.copyWith(status: CheckInStatus.editing));
    final result = await _night;
    if (isClosed) return;
    emit(switch (result) {
      Ok(:final value) => state.copyWith(
        status: CheckInStatus.editing,
        mood: value.night.mood,
        note: value.night.note,
        ended: value,
      ),
      Err() => state.copyWith(status: CheckInStatus.failed),
    });
  }

  void setMood(int mood) => emit(state.copyWith(mood: mood));

  void setNote(String note) => emit(state.copyWith(note: note));

  /// Keeps the answers and moves on to the report.
  Future<void> submit() => _finish(answer: true);

  /// Moves on to the report without answering.
  Future<void> skip() => _finish(answer: false);

  Future<void> _finish({required bool answer}) async {
    if (state.status == CheckInStatus.saving) return;
    emit(state.copyWith(status: CheckInStatus.saving));
    final loaded = await _night;
    if (isClosed) return;
    final Result<EndedNight> result = switch (loaded) {
      Err(:final failure) => Err(failure),
      Ok(:final value) when !answer => Ok(value),
      Ok(value: EndedNight(saved: true, :final night)) => (await _checkIn((
        day: night.day,
        mood: state.mood,
        note: state.note,
      ))).map((night) => EndedNight(night, saved: true)),
      // Not kept: the answers go with it to its report only.
      Ok(value: final ended) => Ok(
        EndedNight(
          ended.night.withCheckIn(
            mood: state.mood,
            note: state.note,
            updatedAt: ended.night.updatedAt,
          ),
          saved: false,
        ),
      ),
    };
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        unawaited(_analytics.checkIn(answered: answer));
        emit(state.copyWith(status: CheckInStatus.done, ended: value));
      case Err():
        // Try loading again on the next tap.
        if (loaded case Err()) _night = _load();
        emit(state.copyWith(status: CheckInStatus.failed));
    }
  }
}
