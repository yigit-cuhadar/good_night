import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/alarm_entities.dart';
import '../domain/alarm_settings.dart';
import '../domain/alarm_usecases.dart';

class AlarmSettingsState extends Equatable {
  const AlarmSettingsState({
    this.settings,
    this.failure,
    this.unreadable = false,
    this.refused = false,
  });

  /// Null until loaded.
  final AlarmSettings? settings;

  /// The last load or save that failed; a new one replaces it.
  final Failure? failure;

  /// The saved settings could not be read: [settings] are the defaults.
  final bool unreadable;

  /// Alarms were refused, so Settings asks again.
  final bool refused;

  AlarmSettingsState _with({
    AlarmSettings? settings,
    Failure? failure,
    bool? unreadable,
  }) => AlarmSettingsState(
    settings: settings,
    failure: failure,
    unreadable: unreadable ?? false,
    refused: refused,
  );

  @override
  List<Object?> get props => [settings, failure, unreadable, refused];
}

/// Settings › Alarm: each pick is saved at once; one that fails to save
/// is taken back. Settings that cannot be read show the defaults, which
/// can still be picked and saved. Whether alarms were refused is read with
/// them and again by [checkAccess]; unknown counts as not refused.
class AlarmSettingsCubit extends Cubit<AlarmSettingsState> {
  AlarmSettingsCubit(this._get, this._save, this._access, this._allow)
    : super(const AlarmSettingsState());

  final GetAlarmSettings _get;
  final SaveAlarmSettings _save;
  final GetAlarmAccess _access;
  final AllowAlarms _allow;

  Future<void> load() async {
    final result = await _get();
    if (isClosed) return;
    emit(
      state._with(
        settings: result.valueOrNull ?? const AlarmSettings(),
        failure: result.failureOrNull,
        unreadable: !result.isOk,
      ),
    );
    await checkAccess();
  }

  Future<void> checkAccess() async {
    final access = await _access();
    if (isClosed) return;
    emit(
      AlarmSettingsState(
        settings: state.settings,
        failure: state.failure,
        unreadable: state.unreadable,
        refused: access.valueOrNull == AlarmAccess.denied,
      ),
    );
  }

  /// Asks again, or opens the system settings; their answer is read when
  /// the app comes back.
  Future<void> allowAlarms() async {
    if ((await _allow()).failureOrNull case final failure?) {
      Log.e('alarm', 'Could not ask for alarms: ${failure.message}');
    }
    await checkAccess();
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
    emit(state._with(settings: after, failure: state.failure));
    final result = await _save(after);
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(state._with(settings: before, failure: failure));
    }
  }
}
