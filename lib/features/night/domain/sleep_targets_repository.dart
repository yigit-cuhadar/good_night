import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart';

abstract interface class SleepTargetsRepository {
  Future<Result<SleepTargets>> get();
}
