import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart';
import 'package:url_launcher/url_launcher.dart';

import '../domain/health_import_state.dart';

/// Apple Health through its URL scheme on iOS (Settings › Health does not
/// list an app's read access; the Health app does); elsewhere, or when the
/// scheme does not open, forge_health's settings page.
class PlatformHealthAppRepository implements HealthAppRepository {
  const PlatformHealthAppRepository(this._health, {required this.ios});

  static final _appleHealth = Uri.parse('x-apple-health://');

  final HealthSteps _health;
  final bool ios;

  @override
  Future<Result<void>> open() async {
    if (ios) {
      final opened = await guard(() => launchUrl(_appleHealth));
      if (opened.valueOrNull ?? false) return const Ok(null);
    }
    return _health.openSettings();
  }
}
