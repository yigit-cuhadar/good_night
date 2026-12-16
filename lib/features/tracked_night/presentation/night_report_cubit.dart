import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;

import '../../analytics/domain/analytics.dart';
import '../../health/domain/day_activity.dart';
import '../../health/domain/health_usecases.dart';
import '../../night/domain/night_tag.dart';
import '../../night/domain/night_usecases.dart';

import '../../night/domain/night.dart';
import '../../review/domain/review_usecases.dart';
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
    this.tagOrder = NightTag.values,
    this.workouts = const [],
    this.failedTagSaves = 0,
    this.reviewMoment,
  });

  final NightReportStatus status;
  final Night? night;

  /// The report opens for the first time: it replays the night.
  final bool replay;

  /// What a wearable measured; empty for other nights.
  final SleepVitals vitals;

  /// Counts deletes that failed; each new one is told once.
  final int failedDeletes;

  /// The order the tags show in: onboarding's picks first.
  final List<NightTag> tagOrder;

  /// When the health store's workouts of the day before began.
  final List<DateTime> workouts;

  /// When those that began before the night did, on the local clock.
  List<DateTime> get eveningWorkouts => [
    for (final w in workouts)
      if (night == null || w.isBefore(night!.start)) w.toLocal(),
  ];

  /// Counts tag changes that could not be saved; each is told once.
  final int failedTagSaves;

  /// A kept tracked night's report, once its replay is over: a moment the
  /// review prompt may ask at.
  final NightReviewMoment? reviewMoment;

  NightReportState copyWith({
    NightReportStatus? status,
    bool? replay,
    int? failedDeletes,
    List<NightTag>? tagOrder,
    List<DateTime>? workouts,
    int? failedTagSaves,
    NightReviewMoment? reviewMoment,
  }) => NightReportState(
    status: status ?? this.status,
    night: night,
    replay: replay ?? this.replay,
    vitals: vitals,
    failedDeletes: failedDeletes ?? this.failedDeletes,
    tagOrder: tagOrder ?? this.tagOrder,
    workouts: workouts ?? this.workouts,
    failedTagSaves: failedTagSaves ?? this.failedTagSaves,
    reviewMoment: reviewMoment ?? this.reviewMoment,
  );

  @override
  List<Object?> get props => [
    status,
    night,
    replay,
    vitals,
    failedDeletes,
    tagOrder,
    workouts,
    failedTagSaves,
    reviewMoment,
  ];
}

/// The report of the night of [day], with the tags in their order and the
/// health store's workouts of the evening before. A night that was not
/// kept comes as [ended] and is shown as it is; only a kept night can be
/// deleted or have its tags changed. A kept night's replay ends in its
/// review moment. Its first showing logs `report_open`, `first` when it
/// replays.
class NightReportCubit extends Cubit<NightReportState> {
  NightReportCubit(
    this.day,
    this.ended,
    this._watchNights,
    this._markReportSeen,
    this._vitals,
    this._deleteNight,
    this._pickedTags,
    this._setTags,
    this._activity,
    this._reviewMoment,
    this._analytics,
  ) : super(const NightReportState());

  final DateTime day;
  final EndedNight? ended;
  final WatchNightsSince _watchNights;
  final MarkReportSeen _markReportSeen;
  final GetNightVitals _vitals;
  final DeleteNightAndSounds _deleteNight;
  final GetPickedTags _pickedTags;
  final SetNightTags _setTags;
  final ReadDayActivity _activity;
  final GetNightReviewMoment _reviewMoment;
  final Analytics _analytics;
  List<NightTag>? _tagOrder;
  List<DateTime>? _workouts;
  var _updates = 0;
  bool? _replay;
  StreamSubscription<List<Night>>? _subscription;

  void start() {
    unawaited(_readTagsAndWorkouts());
    if (ended case EndedNight(saved: false, :final night)) {
      unawaited(_analytics.reportOpen(night.source, first: true));
      return emit(
        NightReportState(
          status: NightReportStatus.ready,
          night: night,
          replay: true,
          tagOrder: _tagOrder ?? NightTag.values,
          workouts: _workouts ?? const [],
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
      unawaited(_analytics.reportOpen(night.source, first: replay));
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
        tagOrder: state.tagOrder,
        workouts: state.workouts,
        failedTagSaves: state.failedTagSaves,
        reviewMoment: state.reviewMoment,
      ),
    );
  }

  /// The tags' order, and the workouts that began the day before [day];
  /// none when they cannot be read.
  Future<void> _readTagsAndWorkouts() async {
    final order = tagOrder((await _pickedTags()).valueOrNull ?? const {});
    final evening = DateTime.utc(day.year, day.month, day.day - 1);
    final activity = (await _activity((first: evening, last: evening)))
        .valueOrNull;
    if (isClosed) return;
    _tagOrder = order;
    _workouts = [
      for (final a in activity ?? const <DayActivity>[])
        for (final w in a.workouts) w.start,
    ];
    emit(state.copyWith(tagOrder: _tagOrder, workouts: _workouts));
  }

  /// Saves [tags] as the night's; only for a kept night shown from the
  /// store. The store's next list shows them.
  Future<void> setTags(Set<NightTag> tags) async {
    if (state.status != NightReportStatus.ready || !(ended?.saved ?? true)) {
      return;
    }
    final saved = await _setTags((day: day, tags: tags));
    if (isClosed || saved.isOk) return;
    emit(state.copyWith(failedTagSaves: state.failedTagSaves + 1));
  }

  /// The replay ended or was skipped; a kept night's report is then a
  /// review moment.
  Future<void> replayed() async {
    _replay = false;
    emit(state.copyWith(replay: false));
    final night = state.night;
    if (night == null || !(ended?.saved ?? true)) return;
    final moment = (await _reviewMoment(night)).valueOrNull;
    if (isClosed || moment == null) return;
    emit(state.copyWith(reviewMoment: moment));
  }

  /// Deletes the night shown, with its sounds and log. Only a night shown
  /// from the store: one that was not kept, or a delete under way, is left
  /// alone.
  Future<void> delete() async {
    if (state.status != NightReportStatus.ready || !(ended?.saved ?? true)) {
      return;
    }
    final source = state.night!.source;
    emit(state.copyWith(status: NightReportStatus.deleting));
    final result = await _deleteNight(day);
    if (result.isOk) {
      unawaited(_analytics.nightDelete(source, NightDeleteWhere.report));
    }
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
