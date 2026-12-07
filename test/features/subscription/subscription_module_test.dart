import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/subscription_module.dart';

void main() {
  PurchasesBackend backend({
    TargetPlatform platform = TargetPlatform.iOS,
    bool release = false,
    String iosKey = '',
    String androidKey = '',
  }) => purchasesBackend(
    platform: platform,
    release: release,
    iosKey: iosKey,
    androidKey: androidKey,
  );

  test("RevenueCat once this platform's key is given", () {
    expect(backend(iosKey: 'appl_x'), isA<RevenueCatBackend>());
    expect(
      backend(platform: TargetPlatform.android, androidKey: 'goog_x'),
      isA<RevenueCatBackend>(),
    );
  });

  test('the fake without a key in debug and profile, no store in release', () {
    expect(backend(androidKey: 'goog_x'), isA<FakeBackend>());
    expect(backend(release: true), isA<UnavailableBackend>());
  });
}
