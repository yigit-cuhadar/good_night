import 'package:forge_core/forge_core.dart';

import 'alarm_entities.dart';

/// The device's one system alarm.
abstract interface class AlarmRepository {
  Future<Result<AlarmAccess>> access();

  /// Asks once; afterwards answers as [access].
  Future<Result<AlarmAccess>> requestAccess();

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
