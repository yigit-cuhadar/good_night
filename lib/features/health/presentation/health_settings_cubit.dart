import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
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

/// Settings › Health: where the import stands, read again after every
/// import, connecting the health store and opening its app.
class HealthSettingsCubit extends Cubit<HealthSettingsState> {
  HealthSettingsCubit(this._status, this._connect, this._openApp, this._imports)
    : super(const HealthSettingsState());

  final GetHealthStatus _status;
  final ConnectHealth _connect;
  final OpenHealthApp _openApp;
  final WatchHealthImports _imports;
  StreamSubscription<void>? _subscription;

  /// Loads the status now and after each import.
  Future<void> start() {
    _subscription ??= _imports().listen((_) {
      if (!state.busy) unawaited(load());
    });
    return load();
  }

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
    final result = await _connect(PermissionWhere.settings);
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

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
