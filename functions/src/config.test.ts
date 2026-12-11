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
  });

  test("the admin panel deletes a user as deleteAccount does, without RevenueCat", () => {
    assert.equal(adminUsersConfig.account, deleteAccountConfig.account);
    assert.equal(adminUsersConfig.revenueCat, undefined);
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

  test("the dashboard takes no revenue while the app has no RevenueCat", () => {
    assert.equal(dashboardConfig.revenueCat, undefined);
    assert.equal(dashboardConfig.revenueEvents, undefined);
    for (const project of Object.values(dashboardConfig.projects)) {
      assert.equal(project.revenue, false);
      assert.deepEqual(project.environments, []);
    }
  });

  test("the dashboard counts the events the app logs, in UTC", () => {
    assert.equal(dashboardConfig.timeZone, guestCleanupConfig.timeZone);
    assert.deepEqual(
      dashboardConfig.funnel.map(({ event }) => event),
      ["onboarding_complete", "first_night", "paywall_view"],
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
