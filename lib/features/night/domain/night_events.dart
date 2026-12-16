import 'package:forge_core/forge_core.dart';

import 'night.dart';

/// What a tracked night's report counts of its sounds when it is kept:
/// all of them as its Sounds card groups them, and the snoring among them.
typedef NightHeard = ({int sounds, int snores});

/// The night store's analytics events, which the admin panel's Dashboard
/// counts (`spec/analytics.md`).
abstract interface class NightEvents {
  /// `night_kept`, with the source [night] was stored with and, for a
  /// night the phone measured, its figures and what was [heard].
  Future<void> nightKept(Night night, {NightHeard? heard});

  /// `first_night`.
  Future<void> firstNight();
}

/// Whether this install has logged `first_night`, kept on the device.
abstract interface class FirstNightRepository {
  Future<Result<bool>> logged();

  Future<Result<void>> markLogged();
}
