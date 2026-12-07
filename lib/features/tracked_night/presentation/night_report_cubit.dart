import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../../sounds/domain/sound_usecases.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';

/// [deleting] and [deleted] keep showing the night until the report is
/// left.
enum NightReportStatus { loading, ready, missing, deleting, deleted }

class NightReportState extends Equatable {
  const NightReportState({
    this.status = NightReportStatus.loading,
    this.night,
    this.replay = false,
    this.failedDeletes = 0,
  });

  final NightReportStatus status;
  final Night? night;

  /// The report opens for the first time: it replays the night.
  final bool replay;

  /// Counts deletes that failed; each new one is told once.
  final int failedDeletes;

  NightReportState copyWith({
    NightReportStatus? status,
    bool? replay,
    int? failedDeletes,
  }) => NightReportState(
    status: status ?? this.status,
    night: night,
    replay: replay ?? this.replay,
    failedDeletes: failedDeletes ?? this.failedDeletes,
  );

  @override
  List<Object?> get props => [status, night, replay, failedDeletes];
}

/// The report of the night of [day]. A night that was not kept comes as
/// [ended] and is shown as it is; only a kept night can be deleted.
class NightReportCubit extends Cubit<NightReportState> {
  NightReportCubit(
    this.day,
    this.ended,
    this._watchNights,
    this._markReportSeen,
    this._deleteNight,
  ) : super(const NightReportState());

  final DateTime day;
  final EndedNight? ended;
  final WatchNightsSince _watchNights;
  final MarkReportSeen _markReportSeen;
  final DeleteNightAndSounds _deleteNight;
  StreamSubscription<List<Night>>? _subscription;

  void start() {
    if (ended case EndedNight(saved: false, :final night)) {
      return emit(
        NightReportState(
          status: NightReportStatus.ready,
          night: night,
          replay: true,
        ),
      );
    }
    _subscription = _watchNights(day).listen(
      _onNights,
      onError: (Object _) {
        if (state.night == null) {
          emit(const NightReportState(status: NightReportStatus.missing));
        }
      },
    );
  }

  void _onNights(List<Night> nights) {
    // The night going away while it is deleted is not news.
    if (state.status
        case NightReportStatus.deleting || NightReportStatus.deleted) {
      return;
    }
    final night = nights.where((n) => n.day == day).firstOrNull;
    if (night == null) {
      return emit(const NightReportState(status: NightReportStatus.missing));
    }
    final first = state.status == NightReportStatus.loading;
    // Only a measured night replays.
    final replay = first
        ? night.source == NightSource.phone && !night.reportSeen
        : state.replay;
    if (first && replay) unawaited(_markReportSeen(day));
    emit(
      NightReportState(
        status: NightReportStatus.ready,
        night: night,
        replay: replay,
        failedDeletes: state.failedDeletes,
      ),
    );
  }

  /// The replay ended or was skipped.
  void replayed() => emit(state.copyWith(replay: false));

  /// Deletes the night shown, with its sounds and log. Only a night shown
  /// from the store: one that was not kept, or a delete under way, is left
  /// alone.
  Future<void> delete() async {
    if (state.status != NightReportStatus.ready || !(ended?.saved ?? true)) {
      return;
    }
    emit(state.copyWith(status: NightReportStatus.deleting));
    final result = await _deleteNight(day);
    if (isClosed) return;
    emit(
      result.isOk
          ? state.copyWith(status: NightReportStatus.deleted)
          : state.copyWith(
              status: NightReportStatus.ready,
              failedDeletes: state.failedDeletes + 1,
            ),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
