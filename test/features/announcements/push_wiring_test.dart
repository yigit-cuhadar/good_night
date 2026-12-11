import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/announcements/announcements_module.dart';

/// The values the app hands forge_messaging, against the native setup, the
/// functions and the rules that must agree with them.
void main() {
  final channel = AnnouncementsModule.channel().id;

  test('a push in the background shows on the channel the app creates', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(
      manifest,
      contains(
        'android:name="com.google.firebase.messaging.default_notification_channel_id"\n'
        '            android:value="$channel"',
      ),
    );
    expect(
      File('functions/src/config.ts').readAsStringSync(),
      contains('androidChannel: "$channel",'),
    );
  });

  test('no push token until the app follows the topics', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(
      manifest,
      contains(
        'android:name="firebase_messaging_auto_init_enabled"\n'
        '            android:value="false"',
      ),
    );
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      contains('<key>FirebaseMessagingAutoInitEnabled</key>\n\t<false/>'),
    );
  });

  test('iOS can receive pushes', () {
    expect(
      File('ios/Runner/Runner.entitlements').readAsStringSync(),
      contains('<key>aps-environment</key>'),
    );
    expect(
      File('ios/Runner/Info.plist').readAsStringSync(),
      contains('<string>remote-notification</string>'),
    );
  });

  test('devices live where the rules and the functions look', () {
    expect(AnnouncementsModule.devices('u1'), 'users/u1/devices');
    expect(
      File('firestore.rules').readAsStringSync(),
      contains('match /devices/{installId} {'),
    );
    expect(
      File('functions/src/config.ts').readAsStringSync(),
      contains('const devices = (uid: string) => `users/\${uid}/devices`;'),
    );
  });
}
