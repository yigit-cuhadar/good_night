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

  Future<Result<void>> cancel();

  /// The alarm now, then on every change.
  Stream<AlarmInfo> watch();
}
