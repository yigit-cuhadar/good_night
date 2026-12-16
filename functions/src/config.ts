import {
  AccountData,
  AdminUsersConfig,
  AnnouncementsConfig,
  AppSettingsConfig,
  DashboardConfig,
  DeleteAccountConfig,
  GuestCleanupConfig,
  RevenueCatProject,
  RevenueCatWebhookConfig,
  SupportReplyConfig,
} from "forge_functions";

import { nightMetrics } from "./dashboard/metrics";
import { nightExtras } from "./users/extras";

/**
 * The one region every function is deployed to, next to Firestore's
 * location. The app calls callables in the same region
 * (`functionsRegion`, `lib/app/functions_region.dart`).
 */
export const REGION = "europe-west1";

/**
 * The training store's bucket in the project the functions run in
 * (`FirebaseTrainingStoreRepository.bucket` in the app).
 */
export const trainingBucket = (): string =>
  `${process.env.GCLOUD_PROJECT}-training`;

/**
 * GoodNight's RevenueCat project, whose `premium` entitlement every product
 * is attached to (`entitlementId` in the app). The secret is an API v2 key with
 * `charts_metrics:overview:read`, `customer_information:customers:read_write`
 * and `customer_information:subscriptions:read`.
 */
const revenueCat: RevenueCatProject = {
  projectId: "projeb955c02",
  entitlement: "premium",
  entitlementId: "entl1c33b0c0a5",
  apiKeySecret: "REVENUECAT_API_KEY",
};

/**
 * Everything of a user's, as `deleteAccount` deletes it: the training
 * store's copy of their nights included, which nothing else deletes. Its
 * `entitlements/{uid}` is deleted and its `revenueEvents` lose their uid.
 */
const account: AccountData = {
  userDocument: (uid) => `users/${uid}`,
  userFiles: (uid) => `users/${uid}/`,
  otherFiles: (uid) => [
    { bucket: trainingBucket(), prefix: `training/${uid}/` },
  ],
  entitlements: "entitlements",
  revenueEvents: "revenueEvents",
};

/**
 * Deletion first revokes the app's Sign in with Apple (App Store
 * 5.1.1(v)) with a client secret signed by the Sign in with Apple key,
 * whose .p8 is the `APPLE_SIGN_IN_KEY` secret. The client is the iOS
 * bundle id.
 */
export const deleteAccountConfig: DeleteAccountConfig = {
  region: REGION,
  account,
  apple: {
    teamId: "A8J42TV74R",
    keyId: "S5B922PN8D",
    clientId: "com.goodnightsleep.app",
    keySecret: "APPLE_SIGN_IN_KEY",
  },
};

/** The nightly runs' clock, and the days crashes are counted in. */
export const TIME_ZONE = "Etc/UTC";

/** A guest unused for 90 days is deleted, every night. */
export const guestCleanupConfig: GuestCleanupConfig = {
  region: REGION,
  account,
  retentionDays: 90,
  schedule: "30 3 * * *",
  timeZone: TIME_ZONE,
};

/**
 * RevenueCat's webhook keeps `entitlements/{uid}` and `revenueEvents` for
 * the admin panel; the app gates on the store, never on them. RevenueCat
 * sends the `REVENUECAT_WEBHOOK_AUTHORIZATION` secret as its header.
 */
export const revenueCatWebhookConfig: RevenueCatWebhookConfig = {
  region: REGION,
  revenueCat,
  data: account,
  authorizationSecret: "REVENUECAT_WEBHOOK_AUTHORIZATION",
};

/**
 * Each install's record (`AnnouncementsModule.devices` in the app), with
 * its push token. Deleting the user document deletes them.
 */
const devices = (uid: string) => `users/${uid}/devices`;

/** The admin panel's Users pages, with Premium (feature 29). */
export const adminUsersConfig: AdminUsersConfig = {
  region: REGION,
  revenueCat,
  account,
  devices,
  extras: nightExtras,
};

