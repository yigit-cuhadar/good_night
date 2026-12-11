/// The callables the panel calls, as `functions/src/index.ts` exports them.
abstract final class AdminFunctions {
  static const listUsers = 'adminListUsers';
  static const findUser = 'adminFindUser';
  static const getUser = 'adminGetUser';
  static const grantPremium = 'adminGrantPremium';
  static const revokePremium = 'adminRevokePremium';
  static const syncPremium = 'adminSyncPremium';
  static const setAdmin = 'adminSetAdmin';
  static const deleteUser = 'adminDeleteUser';
  static const sendSupportReply = 'sendSupportReply';
  static const sendAnnouncement = 'sendAnnouncement';
  static const cancelAnnouncement = 'cancelAnnouncement';
  static const soundsOverview = 'soundsOverview';
  static const soundModelReset = 'soundModelReset';
  static const dashboardRange = 'dashboardRange';
  static const dashboardRefresh = 'dashboardRefresh';
  static const appSettingsGet = 'appSettingsGet';
  static const appSettingsPublish = 'appSettingsPublish';
  static const appSettingsHistory = 'appSettingsHistory';
  static const dashboardBilling = 'dashboardBilling';
}
