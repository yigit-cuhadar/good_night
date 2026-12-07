import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final manifest = File('android/app/src/main/AndroidManifest.xml')
      .readAsStringSync();

  test('exact alarms come from USE_EXACT_ALARM, with no prompt', () {
    expect(manifest, contains('android.permission.USE_EXACT_ALARM'));
    // Its prompt would be asked for nothing: USE_EXACT_ALARM is granted.
    expect(
      manifest,
      isNot(contains('android.permission.SCHEDULE_EXACT_ALARM')),
    );
  });

  test('the reminders survive a reboot', () {
    expect(manifest, contains('android.permission.RECEIVE_BOOT_COMPLETED'));
    expect(manifest, contains('ScheduledNotificationBootReceiver'));
    expect(manifest, contains('ScheduledNotificationReceiver'));
  });
}
