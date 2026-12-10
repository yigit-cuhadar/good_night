import assert from "node:assert/strict";
import { describe, test } from "node:test";

import {
  REGION,
  adminUsersConfig,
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
});
