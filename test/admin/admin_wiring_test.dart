import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/admin/admin_bootstrap.dart';
import 'package:good_night/admin/admin_functions.dart';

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
}
