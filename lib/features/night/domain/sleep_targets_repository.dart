import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

/// The user's sleep goal and wake time ([sleepTargets]); the defaults
/// until they are saved.
abstract interface class SleepTargetsRepository {
  Future<Result<SleepTargets>> get();

  /// The targets now and after every change.
  Stream<SleepTargets> watch();

  /// Keeps the goal and the wake time; the bed is derived from them.
  Future<Result<void>> save(SleepTargets targets);
}