/**
 * Announcements from the admin panel (feature 27). The app follows
 * `announcements_<language>` and, once its entitlement is known,
 * `_free` or `_premium` (`AnnouncementTopics`); `locales` are the app's
 * languages (`AppLanguage`), and pushes in the background show on its
 * own Android channel (`AnnouncementsModule.channel`).
 */
export const announcementsConfig: AnnouncementsConfig = {
  region: REGION,
  locales: [
    "en", "tr", "es", "de", "fr", "pt", "it", "ja", "ko",
    "zh-Hant", "pl", "nl", "ar", "he", "id", "vi", "th",
    "sv", "da", "nb", "cs", "ro", "uk", "hu",
    "ru", "zh-Hans", "fi", "el", "hr", "sk", "ms", "hi", "ca",
  ],
  topicPrefix: "announcements",
  androidChannel: "announcements",
  collection: "announcements",
  devices,
  taskFunction: "sendScheduledAnnouncement",
};

/**
 * Replies from the admin panel's Support inbox, from the support Gmail
 * with its app password as a secret (`supportInboxSetup` in the app).
 */
export const supportReplyConfig: SupportReplyConfig = {
  region: REGION,
  from: "goodnight.support@gmail.com",
  subject: "Re: Your message to GoodNight",
  quoteIntro: "You wrote:",
  threads: { parent: "users", collection: "feedback" },
  passwordSecret: "SUPPORT_GMAIL_APP_PASSWORD",
};

/**
 * The admin panel's Dashboard (features 23, 29). RevenueCat has one
 * project, so only prod takes its overview; dev's panel would otherwise
 * show production revenue as its own. The nightly refresh runs after the
 * night's Analytics export, as GetWorkout's (09:00 Istanbul).
 */
export const dashboardConfig: DashboardConfig = {
  region: REGION,
  timeZone: TIME_ZONE,
  schedule: "0 6 * * *",
  projects: {
    "goodnight-dev": {
      analytics: "analytics_568347134",
      environments: ["PRODUCTION", "SANDBOX"],
      revenue: false,
    },
    "goodnight-prod": {
      analytics: "analytics_568376747",
      environments: ["PRODUCTION"],
      revenue: true,
    },
  },
  location: "EU",
  crashlyticsTables: [
    "com_goodnightsleep_app_IOS",
    "com_goodnightsleep_app_ANDROID",
  ],
  // The app's events, in the order a new user meets them
  // (`spec/analytics.md`).
  funnel: [
    { field: "signedUp", event: "sign_up" },
    { field: "paywallSeen", event: "paywall_view" },
    {
      field: "onboardingComplete",
      event: "onboarding_complete",
      tile: "onboardingCompleted",
    },
    { field: "nightStarted", event: "night_start" },
    { field: "firstNight", event: "first_night", tile: "firstNight" },
    { field: "reportOpened", event: "report_open" },
  ],
  // The paywall A/B test on RevenueCat Experiments: each variant an
  // Offering whose metadata `paywall` the app logs (`Analytics`).
  paywallTest: {
    viewEvent: "paywall_view",
    purchaseEvent: "paywall_purchase",
    armParam: "paywall",
    planParam: "plan",
    arms: ["timeline", "shield"],
    plans: ["yearly", "monthly"],
  },
  metrics: nightMetrics,
  revenueCat,
  revenueEvents: account.revenueEvents,
  collections: { dashboard: "dashboard", revenueSnapshots: "dashboardRevenue" },
};

/**
 * The keys the panel's App settings edit: the app gate's Remote Config
 * defaults (`AppGateModule.remoteConfigDefaults`, in the app's
 * `remoteConfigDefaults`). `sound_model` is set by `soundModelReset` and
 * the training's ship script, not here.
 */
export const appSettingsConfig: AppSettingsConfig = {
  region: REGION,
  keys: {
    maintenance: { kind: "boolean", valueType: "BOOLEAN" },
    maintenance_message: { kind: "text", valueType: "STRING" },
    min_version_ios: { kind: "version", valueType: "STRING" },
    min_version_android: { kind: "version", valueType: "STRING" },
    recommended_version_ios: { kind: "version", valueType: "STRING" },
    recommended_version_android: { kind: "version", valueType: "STRING" },
  },
};
