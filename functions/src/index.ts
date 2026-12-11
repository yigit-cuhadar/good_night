import { initializeApp } from "firebase-admin/app";
import { setGlobalOptions } from "firebase-functions/v2";
import {
  adminDeleteUserFunction,
  adminFindUserFunction,
  adminGetUserFunction,
  adminGrantPremiumFunction,
  adminListUsersFunction,
  adminRevokePremiumFunction,
  adminSetAdminFunction,
  adminSyncPremiumFunction,
  cancelAnnouncementFunction,
  appSettingsGetFunction,
  appSettingsHistoryFunction,
  appSettingsPublishFunction,
  dashboardBillingFunction,
  dashboardNightlyFunction,
  dashboardRangeFunction,
  dashboardRefreshFunction,
  deleteAccountFunction,
  guestCleanupFunction,
  revenueCatWebhookFunction,
  sendAnnouncementFunction,
  sendScheduledAnnouncementFunction,
  sendSupportReplyFunction,
} from "forge_functions";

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
import {
  soundModelResetFunction,
  soundsOverviewFunction,
} from "./sounds/functions";

initializeApp();
setGlobalOptions({ region: REGION });

// One export per function. The shared ones are the forge's, configured in
// `config.ts`; the app's own go in files of their own.
export const deleteAccount = deleteAccountFunction(deleteAccountConfig);
export const guestCleanupNightly = guestCleanupFunction(guestCleanupConfig);
export const sendSupportReply = sendSupportReplyFunction(supportReplyConfig);
export const adminDeleteUser = adminDeleteUserFunction(adminUsersConfig);
export const adminFindUser = adminFindUserFunction(adminUsersConfig);
export const adminGetUser = adminGetUserFunction(adminUsersConfig);
export const adminListUsers = adminListUsersFunction(adminUsersConfig);
export const adminSetAdmin = adminSetAdminFunction(adminUsersConfig);
export const appSettingsGet = appSettingsGetFunction(appSettingsConfig);
export const appSettingsHistory = appSettingsHistoryFunction(appSettingsConfig);
export const appSettingsPublish = appSettingsPublishFunction(appSettingsConfig);
export const adminGrantPremium = adminGrantPremiumFunction(adminUsersConfig);
export const adminRevokePremium = adminRevokePremiumFunction(adminUsersConfig);
export const adminSyncPremium = adminSyncPremiumFunction(adminUsersConfig);
export const revenueCatWebhook = revenueCatWebhookFunction(
  revenueCatWebhookConfig,
);
export const dashboardBilling = dashboardBillingFunction(dashboardConfig);
export const dashboardNightly = dashboardNightlyFunction(dashboardConfig);
export const dashboardRange = dashboardRangeFunction(dashboardConfig);
export const dashboardRefresh = dashboardRefreshFunction(dashboardConfig);
export const sendAnnouncement = sendAnnouncementFunction(announcementsConfig);
export const sendScheduledAnnouncement =
  sendScheduledAnnouncementFunction(announcementsConfig);
export const cancelAnnouncement = cancelAnnouncementFunction(announcementsConfig);
export const soundsOverview = soundsOverviewFunction(REGION);
export const soundModelReset = soundModelResetFunction(REGION);
