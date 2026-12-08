import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/backup_usecases.dart';

enum NightDataAction { export, deleteAll }

class NightDataState extends Equatable {
  const NightDataState({this.running, this.failed, this.failures = 0});

  /// What runs now; null while idle. Another waits for it.
  final NightDataAction? running;

  /// What failed last and how many times anything failed, so each failure
  /// says so once.
  final NightDataAction? failed;
  final int failures;

  @override
  List<Object?> get props => [running, failed, failures];
}

/// Settings' Export my nights and Delete all nights (Studio › AD1 C,
/// AD2 A).
class NightDataCubit extends Cubit<NightDataState> {
  NightDataCubit(this._export, this._deleteAll) : super(const NightDataState());

  final ExportNights _export;
  final DeleteAllNights _deleteAll;

  Future<void> export() => _run(NightDataAction.export, _export);

  /// Call once the user confirmed.
  Future<void> deleteAll() => _run(NightDataAction.deleteAll, _deleteAll);

  Future<void> _run(
    NightDataAction action,
    UseCase<void, NoParams> useCase,
  ) async {
    if (state.running != null) return;
    emit(
      NightDataState(
        running: action,
        failed: state.failed,
        failures: state.failures,
      ),
    );
    final result = await useCase(const NoParams());
    if (isClosed) return;
    if (result case Err(:final failure)) {
      Log.e('backup', '${action.name} failed: ${failure.message}');
      emit(NightDataState(failed: action, failures: state.failures + 1));
    } else {
      emit(NightDataState(failed: state.failed, failures: state.failures));
    }
  }
}
