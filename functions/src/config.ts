import {
  AccountData,
  AdminUsersConfig,
  DeleteAccountConfig,
  GuestCleanupConfig,
  SupportReplyConfig,
} from "forge_functions";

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
 * Everything of a user's, as `deleteAccount` deletes it: the training
 * store's copy of their nights included, which nothing else deletes.
 */
const account: AccountData = {
  userDocument: (uid) => `users/${uid}`,
  userFiles: (uid) => `users/${uid}/`,
  otherFiles: (uid) => [
    { bucket: trainingBucket(), prefix: `training/${uid}/` },
  ],
  // Where forge_purchases' webhook would write; empty until the app sells.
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

/** A guest unused for 90 days is deleted, every night. */
export const guestCleanupConfig: GuestCleanupConfig = {
  region: REGION,
  account,
  retentionDays: 90,
  schedule: "30 3 * * *",
  timeZone: "Etc/UTC",
};

/**
 * The admin panel's Users pages (feature 23), without Premium: the app
 * sells through no RevenueCat yet.
 */
export const adminUsersConfig: AdminUsersConfig = {
  region: REGION,
  account,
  devices: (uid) => `users/${uid}/devices`,
  extras: nightExtras,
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
