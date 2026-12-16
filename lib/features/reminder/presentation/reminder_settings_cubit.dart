import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';

import '../../analytics/domain/analytics.dart';
import '../../alarm/domain/alarm_usecases.dart';
import '../domain/bedtime_reminder_plan.dart';
import '../domain/reminder_settings.dart';
import '../domain/reminder_usecases.dart';

/// What failed last: reading the settings (the defaults show) or saving
/// a pick (taken back).
class ReminderSettingsError extends Equatable {
  const ReminderSettingsError(this.failure, {required this.reading});

  final Failure failure;
  final bool reading;

  @override
  List<Object?> get props => [failure, reading];
}

class ReminderSettingsState extends Equatable {
  const ReminderSettingsState({
    this.settings,
    this.bedTime,
    this.allowed,
    this.asked,
    this.error,
    this.refusedPrompt = false,
  });

  /// Null until loaded.
  final ReminderSettings? settings;

  /// The target bed time, minutes after midnight; null until known.
  final int? bedTime;

  /// Whether the device lets the app notify; null until known.
  final bool? allowed;

  /// Whether the device was asked; null until known.
  final bool? asked;

  /// The last load or save that failed; a new one replaces it.
  final ReminderSettingsError? error;

  /// The switch was turned on with notifications refused: the "Notifications
  /// are off" sheet is due.
  final bool refusedPrompt;

  /// Whether the reminder is on: as flipped, else while notifications are
  /// allowed.
  bool get on => settings?.onWhen(allowed: allowed ?? false) ?? false;

  /// Notifications were refused while the reminder is not turned off: the
  /// row says it cannot show.
  bool get refused =>
      allowed == false && asked == true && settings?.on != false;

  /// The reminder's clock time with [lead], minutes after midnight; null
  /// until the bed time is known.
  int? at(Duration lead) {
    final bed = bedTime;
    return bed == null ? null : reminderTime(bed, lead);
  }

  ReminderSettingsState copyWith({
    ReminderSettings? settings,
    int? bedTime,
    bool? allowed,
    bool? asked,
    ReminderSettingsError? error,
    bool? refusedPrompt,
  }) => ReminderSettingsState(
    settings: settings ?? this.settings,
    bedTime: bedTime ?? this.bedTime,
    allowed: allowed ?? this.allowed,
    asked: asked ?? this.asked,
    error: error ?? this.error,
    refusedPrompt: refusedPrompt ?? this.refusedPrompt,
  );

  @override
  List<Object?> get props => [
    settings,
    bedTime,
    allowed,
    asked,
    error,
    refusedPrompt,
  ];
}

/// Settings › Notifications › Bedtime reminder: the switch and the lead
/// time, each saved at once (one that fails to save is taken back), the
/// clock time from the target bed time, which follows Settings' smart
/// window, and whether notifications are allowed. Turning the switch on
/// asks for notifications if never asked; refused, it stays on and
/// [ReminderSettingsState.refusedPrompt] asks for the sheet.
class ReminderSettingsCubit extends Cubit<ReminderSettingsState> {
  ReminderSettingsCubit(
    this._get,
    this._save,
    this._watchBedTime,
    this._getAccess,
    this._requestAccess,
    this._getAsked,
    this._openSettings,
    this._analytics,
  ) : super(const ReminderSettingsState());

  final GetReminderSettings _get;
  final SaveReminderSettings _save;
  final WatchTargetBedTime _watchBedTime;
  final GetNotificationAccess _getAccess;
  final RequestNotificationAccess _requestAccess;
  final GetNotificationsAsked _getAsked;
  final OpenNotificationSettings _openSettings;
  final Analytics _analytics;
  StreamSubscription<int>? _bedTime;

  Future<void> load() async {
    _bedTime ??= _watchBedTime().listen((bed) {
      if (!isClosed) emit(state.copyWith(bedTime: bed));
    }, onError: (Object _) {});
    final result = await _get();
    if (isClosed) return;
    emit(
      state.copyWith(
        settings: result.valueOrNull ?? const ReminderSettings(),
        error: switch (result.failureOrNull) {
          final failure? => ReminderSettingsError(failure, reading: true),
          null => null,
        },
      ),
    );
    await checkAccess();
  }

  /// Reads whether the device lets the app notify and, unless it does,
  /// whether it was asked; at load and on resume, as Settings may have
  /// changed it meanwhile. Unknown keeps what was known.
  Future<void> checkAccess() async {
    final allowed = (await _getAccess(const NoParams())).valueOrNull;
    if (allowed == null || isClosed) return;
    final asked = allowed
        ? true
        : (await _getAsked(const NoParams())).valueOrNull;
    if (isClosed) return;
    emit(state.copyWith(allowed: allowed, asked: asked));
  }

  Future<void> setOn(bool on) async {
    if (state.settings == null) return;
    if (on && state.allowed != true) {
      // Never asked: the system asks now.
      final systemAsks = state.asked == false;
      final allowed = (await _requestAccess(const NoParams())).valueOrNull;
      if (systemAsks && allowed != null) {
        unawaited(
          _analytics.permissionResult(
            PermissionKind.notifications,
            allowed ? PermissionResult.allowed : PermissionResult.refused,
            PermissionWhere.settings,
          ),
        );
      }
      if (isClosed) return;
      emit(
        state.copyWith(
          allowed: allowed,
          asked: allowed == null ? null : true,
          refusedPrompt: allowed == false,
        ),
      );
    }
    await _pick(
      SettingKind.reminder,
      on ? 'on' : 'off',
      (s) => s.copyWith(on: on),
    );
  }

  Future<void> setLead(Duration lead) => _pick(
    SettingKind.reminderLead,
    '${lead.inMinutes}',
    (s) => s.copyWith(lead: lead),
  );

  /// The "Notifications are off" sheet was shown.
  void promptShown() {
    if (!isClosed) emit(state.copyWith(refusedPrompt: false));
  }

  Future<void> openSettings() async {
    final result = await _openSettings(const NoParams());
    if (result.failureOrNull case final failure?) {
      Log.e('reminder', 'settings not opened: ${failure.message}');
    }
  }

  /// Saves [change] and logs [setting] picked as [option] once it is.
  Future<void> _pick(
    SettingKind setting,
    String option,
    ReminderSettings Function(ReminderSettings) change,
  ) async {
    final before = state.settings;
    if (before == null) return;
    final after = change(before);
    if (after == before) return;
    emit(state.copyWith(settings: after));
    final result = await _save(after);
    if (result.isOk) unawaited(_analytics.settingChange(setting, option));
    if (isClosed) return;
    if (result case Err(:final failure)) {
      emit(
        state.copyWith(
          settings: before,
          error: ReminderSettingsError(failure, reading: false),
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await _bedTime?.cancel();
    return super.close();
  }
}
