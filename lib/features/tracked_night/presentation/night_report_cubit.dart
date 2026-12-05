import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';

enum NightReportStatus { loading, ready, missing }

class NightReportState extends Equatable {
  const NightReportState({
    this.status = NightReportStatus.loading,
    this.night,
    this.replay = false,
  });

  final NightReportStatus status;
  final Night? night;

  /// The report opens for the first time: it replays the night.
  final bool replay;

  @override
  List<Object?> get props => [status, night, replay];
}

/// The report of the night of [day]. A night that was not kept comes as
/// [ended] and is shown as it is.
class NightReportCubit extends Cubit<NightReportState> {
  NightReportCubit(
    this.day,
    this.ended,
    this._watchNights,
    this._markReportSeen,
  ) : super(const NightReportState());

  final DateTime day;
  final EndedNight? ended;
  final WatchNightsSince _watchNights;
  final MarkReportSeen _markReportSeen;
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
      ),
    );
  }

  /// The replay ended or was skipped.
  void replayed() => emit(
    NightReportState(status: state.status, night: state.night, replay: false),
  );

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
