import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:forge_core/forge_core.dart';
import 'package:get_it/get_it.dart';

/// Registers forge_app_gate's gate: maintenance and the required and
/// recommended versions from Remote Config, after the `RemoteConfigModule`,
/// whose defaults include [AppGateModule.remoteConfigDefaults].
/// `bootstrap` starts its cubit before `runApp`.
class GateModule implements FeatureModule {
  const GateModule();

  /// GoodNight's Apple id, from its App Store Connect record.
  static const _appStoreId = '6846035734';

  /// The Android application id, the app's Google Play page.
  static const _package = 'com.goodnightsleep.app';

  @override
  void register(GetIt sl) => AppGateModule(
    appStore: Uri.parse('https://apps.apple.com/app/id$_appStoreId'),
    playStore: Uri.https('play.google.com', '/store/apps/details', {
      'id': _package,
    }),
  ).register(sl);
}
