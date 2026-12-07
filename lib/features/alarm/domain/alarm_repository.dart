import 'package:forge_core/forge_core.dart';

import 'alarm_entities.dart';

/// The app's one alarm, which the app rings itself.
abstract interface class AlarmRepository {
  /// Whether its notification may show.
  Future<Result<AlarmAccess>> access();

  /// Asks for notifications once; afterwards answers as [access].
  Future<Result<AlarmAccess>> requestAccess();

  /// Opens the app's page in the system settings, where refused
  /// notifications are turned on.
  Future<Result<void>> openSettings();

  /// Replaces any alarm set before.
  Future<Result<void>> schedule(AlarmRequest request);

  /// Rings the set alarm now; on failure it stays set for its time.
  Future<Result<void>> ringNow();

  /// Snoozes the ringing alarm; one not ringing or past its snooze limit
  /// is left as it is.
  Future<Result<void>> snooze();

  /// Removes the alarm, ringing or not.
  Future<Result<void>> cancel();

  Future<Result<AlarmInfo>> status();

  /// The alarm now, then on every change.
  Stream<AlarmInfo> watch();
}
