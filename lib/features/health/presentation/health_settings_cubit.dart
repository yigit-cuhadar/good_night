import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/health_usecases.dart';

class HealthSettingsState extends Equatable {
  const HealthSettingsState({this.status, this.busy = false, this.failure});

  /// Null until loaded, and when it could not be read.
  final HealthStatus? status;

  /// Connecting: the platform's sheet and the first import.
  final bool busy;

  /// The last load, connect or open that failed; a new one replaces it.
  final Failure? failure;

  @override
  List<Object?> get props => [status, busy, failure];
}

/// Settings › Health: where the import stands, connecting the health store
/// and opening its app.
class HealthSettingsCubit extends Cubit<HealthSettingsState> {
  HealthSettingsCubit(this._status, this._connect, this._openApp)
    : super(const HealthSettingsState());

  final GetHealthStatus _status;
  final ConnectHealth _connect;
  final OpenHealthApp _openApp;

  Future<void> load() async {
    final result = await _status();
    if (isClosed) return;
    emit(
      HealthSettingsState(
        status: result.valueOrNull ?? state.status,
        failure: result.failureOrNull,
      ),
    );
  }

  Future<void> connect() async {
    if (state.busy) return;
    emit(HealthSettingsState(status: state.status, busy: true));
    final result = await _connect();
    if (isClosed) return;
    emit(
      HealthSettingsState(
        status: result.valueOrNull ?? state.status,
        failure: result.failureOrNull,
      ),
    );
  }

  Future<void> openHealthApp() async {
    final result = await _openApp();
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(HealthSettingsState(status: state.status, failure: failure));
    }
  }
}
