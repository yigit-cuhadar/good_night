import 'package:forge_core/forge_core.dart';

import 'night.dart';

/// The night store's analytics events, which the admin panel's Dashboard
/// counts (SPEC › Feature notes › Admin panel).
abstract interface class NightEvents {
  /// `night_kept`, with the [source] the night was stored with.
  Future<void> nightKept(NightSource source);

  /// `first_night`.
  Future<void> firstNight();
}

/// Whether this install has logged `first_night`, kept on the device.
abstract interface class FirstNightRepository {
  Future<Result<bool>> logged();

  Future<Result<void>> markLogged();
}
