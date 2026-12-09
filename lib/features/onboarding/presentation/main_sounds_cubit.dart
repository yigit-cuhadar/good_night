import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../soundscape/domain/soundscape_usecases.dart';

enum MainSoundsStatus {
  /// Looking whether the main theme is on the device; nothing shows yet.
  checking,

  /// Downloading it: the opening holds on its first frame (DL1 A).
  waiting,

  /// No connection or a failed download (DL2 B).
  failed,

  /// On the device: the onboarding may start.
  ready,
}

class MainSoundsState extends Equatable {
  const MainSoundsState({
    this.status = MainSoundsStatus.checking,
    this.landed = 0,
    this.late = false,
  });

  final MainSoundsStatus status;

  /// The share of the bytes landed, 0 to 1.
  final double landed;

  /// The wait has passed [MainSoundsCubit.lateAfter]: its line of copy
  /// shows.
  final bool late;

  MainSoundsState copyWith({
    MainSoundsStatus? status,
    double? landed,
    bool? late,
  }) => MainSoundsState(
    status: status ?? this.status,
    landed: landed ?? this.landed,
    late: late ?? this.late,
  );

  @override
  List<Object?> get props => [status, landed, late];
}

/// The onboarding's gate (DL1 A, DL2 B): it starts only once the main
/// theme is on the device. Already there, it is ready at once; else it
/// waits for the download, and a failed one is tried again with
/// [retry] or by itself as the device connects again.
class MainSoundsCubit extends Cubit<MainSoundsState> {
  MainSoundsCubit(this._prepare, this._connection)
    : super(const MainSoundsState());

  /// A wait longer than this says what it waits for.
  static const lateAfter = Duration(seconds: 2);

  final PrepareMainTheme _prepare;
  final WatchConnectionBack _connection;
  StreamSubscription<double>? _download;
  StreamSubscription<void>? _back;
  Timer? _late;

  void start() {
    _late = Timer(lateAfter, () {
      if (isClosed || state.status == MainSoundsStatus.ready) return;
      emit(
        state.copyWith(
          late: true,
          status: state.status == MainSoundsStatus.checking
              ? MainSoundsStatus.waiting
              : null,
        ),
      );
    });
    _run();
  }

  /// Tries the download again (Try again).
  void retry() {
    if (state.status != MainSoundsStatus.failed) return;
    emit(state.copyWith(status: MainSoundsStatus.waiting));
    _run();
  }

  void _run() {
    unawaited(_back?.cancel());
    _back = null;
    _download = _prepare().listen(
      (landed) => emit(
        state.copyWith(status: MainSoundsStatus.waiting, landed: landed),
      ),
      onError: (Object error) {
        Log.e('onboarding', 'Main theme not downloaded', error);
        emit(state.copyWith(status: MainSoundsStatus.failed));
        _back = _connection().listen((_) => retry());
      },
      onDone: () {
        _late?.cancel();
        emit(state.copyWith(status: MainSoundsStatus.ready, landed: 1));
      },
      cancelOnError: true,
    );
  }

  @override
  Future<void> close() async {
    _late?.cancel();
    await _download?.cancel();
    await _back?.cancel();
    return super.close();
  }
}
