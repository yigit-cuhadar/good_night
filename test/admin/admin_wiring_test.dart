import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/admin/admin_bootstrap.dart';
import 'package:good_night/admin/admin_functions.dart';
import 'package:good_night/admin/admin_router.dart';

/// The panel's callables and reply settings, against `functions/`.
void main() {
  final index = File('functions/src/index.ts').readAsStringSync();
  final config = File('functions/src/config.ts').readAsStringSync();

  test('every callable the panel calls is one the functions export', () {
    for (final name in [
      AdminFunctions.listUsers,
      AdminFunctions.findUser,
      AdminFunctions.getUser,
      AdminFunctions.setAdmin,
      AdminFunctions.deleteUser,
      AdminFunctions.sendSupportReply,
      AdminFunctions.soundsOverview,
      AdminFunctions.soundModelReset,
      AdminFunctions.dashboardRange,
      AdminFunctions.dashboardRefresh,
    ]) {
      expect(index, contains('export const $name ='));
    }
  });

  test('the inbox names the address and subject replies are sent with', () {
    expect(config, contains('from: "${supportInboxSetup.replyFrom}",'));
    expect(config, contains('subject: "${supportInboxSetup.replySubject}",'));
  });

  test('Users offers no Premium actions while the app has no RevenueCat', () {
    expect(usersSetup.premium, isFalse);
    expect(index, isNot(contains('Premium')));
  });
  test('the panel opens on the Dashboard, the first entry of the menu', () {
    expect(adminPanel.home, AdminRoutes.dashboard);
    expect(adminSections.first.path, AdminRoutes.dashboard);
  });

  test('the dashboard reads what dashboardConfig stores and exports', () {
    expect(index, contains('export const dashboardNightly ='));
    expect(config, contains('dashboard: "${dashboardSetup.collection}"'));
    expect(dashboardSetup.paywallTest, isNull);
    for (final step in dashboardSetup.funnel) {
      expect(config, contains('field: "${step.field}"'));
      if (step.tile case final tile?) {
        expect(config, contains('tile: "${tile.name}"'));
      }
    }
    expect(
      [for (final tile in dashboardSetup.tiles) tile.name],
      [
        'dailyActiveUsers',
        'monthlyActiveUsers',
        'newUsers',
        'onboardingCompleted',
        'firstNight',
        'nightsPerActiveUser',
        'nightsWithHealth',
        'trialStarts',
        'paidConversion',
        'mrr',
        'crashFreeUsers',
      ],
    );
  });
}
