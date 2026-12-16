import assert from "node:assert/strict";
import { describe, test } from "node:test";

import {
  REGION,
  adminUsersConfig,
  announcementsConfig,
  appSettingsConfig,
  dashboardConfig,
  deleteAccountConfig,
  guestCleanupConfig,
  revenueCatWebhookConfig,
  supportReplyConfig,
} from "./config";

// The values the app and its rules already depend on; a change here is a
// change of behaviour, not of configuration.
describe("config", () => {
  test("every function runs in REGION", () => {
    assert.equal(deleteAccountConfig.region, REGION);
    assert.equal(guestCleanupConfig.region, REGION);
    assert.equal(adminUsersConfig.region, REGION);
    assert.equal(supportReplyConfig.region, REGION);
    assert.equal(dashboardConfig.region, REGION);
    assert.equal(announcementsConfig.region, REGION);
    assert.equal(appSettingsConfig.region, REGION);
    assert.equal(revenueCatWebhookConfig.region, REGION);
  });

  test("the admin panel deletes a user as deleteAccount does", () => {
    assert.equal(adminUsersConfig.account, deleteAccountConfig.account);
  });

  test("RevenueCat's premium, its secrets, and where the webhook writes", () => {
    const { revenueCat } = revenueCatWebhookConfig;
    // The app's entitlementId (subscription_module.dart).
    assert.equal(revenueCat.entitlement, "premium");
    assert.equal(revenueCat.apiKeySecret, "REVENUECAT_API_KEY");
    assert.equal(
      revenueCatWebhookConfig.authorizationSecret,
      "REVENUECAT_WEBHOOK_AUTHORIZATION",
    );
    assert.equal(adminUsersConfig.revenueCat, revenueCat);
    assert.equal(dashboardConfig.revenueCat, revenueCat);
    // deleteAccount deletes and unlinks what the webhook writes.
    assert.equal(revenueCatWebhookConfig.data, deleteAccountConfig.account);
    assert.equal(deleteAccountConfig.account.entitlements, "entitlements");
    assert.equal(dashboardConfig.revenueEvents, "revenueEvents");
  });

  test("support replies answer the app's feedback with the Gmail secret", () => {
    assert.deepEqual(supportReplyConfig.threads, {
      parent: "users",
      collection: "feedback",
    });
    assert.equal(
      supportReplyConfig.passwordSecret,
      "SUPPORT_GMAIL_APP_PASSWORD",
    );
  });

  test("deletion removes the user document the app writes, and its files", () => {
    const { account } = deleteAccountConfig;
    assert.equal(account.userDocument("u1"), "users/u1");
    assert.equal(account.userFiles("u1"), "users/u1/");
    assert.equal(guestCleanupConfig.account, account);
  });

  test("deletion removes the user's nights in the training bucket", () => {
    process.env.GCLOUD_PROJECT = "goodnight-dev";
    assert.deepEqual(deleteAccountConfig.account.otherFiles?.("u1"), [
      { bucket: "goodnight-dev-training", prefix: "training/u1/" },
    ]);
  });

  test("Apple revocation signs with the APPLE_SIGN_IN_KEY secret", () => {
    assert.equal(deleteAccountConfig.apple.keySecret, "APPLE_SIGN_IN_KEY");
  });

  test("guests are kept 90 days", () => {
    assert.equal(guestCleanupConfig.retentionDays, 90);
  });

  test("only prod takes RevenueCat's overview, and counts no sandbox", () => {
    const { projects } = dashboardConfig;
    assert.equal(projects["goodnight-dev"].revenue, false);
    assert.equal(projects["goodnight-prod"].revenue, true);
    assert.deepEqual(projects["goodnight-prod"].environments, ["PRODUCTION"]);
  });

  test("the paywall test counts the variants the app logs", () => {
    assert.deepEqual(dashboardConfig.paywallTest, {
      viewEvent: "paywall_view",
      purchaseEvent: "paywall_purchase",
      armParam: "paywall",
      planParam: "plan",
      arms: ["timeline", "shield"],
      plans: ["yearly", "monthly"],
    });
  });

  test("the dashboard counts the events the app logs, in UTC", () => {
    assert.equal(dashboardConfig.timeZone, guestCleanupConfig.timeZone);
    assert.deepEqual(
      dashboardConfig.funnel.map(({ event }) => event),
      [
        "sign_up",
        "paywall_view",
        "onboarding_complete",
        "night_start",
        "first_night",
        "report_open",
      ],
    );
    assert.equal(dashboardConfig.collections.dashboard, "dashboard");
  });

  test("announcements reach the topics and channel the app follows", () => {
    assert.equal(announcementsConfig.topicPrefix, "announcements");
    assert.equal(announcementsConfig.androidChannel, "announcements");
    assert.equal(announcementsConfig.collection, "announcements");
    assert.equal(
      announcementsConfig.taskFunction,
      "sendScheduledAnnouncement",
    );
    assert.deepEqual(announcementsConfig.locales, [
      "en", "tr", "es", "de", "fr", "pt", "it", "ja", "ko",
      "zh-Hant", "pl", "nl", "ar", "he", "id", "vi", "th",
      "sv", "da", "nb", "cs", "ro", "uk", "hu",
      "ru", "zh-Hans", "fi", "el", "hr", "sk", "ms", "hi", "ca",
    ]);
  });

  test("test announcements and the user page read the app's devices", () => {
    assert.equal(announcementsConfig.devices("u1"), "users/u1/devices");
    assert.equal(adminUsersConfig.devices?.("u1"), "users/u1/devices");
  });

  test("the panel edits exactly the app gate's Remote Config keys", () => {
    assert.deepEqual(appSettingsConfig.keys, {
      maintenance: { kind: "boolean", valueType: "BOOLEAN" },
      maintenance_message: { kind: "text", valueType: "STRING" },
      min_version_ios: { kind: "version", valueType: "STRING" },
      min_version_android: { kind: "version", valueType: "STRING" },
      recommended_version_ios: { kind: "version", valueType: "STRING" },
      recommended_version_android: { kind: "version", valueType: "STRING" },
    });
  });
});
