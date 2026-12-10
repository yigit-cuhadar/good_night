import 'package:forge_core/forge_core.dart';

import '../domain/night.dart';
import '../domain/night_events.dart';

/// The night store's events, logged through [Telemetry].
class TelemetryNightEvents implements NightEvents {
  const TelemetryNightEvents(this._telemetry);

  final Telemetry _telemetry;

  @override
  Future<void> nightKept(NightSource source) =>
      _telemetry.logEvent('night_kept', {'source': source.name});

  @override
  Future<void> firstNight() => _telemetry.logEvent('first_night');
}
