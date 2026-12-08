import {
  AccountData,
  DeleteAccountConfig,
  GuestCleanupConfig,
} from "forge_functions";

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
