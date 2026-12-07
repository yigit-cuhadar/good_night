import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../../core/widgets/clip_sheet.dart';
import '../domain/sound_event.dart';
import '../domain/sound_usecases.dart';

class ClipSheetState extends Equatable {
  const ClipSheetState({
    required this.index,
    this.file,
    this.waveform = const [],
    this.playback = const ClipPlayback(),
    this.failure,
  });

  /// Which of the clips plays.
  final int index;

  /// The clip's file, null while loading or when it cannot be played.
  final String? file;
  final List<double> waveform;
  final ClipPlayback playback;

  /// Why the clip cannot be played.
  final Failure? failure;

  @override
  List<Object?> get props => [index, file, waveform, playback, failure];
}

/// Plays [clips] one at a time in a sheet, starting at [start]: each
/// plays as it opens; previous and next move through the list, and
/// closing stops it.
class ClipSheetCubit extends Cubit<ClipSheetState> {
  ClipSheetCubit(
    this.clips,
    int start,
    this._load,
    this._play,
    this._pause,
    this._resume,
    this._stop,
    this._watch,
  ) : super(ClipSheetState(index: start));

  final List<SoundEvent> clips;
  final LoadClip _load;
  final PlayClip _play;
  final PauseClip _pause;
  final ResumeClip _resume;
  final StopClip _stop;
  final WatchClipPlayback _watch;
  StreamSubscription<ClipPlayback>? _subscription;

  SoundEvent get clip => clips[state.index];
  bool get hasPrevious => state.index > 0;
  bool get hasNext => state.index < clips.length - 1;

  Future<void> start() {
    _subscription = _watch().listen((playback) {
      if (state.file != null) {
        emit(
          ClipSheetState(
            index: state.index,
            file: state.file,
            waveform: state.waveform,
            playback: playback,
          ),
        );
      }
    });
    return _open(state.index);
  }

  Future<void> previous() async {
    if (hasPrevious) await _open(state.index - 1);
  }

  Future<void> next() async {
    if (hasNext) await _open(state.index + 1);
  }

  /// Pauses a clip that plays; plays one that is paused, or from its start
  /// once it has ended.
  Future<void> playPause() async {
    final file = state.file;
    if (file == null) return;
    final playback = state.playback;
    if (playback.playing) {
      await _pause();
    } else if (playback.position == Duration.zero ||
        playback.position >= playback.length) {
      await _play(file);
    } else {
      await _resume();
    }
  }

  Future<void> _open(int index) async {
    await _stop();
    if (isClosed) return;
    emit(ClipSheetState(index: index));
    final loaded = await _load((event: clips[index], bars: GnClipSheet.bars));
    // Moved on meanwhile.
    if (isClosed || state.index != index) return;
    switch (loaded) {
      case Ok(:final value):
        emit(
          ClipSheetState(
            index: index,
            file: value.file,
            waveform: value.waveform,
          ),
        );
        final played = await _play(value.file);
        if (played case Err(:final failure) when !isClosed) {
          emit(ClipSheetState(index: index, failure: failure));
        }
      case Err(:final failure):
        emit(ClipSheetState(index: index, failure: failure));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await _stop();
    return super.close();
  }
}
