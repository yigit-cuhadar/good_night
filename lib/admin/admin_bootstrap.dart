import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:forge_admin/forge_admin.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';

import '../app/functions_region.dart';
import '../app/remote_config_fetch.dart';
import '../features/feedback/feedback_module.dart';
import '../features/subscription/domain/paywall_variant.dart';
import '../core/l10n/l10n.dart';
import 'admin_functions.dart';
import 'admin_router.dart';
import 'announcement_destinations.dart';
import 'app_settings_keys.dart';
import 'night_activity.dart';
import 'night_metrics.dart';
import 'sounds/domain/sounds_usecases.dart';
import 'sounds/sounds_module.dart';

const usersSetup = UsersSetup(
  functionsRegion: functionsRegion,
  listFunction: AdminFunctions.listUsers,
  findFunction: AdminFunctions.findUser,
  getFunction: AdminFunctions.getUser,
  grantPremiumFunction: AdminFunctions.grantPremium,
  revokePremiumFunction: AdminFunctions.revokePremium,
  syncPremiumFunction: AdminFunctions.syncPremium,
  setAdminFunction: AdminFunctions.setAdmin,
  deleteFunction: AdminFunctions.deleteUser,
  activity: NightActivity(),
);

/// As `supportReplyConfig` in `functions/src/config.ts` has it.
const supportInboxSetup = SupportInboxSetup(
  functionsRegion: functionsRegion,
  feedback: FeedbackModule.collection,
  replyFunction: AdminFunctions.sendSupportReply,
  replyFrom: 'goodnight.support@gmail.com',
  replySubject: 'Re: Your message to GoodNight',
  subtitle: 'Messages from Help and feedback',
);

/// As `announcementsConfig` in `functions/src/config.ts` has it, to the
/// languages the app has strings for; the theme search reads the catalog
/// through [loadSounds], as the Sounds and model page does.
AnnouncementsSetup announcementsSetup(LoadSoundsOverview loadSounds) =>
    AnnouncementsSetup(
      functionsRegion: functionsRegion,
      sendFunction: AdminFunctions.sendAnnouncement,
      cancelFunction: AdminFunctions.cancelAnnouncement,
      languages: {for (final locale in appLocales) languageCodeOf(locale)},
      opens: 'Tonight',
      destinations: announcementDestinations(
        themes: catalogThemeSearch(loadSounds),
      ),
    );

/// As `dashboardConfig` in `functions/src/config.ts` has it.
const dashboardSetup = DashboardSetup(
  functionsRegion: functionsRegion,
  collection: 'dashboard',
  rangeFunction: AdminFunctions.dashboardRange,
  refreshFunction: AdminFunctions.dashboardRefresh,
  billingFunction: AdminFunctions.dashboardBilling,
  funnel: [
    FunnelStep('signedUp', 'Signed up'),
    FunnelStep('paywallSeen', 'Paywall seen'),
    FunnelStep(
      'onboardingComplete',
      'Onboarding complete',
      tile: DashboardTile.share('onboardingCompleted', 'Onboarding completed'),
    ),
    FunnelStep('nightStarted', 'Night started'),
    FunnelStep(
      'firstNight',
      'First night',
      tile: DashboardTile.share('firstNight', 'First night'),
    ),
    FunnelStep('reportOpened', 'Report opened'),
  ],
  metrics: NightMetrics(),
  // `dashboardConfig.paywallTest` counts these arms and plans; the arm is
  // the Offering metadata's paywall, not a Remote Config key.
  paywallTest: PaywallTestSetup(
    key: paywallVariantKey,
    arms: {'timeline': 'A · Timeline', 'shield': 'C · Shield'},
    plans: {'yearly': 'Yearly', 'monthly': 'Monthly'},
  ),
);

const appSettingsSetup = AppSettingsSetup(
  functionsRegion: functionsRegion,
  getFunction: AdminFunctions.appSettingsGet,
  publishFunction: AdminFunctions.appSettingsPublish,
  historyFunction: AdminFunctions.appSettingsHistory,
  groups: settingGroups,
  fetchInterval: remoteConfigFetchInterval,
);

/// Composition root of the admin panel; the mobile app's is
/// `lib/app/bootstrap.dart`, and the two share no registrations.
Future<void> bootstrapAdmin(AppEnv env, FirebaseOptions options) async {
  WidgetsFlutterBinding.ensureInitialized();
  // Not forge_firebase's initFirebase: Crashlytics has no web support, and
  // an internal tool collects no analytics.
  await Firebase.initializeApp(options: options);
  sl.registerSingleton<AppEnv>(env);
  registerModules([
    const AuthModule(),
    const AdminAccessModule(),
    const DashboardAdminModule(dashboardSetup),
    const UserAdminModule(usersSetup),
    const SupportInboxAdminModule(supportInboxSetup),
    const SoundsModule(),
    const AppSettingsAdminModule(appSettingsSetup),
  ]);
  // After the sounds module, whose overview its theme search reads.
  AnnouncementAdminModule(announcementsSetup(sl())).register(sl);
  runApp(AdminApp(env: env, projectId: options.projectId, panel: adminPanel));
}
