import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_admin/forge_admin.dart';
import 'package:good_night/admin/admin_bootstrap.dart';
import 'package:good_night/admin/admin_functions.dart';
import 'package:good_night/admin/admin_router.dart';
import 'package:good_night/app/bootstrap.dart';
import 'package:good_night/app/functions_region.dart';
import 'package:good_night/app/remote_config_fetch.dart';
import 'package:good_night/features/capture/data/remote_sound_model_repository.dart';
import 'package:good_night/features/subscription/domain/paywall_variant.dart';

/// The panel's callables and reply settings, against `functions/`.
void main() {
  final index = File('functions/src/index.ts').readAsStringSync();
  final config = File('functions/src/config.ts').readAsStringSync();

  test('every callable the panel calls is one the functions export', () {
    for (final name in [
      AdminFunctions.listUsers,
      AdminFunctions.findUser,
      AdminFunctions.getUser,
      AdminFunctions.grantPremium,
      AdminFunctions.revokePremium,
      AdminFunctions.syncPremium,
      AdminFunctions.setAdmin,
      AdminFunctions.deleteUser,
      AdminFunctions.sendSupportReply,
      AdminFunctions.soundsOverview,
      AdminFunctions.soundModelReset,
      AdminFunctions.dashboardRange,
      AdminFunctions.dashboardRefresh,
      AdminFunctions.appSettingsGet,
      AdminFunctions.appSettingsPublish,
      AdminFunctions.appSettingsHistory,
      AdminFunctions.dashboardBilling,
    ]) {
      expect(index, contains('export const $name ='));
    }
  });

  test('the inbox names the address and subject replies are sent with', () {
    expect(config, contains('from: "${supportInboxSetup.replyFrom}",'));
    expect(config, contains('subject: "${supportInboxSetup.replySubject}",'));
  });

  test('Users grants, revokes and syncs Premium', () {
    expect(usersSetup.premium, isTrue);
  });

  test('the panel opens on the Dashboard, the first entry of the menu', () {
    expect(adminPanel.home, AdminRoutes.dashboard);
    expect(adminSections.first.path, AdminRoutes.dashboard);
  });

  test('the dashboard reads what dashboardConfig stores and exports', () {
    expect(index, contains('export const dashboardNightly ='));
    expect(config, contains('dashboard: "${dashboardSetup.collection}"'));
    final paywallTest = dashboardSetup.paywallTest!;
    expect(paywallTest.key, paywallVariantKey);
    expect(paywallTest.arms.keys, [
      for (final variant in PaywallVariant.values) variant.name,
    ]);
    expect(config, contains('arms: ["timeline", "shield"]'));
    expect(config, contains('plans: ["yearly", "monthly"]'));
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

  group('App settings', () {
    final specs = appSettingsSetup.specs;

    test(
      'call the callables in the region, with the release fetch interval',
      () {
        expect(appSettingsSetup.functionsRegion, functionsRegion);
        expect(appSettingsSetup.fetchInterval, remoteConfigFetchInterval);
      },
    );

    test("edit the app's Remote Config keys with its defaults, but the "
        'sound model', () {
      expect(
        {for (final spec in specs) spec.key: spec.appDefault},
        {
          for (final MapEntry(:key, :value) in remoteConfigDefaults.entries)
            if (key != RemoteSoundModelRepository.key) key: '$value',
        },
      );
    });

    test('check each key as functions/src/config.ts does', () {
      final kinds = {
        SettingKind.toggle: 'boolean',
        SettingKind.text: 'text',
        SettingKind.version: 'version',
      };
      final configured = {
        for (final match in RegExp(
          r'^    (\w+): \{ kind: "(\w+)"',
          multiLine: true,
        ).allMatches(config.substring(config.indexOf('appSettingsConfig'))))
          match.group(1)!: match.group(2)!,
      };
      expect(configured, {
        for (final spec in specs) spec.key: kinds[spec.kind],
      });
    });

    test('sit in the menu under App', () {
      final section = adminSections.singleWhere(
        (section) => section.path == AdminRoutes.appSettings,
      );
      expect((section.group, section.label), ('App', 'App settings'));
    });
  });
}
