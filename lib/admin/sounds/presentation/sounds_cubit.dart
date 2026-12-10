import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/sounds_overview.dart';
import '../domain/sounds_usecases.dart';

enum ResetStatus {
  idle,
  resetting,

  /// The last reset went through ([SoundsState.resetVersion]).
  done,
  failed,
}

class SoundsState extends Equatable {
  const SoundsState({
    this.overview,
    this.loadFailure,
    this.loading = false,
    this.resetStatus = ResetStatus.idle,
    this.resetFailure,
    this.resetVersion,
  });

  /// Null until first loaded.
  final SoundsOverview? overview;

  /// Why the last load failed; [overview] keeps the last loaded.
  final Failure? loadFailure;
  final bool loading;

  final ResetStatus resetStatus;

  /// Why the last reset failed, with [ResetStatus.failed].
  final Failure? resetFailure;

  /// The version the last reset left, with [ResetStatus.done].
  final int? resetVersion;

  bool get resetting => resetStatus == ResetStatus.resetting;

  /// Whether going back to Apple's model can be asked now.
  bool get canReset => switch (overview) {
    final overview? => !resetting && !overview.soundModel.builtinEverywhere,
    null => false,
  };

  SoundsState copyWith({
    SoundsOverview? overview,
    Failure? Function()? loadFailure,
    bool? loading,
    ResetStatus? resetStatus,
    Failure? resetFailure,
    int? resetVersion,
  }) => SoundsState(
    overview: overview ?? this.overview,
    loadFailure: loadFailure != null ? loadFailure() : this.loadFailure,
    loading: loading ?? this.loading,
    resetStatus: resetStatus ?? this.resetStatus,
    // The outcome of a reset belongs to its status and goes with it.
    resetFailure: resetStatus == null ? this.resetFailure : resetFailure,
    resetVersion: resetStatus == null ? this.resetVersion : resetVersion,
  );

  @override
  List<Object?> get props => [
    overview,
    loadFailure,
    loading,
    resetStatus,
    resetFailure,
    resetVersion,
  ];
}

/// The Sounds and model page: one load of everything, and going back to
/// Apple's model onto the version loaded, then a reload.
class SoundsCubit extends Cubit<SoundsState> {
  SoundsCubit({
    required this._loadSoundsOverview,
    required this._resetSoundModel,
  }) : super(const SoundsState());

  final LoadSoundsOverview _loadSoundsOverview;
  final ResetSoundModel _resetSoundModel;

  Future<void> load() async {
    if (state.loading) return;
    emit(state.copyWith(loading: true));
    final result = await _loadSoundsOverview(const NoParams());
    if (isClosed) return;
    switch (result) {
      case Ok(value: final overview):
        emit(
          state.copyWith(
            overview: overview,
            loading: false,
            loadFailure: () => null,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(loading: false, loadFailure: () => failure));
    }
  }

  /// Empties `sound_model` onto the loaded version, then reloads.
  Future<void> reset() async {
    final overview = state.overview;
    if (overview == null || !state.canReset) return;
    emit(state.copyWith(resetStatus: ResetStatus.resetting));
    final result = await _resetSoundModel(overview.soundModel.version);
    if (isClosed) return;
    switch (result) {
      case Ok(value: final version):
        emit(
          state.copyWith(resetStatus: ResetStatus.done, resetVersion: version),
        );
        await load();
      case Err(:final failure):
        emit(
          state.copyWith(
            resetStatus: ResetStatus.failed,
            resetFailure: failure,
          ),
        );
    }
  }
}
