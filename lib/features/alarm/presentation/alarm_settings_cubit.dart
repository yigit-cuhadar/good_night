import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../../analytics/domain/analytics.dart';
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

  /// Notifications were refused: the alarm rings only in the app, and
  /// Settings says so above it.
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
/// can still be picked and saved. Whether the alarm's notifications were
/// refused is read with them and again by [checkAccess]; unknown counts as
/// not refused.
class AlarmSettingsCubit extends Cubit<AlarmSettingsState> {
  AlarmSettingsCubit(
    this._get,
    this._save,
    this._access,
    this._openSettings,
    this._analytics,
  ) : super(const AlarmSettingsState());

  final GetAlarmSettings _get;
  final SaveAlarmSettings _save;
  final GetAlarmAccess _access;
  final OpenAlarmSettings _openSettings;
  final Analytics _analytics;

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

  /// Opens the app's page in the system settings, as iOS asks only once;
  /// the answer is read when the app comes back.
  Future<void> turnOnNotifications() async {
    if ((await _openSettings()).failureOrNull case final failure?) {
      Log.e('alarm', 'Settings did not open: ${failure.message}');
    }
  }

  Future<void> setSnooze(Duration snooze) => _pick(
    SettingKind.snooze,
    '${snooze.inMinutes}',
    (s) => s.copyWith(snooze: snooze),
  );

  /// Null is unlimited.
  Future<void> setSnoozeLimit(int? limit) => _pick(
    SettingKind.snoozeLimit,
    limit == null ? 'unlimited' : '$limit',
    (s) => s.copyWith(snoozeLimit: () => limit),
  );

  Future<void> setWindow(Duration window) => _pick(
    SettingKind.alarmWindow,
    window == AlarmSettings.off ? 'off' : '${window.inMinutes}',
    (s) => s.copyWith(window: window),
  );

  /// Saves [change] and logs [setting] picked as [option] once it is.
  Future<void> _pick(
    SettingKind setting,
    String option,
    AlarmSettings Function(AlarmSettings) change,
  ) async {
    final before = state.settings;
    if (before == null) return;
    final after = change(before);
    if (after == before) return;
    emit(state._with(settings: after, failure: state.failure));
    final result = await _save(after);
    if (result.isOk) unawaited(_analytics.settingChange(setting, option));
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(state._with(settings: before, failure: failure));
    }
  }
}
