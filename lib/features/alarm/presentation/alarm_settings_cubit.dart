import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/alarm_settings.dart';
import '../domain/alarm_usecases.dart';

class AlarmSettingsState extends Equatable {
  const AlarmSettingsState({
    this.settings,
    this.failure,
    this.unreadable = false,
  });

  /// Null until loaded.
  final AlarmSettings? settings;

  /// The last load or save that failed; a new one replaces it.
  final Failure? failure;

  /// The saved settings could not be read: [settings] are the defaults.
  final bool unreadable;

  @override
  List<Object?> get props => [settings, failure, unreadable];
}

/// Settings › Alarm: each pick is saved at once; one that fails to save
/// is taken back. Settings that cannot be read show the defaults, which
/// can still be picked and saved.
class AlarmSettingsCubit extends Cubit<AlarmSettingsState> {
  AlarmSettingsCubit(this._get, this._save) : super(const AlarmSettingsState());

  final GetAlarmSettings _get;
  final SaveAlarmSettings _save;

  Future<void> load() async {
    final result = await _get();
    if (isClosed) return;
    emit(
      AlarmSettingsState(
        settings: result.valueOrNull ?? const AlarmSettings(),
        failure: result.failureOrNull,
        unreadable: !result.isOk,
      ),
    );
  }

  Future<void> setSnooze(Duration snooze) =>
      _pick((s) => s.copyWith(snooze: snooze));

  Future<void> setSnoozeLimit(int? limit) =>
      _pick((s) => s.copyWith(snoozeLimit: () => limit));

  Future<void> setWindow(Duration window) =>
      _pick((s) => s.copyWith(window: window));

  Future<void> _pick(AlarmSettings Function(AlarmSettings) change) async {
    final before = state.settings;
    if (before == null) return;
    final after = change(before);
    if (after == before) return;
    emit(AlarmSettingsState(settings: after, failure: state.failure));
    final result = await _save(after);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(AlarmSettingsState(settings: before, failure: failure));
    }
  }
}
