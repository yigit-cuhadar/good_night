import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

/// The targets until the user sets their own (feature 14): eight hours,
/// to bed at 23:00, up at 07:00.
const defaultSleepTargets = SleepTargets(
  goalMinutes: 8 * 60,
  bedTime: 23 * 60,
  wakeTime: 7 * 60,
);

abstract interface class SleepTargetsRepository {
  Future<Result<SleepTargets>> get();
}
