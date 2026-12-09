import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../soundscape/domain/soundscape_usecases.dart';

enum MainSoundsStatus {
  /// Looking whether the main theme is on the device; nothing shows yet.
  checking,

  /// Downloading it: the opening holds on its first frame (DL1 A).
  waiting,

  /// The download failed (DL2 B): [MainSoundsState.offline] says whether
  /// for want of a connection.
  failed,

  /// On the device: the onboarding may start.
  ready,
}

class MainSoundsState extends Equatable {
  const MainSoundsState({
    this.status = MainSoundsStatus.checking,
    this.landed = 0,
    this.late = false,
    this.offline = true,
  });

  final MainSoundsStatus status;

  /// The share of the bytes landed, 0 to 1.
  final double landed;

  /// The wait has passed [MainSoundsCubit.lateAfter]: its line of copy
  /// shows.
  final bool late;

  /// The last failure was the connection's; otherwise Storage answered
  /// without the sounds (no catalog, refused).
  final bool offline;

  MainSoundsState copyWith({
    MainSoundsStatus? status,
    double? landed,
    bool? late,
    bool? offline,
  }) => MainSoundsState(
    status: status ?? this.status,
    landed: landed ?? this.landed,
    late: late ?? this.late,
    offline: offline ?? this.offline,
  );

  @override
  List<Object?> get props => [status, landed, late, offline];
}

/// The onboarding's gate (DL1 A, DL2 B): it starts only once the main
/// theme is on the device. Already there, it is ready at once; else it
/// waits for the download. A failed one is tried again with [retry], by
/// itself as the device connects again, and every [retryEvery] while it
/// shows, as nothing else would bring a missing catalog.
class MainSoundsCubit extends Cubit<MainSoundsState> {
  MainSoundsCubit(
    this._prepare,
    this._connection, {
    this.retryEvery = const Duration(seconds: 30),
  }) : super(const MainSoundsState());

  /// A wait longer than this says what it waits for.
  static const lateAfter = Duration(seconds: 2);

  final Duration retryEvery;
  final PrepareMainTheme _prepare;
  final WatchConnectionBack _connection;
  StreamSubscription<double>? _download;
  StreamSubscription<void>? _back;
  Timer? _late;
  Timer? _again;

  /// Closed or closing: nothing is tried or emitted any more.
  var _closing = false;
  bool get _gone => _closing || isClosed;

  void start() {
    _late = Timer(lateAfter, () {
      if (_gone || state.status == MainSoundsStatus.ready) return;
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
    if (_gone || state.status != MainSoundsStatus.failed) return;
    emit(state.copyWith(status: MainSoundsStatus.waiting));
    _run();
  }

  void _run() {
    _again?.cancel();
    unawaited(_back?.cancel());
    _back = null;
    _download = _prepare().listen(
      (landed) {
        if (_gone) return;
        emit(state.copyWith(status: MainSoundsStatus.waiting, landed: landed));
      },
      onError: (Object error) {
        Log.e('onboarding', 'Main theme not downloaded', error);
        if (_gone) return;
        emit(
          state.copyWith(
            status: MainSoundsStatus.failed,
            offline: error is NetworkFailure,
          ),
        );
        _back = _connection().listen((_) => retry());
        _again = Timer(retryEvery, retry);
      },
      onDone: () {
        _late?.cancel();
        if (_gone) return;
        emit(state.copyWith(status: MainSoundsStatus.ready, landed: 1));
      },
      cancelOnError: true,
    );
  }

  @override
  Future<void> close() async {
    _closing = true;
    _late?.cancel();
    _again?.cancel();
    await _download?.cancel();
    await _back?.cancel();
    return super.close();
  }
}
