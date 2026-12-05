import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/sound_event.dart';
import '../domain/sound_usecases.dart';

/// [missing]: the night is not on this device; [failed]: it could not be
/// read.
enum NightSoundsStatus { loading, ready, missing, failed }

class NightSoundsState extends Equatable {
  const NightSoundsState({
    this.status = NightSoundsStatus.loading,
    this.night,
    this.events = const [],
    this.saveClips = true,
    this.filter,
    this.failure,
  });

  final NightSoundsStatus status;
  final Night? night;

  /// Every event of the night in night order, deleted clips included.
  final List<SoundEvent> events;

  /// Save clips is on now.
  final bool saveClips;

  /// The kind the list shows; null for all.
  final SoundKind? filter;

  /// The last delete that failed; a new one replaces it.
  final Failure? failure;

  /// A clip of the night was deleted: from then on the list holds only the
  /// clips left.
  bool get clipDeleted => events.any((e) => e.clipDeleted);

  /// The rows of the list, of the [filter]'s kind: every event, or once a
  /// clip was deleted, the clips left.
  List<SoundEvent> get listed => [
    for (final e in events)
      if ((e.playable || !clipDeleted) && (filter == null || e.kind == filter))
        e,
  ];

  /// The clips the list can play, in its order.
  List<SoundEvent> get clips => [
    for (final e in listed)
      if (e.playable) e,
  ];

  /// The night's clips that can be played.
  int get playableClips => events.where((e) => e.playable).length;

  /// The night's other sounds, counted under the list once a clip was
  /// deleted; 0 before.
  int get moreSounds => clipDeleted ? events.length - playableClips : 0;

  /// No clip of the night has a recording because clips are off.
  bool get clipsOff =>
      !saveClips && events.isNotEmpty && !events.any((e) => e.playable);

  NightSoundsState _with({
    NightSoundsStatus? status,
    Night? night,
    List<SoundEvent>? events,
    bool? saveClips,
    SoundKind? Function()? filter,
    Failure? failure,
  }) => NightSoundsState(
    status: status ?? this.status,
    night: night ?? this.night,
    events: events ?? this.events,
    saveClips: saveClips ?? this.saveClips,
    filter: filter == null ? this.filter : filter(),
    failure: failure ?? this.failure,
  );

  @override
  List<Object?> get props => [
    status,
    night,
    events,
    saveClips,
    filter,
    failure,
  ];
}

/// The sounds of the night of [day]: its events as they change, Save
/// clips, the kind filter, and deleting a clip with its Undo.
class NightSoundsCubit extends Cubit<NightSoundsState> {
  NightSoundsCubit(
    this.day,
    this._getNight,
    this._watchSounds,
    this._getSettings,
    this._delete,
    this._undo,
    this._finish,
  ) : super(const NightSoundsState());

  final DateTime day;
  final GetNight _getNight;
  final WatchNightSounds _watchSounds;
  final GetSoundSettings _getSettings;
  final DeleteClip _delete;
  final UndoDeleteClip _undo;
  final FinishDeleteClip _finish;
  StreamSubscription<List<SoundEvent>>? _subscription;

  Future<void> start() async {
    final night = await _getNight(day);
    final settings = await _getSettings();
    if (isClosed) return;
    if (night case Err(:final failure)) {
      return emit(
        NightSoundsState(
          status: failure is NotFoundFailure
              ? NightSoundsStatus.missing
              : NightSoundsStatus.failed,
        ),
      );
    }
    emit(
      state._with(
        night: night.valueOrNull,
        saveClips: (settings.valueOrNull ?? const SoundSettings()).saveClips,
      ),
    );
    _subscription = _watchSounds(day).listen(
      (events) =>
          emit(state._with(status: NightSoundsStatus.ready, events: events)),
      onError: (Object _) {
        if (state.status == NightSoundsStatus.loading) {
          emit(state._with(status: NightSoundsStatus.ready));
        }
      },
    );
  }

  void filter(SoundKind? kind) => emit(state._with(filter: () => kind));

  /// Deletes the clip of [event] at once; whether it was.
  Future<bool> delete(SoundEvent event) async {
    final result = await _delete(event);
    if (result case Err(:final failure) when !isClosed) {
      emit(state._with(failure: failure));
    }
    return result.isOk;
  }

  Future<void> undo(SoundEvent event) => _undo(event);

  /// The Undo is over: the clip's file and backup go. Runs after the page
  /// is closed too.
  Future<void> finish(SoundEvent event) => _finish(event);

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
