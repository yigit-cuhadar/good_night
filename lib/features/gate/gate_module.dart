import 'package:flutter/foundation.dart';
import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

/// Registers forge_app_gate's gate: maintenance and the required and
/// recommended versions from Remote Config, after the `RemoteConfigModule`,
/// whose defaults include [AppGateModule.remoteConfigDefaults].
/// `bootstrap` starts its cubit before `runApp`.
class GateModule implements FeatureModule {
  const GateModule();

  /// GoodNight's id on the App Store, from App Store Connect; null until
  /// the app is made there (SPEC › Open). Until then Update does nothing on
  /// iOS ([storeKnown]).
  static const String? appStoreId = null;

  /// The Android application id, the app's Google Play page.
  static const _package = 'com.goodnightsleep.app';

  /// Whether Update can open this platform's store page.
  static bool get storeKnown =>
      appStoreId != null || defaultTargetPlatform != TargetPlatform.iOS;

  @override
  void register(GetIt sl) => AppGateModule(
    appStore: Uri.parse('https://apps.apple.com/app/id${appStoreId ?? ''}'),
    playStore: Uri.https('play.google.com', '/store/apps/details', {
      'id': _package,
    }),
  ).register(sl);
}
