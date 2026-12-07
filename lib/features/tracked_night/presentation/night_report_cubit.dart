import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;

import '../../health/domain/health_usecases.dart';

import '../../night/domain/night.dart';
import '../domain/ended_night.dart';
import '../domain/tracked_night_usecases.dart';

enum NightReportStatus { loading, ready, missing }

class NightReportState extends Equatable {
  const NightReportState({
    this.status = NightReportStatus.loading,
    this.night,
    this.replay = false,
    this.vitals = const SleepVitals(),
  });

  final NightReportStatus status;
  final Night? night;

  /// The report opens for the first time: it replays the night.
  final bool replay;

  /// What a wearable measured; empty for other nights.
  final SleepVitals vitals;

  @override
  List<Object?> get props => [status, night, replay, vitals];
}

/// The report of the night of [day]. A night that was not kept comes as
/// [ended] and is shown as it is.
class NightReportCubit extends Cubit<NightReportState> {
  NightReportCubit(
    this.day,
    this.ended,
    this._watchNights,
    this._markReportSeen,
    this._vitals,
  ) : super(const NightReportState());

  final DateTime day;
  final EndedNight? ended;
  final WatchNightsSince _watchNights;
  final MarkReportSeen _markReportSeen;
  final GetNightVitals _vitals;
  var _updates = 0;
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

  Future<void> _onNights(List<Night> nights) async {
    final seen = ++_updates;
    final night = nights.where((n) => n.day == day).firstOrNull;
    if (night == null) {
      return emit(const NightReportState(status: NightReportStatus.missing));
    }
    final first = state.status != NightReportStatus.ready;
    // Only a measured night replays: the phone's or a wearable's.
    final replay = first
        ? night.source != NightSource.manual && !night.reportSeen
        : state.replay;
    if (first && replay) unawaited(_markReportSeen(day));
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
    if (isClosed || seen != _updates) return;
    emit(
      NightReportState(
        status: NightReportStatus.ready,
        night: night,
        replay: first ? replay : state.replay,
        vitals: vitals,
      ),
    );
  }

  /// The replay ended or was skipped.
  void replayed() => emit(
    NightReportState(
      status: state.status,
      night: state.night,
      vitals: state.vitals,
    ),
  );

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
