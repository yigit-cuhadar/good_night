import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../night/domain/night_usecases.dart';
import '../domain/sound_event.dart';
import '../domain/sound_groups.dart';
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

  /// A clip of a row was deleted: from then on the list holds only the
  /// clips left. Quiet noise's, in no row, do not count.
  bool get clipDeleted => groups.any((g) => g.events.any((e) => e.clipDeleted));

  /// Every row the night has ([groupSounds]), whatever the filter.
  List<SoundGroup> get groups => groupSounds(events);

  /// The rows of the list, of the [filter]'s kind: every group, or once a
  /// clip was deleted, those with a clip left.
  List<SoundGroup> get listed => [
    for (final g in groups)
      if ((g.playable || !clipDeleted) && (filter == null || g.kind == filter))
        g,
  ];

  /// The [filter]'s kind when it lists no row.
  SoundKind? get emptyFilter =>
      filter != null && listed.isEmpty ? filter : null;

  /// The night has a row of the [filter]'s kind, listed or not: an
  /// [emptyFilter] then lost its clips rather than heard none.
  bool get filterHeard => groups.any((g) => g.kind == filter);

  /// The clips the list can play, one per row, in its order.
  List<SoundEvent> get clips => [for (final g in listed) ?g.best];

  /// The night's rows with a clip to play.
  int get playableClips => groups.where((g) => g.playable).length;

  /// The night's other rows, counted under the list once a clip was
  /// deleted; 0 before.
  int get moreSounds => clipDeleted ? groups.length - playableClips : 0;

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

  /// Deletes the clips of [group] at once; whether they were.
  Future<bool> delete(SoundGroup group) async {
    final result = await _delete(group.clips);
    if (result case Err(:final failure) when !isClosed) {
      emit(state._with(failure: failure));
    }
    return result.isOk;
  }

  Future<void> undo(SoundGroup group) => _undo(group.clips);

  /// The Undo is over: the clips' files and backup go. Runs after the page
  /// is closed too.
  Future<void> finish(SoundGroup group) => _finish(group.clips);

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
