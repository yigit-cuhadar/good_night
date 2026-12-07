import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

/// The targets nights are scored against: the user's goal and wake, with
/// the computed target bed, which Settings' smart window moves (the alarm
/// feature gives them).
abstract interface class ScoringTargetsReader {
  Future<Result<SleepTargets>> read();
}
