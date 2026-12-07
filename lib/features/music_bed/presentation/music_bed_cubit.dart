import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/music_bed_usecases.dart';

class MusicBedState extends Equatable {
  const MusicBedState({
    this.started = false,
    this.muted = false,
    this.listening = false,
  });

  /// Between [MusicBedCubit.start] and [MusicBedCubit.stop].
  final bool started;

  /// The mute button's state; it stays across steps.
  final bool muted;

  /// The listening demo's microphone is open (D5 A).
  final bool listening;

  /// Whether the bed should be heard while the app is in front.
  bool get audible => started && !muted && !listening;

  MusicBedState copyWith({bool? started, bool? muted, bool? listening}) =>
      MusicBedState(
        started: started ?? this.started,
        muted: muted ?? this.muted,
        listening: listening ?? this.listening,
      );

  @override
  List<Object?> get props => [started, muted, listening];
}

/// The mute the user chose, kept for the app's run so the onboarding's
/// paywall, which creates its own [MusicBedCubit], starts as the flow left
/// it. Not kept across launches.
class MusicBedMute {
  var muted = false;
}

/// Onboarding's music bed: on from [start] to [stop], silent while muted,
/// while the listening demo listens and while the app is in the background.
/// Each change fades the bed in or out; the futures complete once the bed
/// has done so, so a step can await [fadeOut] before opening the
/// microphone. Closing the cubit stops the bed.
class MusicBedCubit extends Cubit<MusicBedState> {
  MusicBedCubit(this._play, this._stop, this._mute)
    : super(MusicBedState(muted: _mute.muted)) {
    _lifecycle = AppLifecycleListener(
      onHide: () => _setForeground(false),
      onShow: () => _setForeground(true),
    );
  }

  final PlayMusicBed _play;
  final StopMusicBed _stop;
  final MusicBedMute _mute;
  late final AppLifecycleListener _lifecycle;
  var _foreground = true;

  /// Whether the bed was last asked to play.
  var _playing = false;

  /// The queue of plays and stops: each runs after the one before has
  /// finished, so a stop never overtakes a play still starting.
  Future<void> _queue = Future.value();

  /// Fades the bed in, unless muted.
  Future<void> start() => _set(state.copyWith(started: true));

  /// Fades the bed out for the listening demo.
  Future<void> fadeOut() => _set(state.copyWith(listening: true));

  /// Brings the bed back after the listening demo.
  Future<void> fadeIn() => _set(state.copyWith(listening: false));

  Future<void> setMuted(bool muted) {
    _mute.muted = muted;
    return _set(state.copyWith(muted: muted));
  }

  /// Fades the bed out for good: the onboarding is over. The mute stays.
  Future<void> stop() => _set(MusicBedState(muted: state.muted));

  Future<void> _setForeground(bool foreground) {
    _foreground = foreground;
    return _sync();
  }

  Future<void> _set(MusicBedState next) {
    if (isClosed) return _queue;
    emit(next);
    return _sync();
  }

  /// Queues a play or stop that matches the state when its turn comes;
  /// completes once the bed has followed every change so far.
  Future<void> _sync() => _queue = _queue.then((_) async {
    final play = state.audible && _foreground && !isClosed;
    if (play == _playing) return;
    _playing = play;
    final what = play ? 'Play' : 'Stop';
    try {
      if (await (play ? _play() : _stop()) case Err(:final failure)) {
        Log.e('music_bed', what, failure);
      }
    } catch (e, s) {
      Log.e('music_bed', what, e, s);
    }
  });

  @override
  Future<void> close() async {
    _lifecycle.dispose();
    await super.close();
    await _sync();
  }
}
