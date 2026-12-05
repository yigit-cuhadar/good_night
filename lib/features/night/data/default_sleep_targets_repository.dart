import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../domain/sleep_targets_repository.dart';
import '../domain/sleep_targets.dart';

/// Gives [defaultSleepTargets] until onboarding (feature 14) stores the
/// user's own.
class DefaultSleepTargetsRepository implements SleepTargetsRepository {
  const DefaultSleepTargetsRepository();

  @override
  Future<Result<SleepTargets>> get() async => const Ok(defaultSleepTargets);
}
