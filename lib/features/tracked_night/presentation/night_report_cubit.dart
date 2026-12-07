import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;

import '../../health/domain/health_usecases.dart';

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
    this.vitals = const SleepVitals(),
    this.failedDeletes = 0,
  });

  final NightReportStatus status;
  final Night? night;

  /// The report opens for the first time: it replays the night.
  final bool replay;

  /// What a wearable measured; empty for other nights.
  final SleepVitals vitals;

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
    vitals: vitals,
    failedDeletes: failedDeletes ?? this.failedDeletes,
  );

  @override
  List<Object?> get props => [status, night, replay, vitals, failedDeletes];
}

/// The report of the night of [day]. A night that was not kept comes as
/// [ended] and is shown as it is; only a kept night can be deleted.
class NightReportCubit extends Cubit<NightReportState> {
  NightReportCubit(
    this.day,
    this.ended,
    this._watchNights,
    this._markReportSeen,
    this._vitals,
    this._deleteNight,
  ) : super(const NightReportState());

  final DateTime day;
  final EndedNight? ended;
  final WatchNightsSince _watchNights;
  final MarkReportSeen _markReportSeen;
  final GetNightVitals _vitals;
  final DeleteNightAndSounds _deleteNight;
  var _updates = 0;
  bool? _replay;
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

  bool get _deleting =>
      state.status == NightReportStatus.deleting ||
      state.status == NightReportStatus.deleted;

  Future<void> _onNights(List<Night> nights) async {
    final seen = ++_updates;
    // The night going away while it is deleted is not news.
    if (_deleting) return;
    final night = nights.where((n) => n.day == day).firstOrNull;
    if (night == null) {
      return emit(const NightReportState(status: NightReportStatus.missing));
    }
    final first = state.status == NightReportStatus.loading;
    // Decided once, on the first list with the night: only a measured
    // night replays, the phone's or a wearable's.
    if (_replay == null) {
      final replay = night.source != NightSource.manual && !night.reportSeen;
      _replay = replay;
      if (replay) unawaited(_markReportSeen(day));
    }
    final wearable =
        night.source == NightSource.health ||
        night.source == NightSource.merged;
    // A wearable's vitals come with a new import of its night.
    final vitals = !wearable
        ? const SleepVitals()
        : first || state.night != night
        ? (await _vitals(day)).valueOrNull ?? const SleepVitals()
        : state.vitals;
    // A newer list came while the vitals were read.
    if (isClosed || seen != _updates || _deleting) return;
    emit(
      NightReportState(
        status: NightReportStatus.ready,
        night: night,
        replay: state.status == NightReportStatus.ready
            ? state.replay
            : _replay!,
        vitals: vitals,
        failedDeletes: state.failedDeletes,
      ),
    );
  }

  /// The replay ended or was skipped.
  void replayed() {
    _replay = false;
    emit(state.copyWith(replay: false));
  }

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
