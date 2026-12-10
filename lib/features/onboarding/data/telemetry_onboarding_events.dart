import 'package:forge_core/forge_core.dart';

import '../domain/onboarding_events.dart';

/// Onboarding's event, logged through [Telemetry].
class TelemetryOnboardingEvents implements OnboardingEvents {
  const TelemetryOnboardingEvents(this._telemetry);

  final Telemetry _telemetry;

  @override
  Future<void> onboardingComplete() =>
      _telemetry.logEvent('onboarding_complete');
}
