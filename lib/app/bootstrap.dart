import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:forge_analytics/forge_analytics.dart';
import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';
import 'package:forge_firebase/forge_firebase.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:forge_health/forge_health.dart';
import 'package:forge_messaging/forge_messaging.dart';
import 'package:forge_remote_config/forge_remote_config.dart';
import 'package:forge_sun/forge_sun.dart';

import '../features/account/account_module.dart';
import '../features/analytics/analytics_module.dart';
import '../features/analytics/presentation/analytics_session.dart';
import '../features/announcements/announcements_module.dart';
import '../features/announcements/presentation/announcements_follower.dart';
import '../features/backup/backup_module.dart';
import '../features/backup/presentation/backup_follower.dart';
import '../features/alarm/alarm_module.dart';
import '../features/alarm_debug/alarm_debug_module.dart';
import '../features/capture/capture_module.dart';
import '../features/capture/data/remote_sound_model_repository.dart';
import '../features/capture/domain/capture_usecases.dart';
import '../features/feedback/feedback_module.dart';
import '../features/gate/gate_module.dart';
import '../features/haptics/haptics_module.dart';
import '../features/haptics/presentation/haptics_switch_follower.dart';
import '../features/health/health_module.dart';
import '../features/insights/insights_module.dart';
import '../features/language/language_module.dart';
import '../features/language/presentation/language_follower.dart';
import '../features/music_bed/music_bed_module.dart';
import '../features/night/night_module.dart';
import '../features/night_activity/night_activity_module.dart';
import '../features/onboarding/onboarding_module.dart';
import '../features/profile/profile_module.dart';
import '../features/review/review_module.dart';
import '../features/reminder/presentation/bedtime_reminder_follower.dart';
import '../features/reminder/reminder_module.dart';
import '../features/sounds/sounds_module.dart';
import '../features/sounds_activity/presentation/sounds_lock_screen_cubit.dart';
import '../features/sounds_activity/sounds_activity_module.dart';
import '../features/soundscape/presentation/night_sounds_hold.dart';
import '../features/soundscape/presentation/sound_library_follower.dart';
import '../features/soundscape/soundscape_module.dart';
import '../features/subscription/presentation/purchaser_session.dart';
import '../features/subscription/presentation/trial_reminder_follower.dart';
import '../features/subscription/subscription_module.dart';
import '../features/sun/sun_module.dart';
import '../features/tracked_night/tracked_night_module.dart';
import '../features/training/training_module.dart';
import 'app.dart';
import 'launch_telemetry.dart';
import 'remote_config_fetch.dart';

/// The app's Remote Config keys with their defaults. The admin panel's App
/// settings edit the gate's (`lib/admin/app_settings_keys.dart`);
/// `sound_model` has its own page.
const remoteConfigDefaults = <String, Object>{
  RemoteSoundModelRepository.key: '',
  ...AppGateModule.remoteConfigDefaults,
};

/// Composition root: every feature module is registered here.
Future<void> bootstrap(AppEnv env, FirebaseOptions options) async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Nunito'], text);
  });
  final telemetry = await initFirebase(
    options: options,
    env: env,
    collectUnanswered: AppAccountModule.collectUnanswered,
  );
  await startTelemetry(telemetry, FirebaseAuth.instance.currentUser?.uid);
  sl
    ..registerSingleton<AppEnv>(env)
    ..registerSingleton<Telemetry>(telemetry);
  registerModules(const [
    // Values fetched in a session apply from the next launch.
    RemoteConfigModule(
      defaults: remoteConfigDefaults,
      backend: FirebaseRemoteConfigBackend(
        minimumFetchInterval: remoteConfigFetchInterval,
      ),
    ),
    GateModule(),
    // Everyone starts as a guest; linking is offered in Settings.
    AuthModule(guestStart: true, signOutAfterReinstall: true),
    // Every event, user property and screen the app logs.
    AnalyticsModule(),
    DeviceModule(),
    // Every install, guests included, with its push token (forge_messaging).
    DevicesModule(devices: AnnouncementsModule.devices),
    HapticsModule(),
    AppHapticsModule(),
    LanguageModule(),
    AppAccountModule(),
    ProfileModule(),
    FeedbackModule(),
    AppReviewModule(),
    CaptureModule(),
    NightModule(),
    InsightsModule(),
    SunModule(),
    // Before the tracked night, which keeps nights as it registers.
    AppSunModule(),
    AlarmModule(),
    ReminderModule(),
    OnboardingModule(),
    SubscriptionModule(),
    AnnouncementsModule(),
    SoundsModule(),
    SoundscapeModule(),
    // Before the tracked night, which keeps nights through its hold.
    TrainingModule(),
    MusicBedModule(),
    TrackedNightModule(),
    // The night's lock screen, over the tracked night.
    NightActivityModule(),
    // The sounds' lock screen, over the player and the music bed.
    SoundsActivityModule(),
    // Sleep, its stages and the night's vitals from Apple Health or
    // Health Connect, imported after the tracked night's recovery starts.
    HealthModule(readsSleep: true),
    HealthImportModule(),
    // The nights' and settings' cloud backup, over the night store and
    // the clips' backup.
    BackupModule(),
    AlarmDebugModule(),
  ]);
  // A new user is followed before anything is logged for them.
  sl<AccountAnalytics>();
  await sl<RemoteConfigRepository>().initialize();
  // The first frame shows the gate as the last launch's rules have it.
  await sl<AppGateCubit>().start();
  unawaited(_updateSoundModel());
  // The first frame and every text made outside widgets are in the
  // language picked.
  await sl<LanguageFollower>().start();
  // The player starts as the switch is, before anything can play.
  await sl<HapticsSwitchFollower>().start();
  sl<BedtimeReminderFollower>().start();
  sl<BackupFollower>().start();
  // The store's user follows the signed-in user from the first auth event.
  sl<PurchaserSession>();
  // The user properties follow their sources from here.
  sl<AnalyticsSession>();
  sl<TrialReminderFollower>().start();
  // This install is recorded for each user from the first auth event.
  sl<DeviceSession>();
  sl<AnnouncementsFollower>().start();
  // Sound cutting waits while the sounds play in a night.
  sl<NightSoundsHold>().start();
  // The sounds show on the lock screen as they play; a leftover goes.
  sl<SoundsLockScreenCubit>();
  // A newer sound catalog is settled on behind, once a user is signed in.
  sl<SoundLibraryFollower>().start();
  runApp(const App());
}

/// The sound model released since the last launch; the next night uses it.
Future<void> _updateSoundModel() async {
  final updated = await sl<UpdateSoundModel>()();
  if (updated.failureOrNull case final failure?) {
    Log.e('bootstrap', 'Sound model not updated: ${failure.message}');
  }
}
