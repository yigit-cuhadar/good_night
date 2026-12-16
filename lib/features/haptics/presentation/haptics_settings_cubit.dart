import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
import '../domain/haptics_usecases.dart';

class HapticsSettingsState extends Equatable {
  const HapticsSettingsState({this.on, this.failure});

  /// Null until read.
  final bool? on;

  /// The last save that failed; a new one replaces it.
  final Failure? failure;

  @override
  List<Object?> get props => [on, failure];
}

/// Settings › Haptics: the switch, saved at once and taken back when saving
/// fails.
class HapticsSettingsCubit extends Cubit<HapticsSettingsState> {
  HapticsSettingsCubit(this._watch, this._save, this._analytics)
    : super(const HapticsSettingsState());

  final WatchHapticsOn _watch;
  final SaveHapticsOn _save;
  final Analytics _analytics;
  StreamSubscription<bool>? _switch;

  /// A switch that cannot be read shows as on, as the app plays it.
  void start() => _switch ??= _watch().listen(
    (on) => emit(HapticsSettingsState(on: on, failure: state.failure)),
    onError: (Object error, StackTrace stack) {
      Log.e('haptics', 'switch not read', error, stack);
      emit(HapticsSettingsState(on: true, failure: state.failure));
    },
  );

  Future<void> setOn(bool on) async {
    final before = state.on;
    if (before == null || before == on) return;
    emit(HapticsSettingsState(on: on, failure: state.failure));
    final result = await _save(on);
    if (result.isOk) {
      unawaited(
        _analytics.settingChange(SettingKind.haptics, on ? 'on' : 'off'),
      );
    }
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(HapticsSettingsState(on: before, failure: failure));
    }
  }

  @override
  Future<void> close() async {
    await _switch?.cancel();
    return super.close();
  }
}
