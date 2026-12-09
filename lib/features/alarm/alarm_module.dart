import 'package:forge_alarm/forge_alarm.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';

import '../night/domain/scoring_targets_reader.dart';
import 'data/drift_alarm_settings_repository.dart';
import 'data/in_app_alarm_repository.dart';
import 'domain/alarm_repository.dart';
import 'domain/alarm_settings_repository.dart';
import 'domain/alarm_usecases.dart';
import 'presentation/alarm_settings_cubit.dart';

/// Registers the alarm over `forge_alarm`, the alarm's settings in the
/// database (after `NightModule`), their use cases, the target bed time
/// and scoring targets they move and the marker that the device was asked
/// for notifications.
class AlarmModule implements FeatureModule {
  const AlarmModule();

  /// The ringing notification's title and actions.
  static const look = AlarmLook(
    title: 'Good morning',
    snooze: 'Snooze',
    stop: 'Stop',
    channel: 'Alarm',
    androidIcon: 'ic_notification',
  );

  /// Rising over a minute, a dawn rather than a bell. The alarm tones are
  /// bundled, never downloaded, so an alarm rings whatever is on the
  /// device: the draft until the library's three tones land in
  /// `assets/alarm/<id>.wav` (`content/sounds.json`'s `alarmTones`,
  /// declared in pubspec.yaml beside the draft), the tone then one of them.
  static const tone = AlarmTone(asset: 'assets/alarm/drafts/1_dawn_chimes.wav');

  @override
  void register(GetIt sl) {
    sl
      // That the device was asked for notifications, by the alarm or the
      // bedtime reminder.
      ..registerLazySingleton(
        () => const NotificationsAskedMarker(getApplicationSupportDirectory),
      )
      ..registerLazySingleton<AlarmRepository>(
        () => InAppAlarmRepository(const InAppAlarm(), look, tone, sl()),
      )
      ..registerLazySingleton<AlarmSettingsRepository>(
        () => DriftAlarmSettingsRepository(sl()),
      )
      ..registerFactory(() => GetAlarmAccess(sl()))
      ..registerFactory(() => RequestAlarmAccess(sl()))
      ..registerFactory(() => OpenAlarmSettings(sl()))
      ..registerFactory(() => ScheduleAlarm(sl()))
      ..registerFactory(() => RingAlarmNow(sl()))
      ..registerFactory(() => SnoozeAlarm(sl()))
      ..registerFactory(() => CancelAlarm(sl()))
      ..registerFactory(() => WatchAlarm(sl()))
      ..registerFactory(() => GetAlarmSettings(sl()))
      ..registerFactory(() => WatchAlarmSettings(sl()))
      ..registerFactory(() => SaveAlarmSettings(sl()))
      ..registerFactory(() => SetNightAlarm(sl(), sl()))
      ..registerFactory<ScoringTargetsReader>(
        () => GetScoringTargets(sl(), sl()),
      )
      ..registerFactory(() => GetTargetBedTime(sl(), sl()))
      ..registerFactory(() => WatchTargetBedTime(sl(), sl()))
      ..registerFactory(() => AlarmSettingsCubit(sl(), sl(), sl(), sl()));
  }
}
