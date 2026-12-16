import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
import '../domain/backup_usecases.dart';

enum NightDataAction { export, deleteAll }

class NightDataState extends Equatable {
  const NightDataState({
    this.running,
    this.failed,
    this.failures = 0,
    this.deletions = 0,
  });

  /// What runs now; null while idle. Nothing else starts meanwhile.
  final NightDataAction? running;

  /// What failed last and how many times anything failed, so each failure
  /// says so once.
  final NightDataAction? failed;
  final int failures;

  /// How many times every night was deleted, so each says so once.
  final int deletions;

  NightDataState _with({
    NightDataAction? running,
    NightDataAction? failed,
    int? failures,
    int? deletions,
  }) => NightDataState(
    running: running,
    failed: failed ?? this.failed,
    failures: failures ?? this.failures,
    deletions: deletions ?? this.deletions,
  );

  @override
  List<Object?> get props => [running, failed, failures, deletions];
}

/// Settings' Export my nights and Delete all nights (Studio › AD1 C,
/// AD2 A).
class NightDataCubit extends Cubit<NightDataState> {
  NightDataCubit(this._export, this._deleteAll, this._analytics)
    : super(const NightDataState());

  final ExportNights _export;
  final DeleteAllNights _deleteAll;
  final Analytics _analytics;

  Future<void> export() => _run(NightDataAction.export, _export);

  /// Call once the user confirmed.
  Future<void> deleteAll() => _run(NightDataAction.deleteAll, _deleteAll);

  Future<void> _run(
    NightDataAction action,
    UseCase<void, NoParams> useCase,
  ) async {
    if (state.running != null) return;
    emit(state._with(running: action));
    final result = await useCase(const NoParams());
    if (isClosed) return;
    if (result case Err(:final failure)) {
      Log.e('backup', '${action.name} failed: ${failure.message}');
      emit(state._with(failed: action, failures: state.failures + 1));
    } else if (action == NightDataAction.deleteAll) {
      emit(state._with(deletions: state.deletions + 1));
    } else {
      unawaited(_analytics.dataExport());
      emit(state._with());
    }
  }
}
