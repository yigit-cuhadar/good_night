import 'package:forge_core/forge_core.dart';

import 'sleep_targets.dart';

/// The user's sleep goal and wake time ([sleepTargets]); the defaults
/// until they are saved.
abstract interface class SleepTargetsRepository {
  Future<Result<UserTargets>> get();

  Future<Result<void>> save(UserTargets targets);

  /// The targets now and after every change.
  Stream<UserTargets> watch();
}
