import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding_usecases.dart';
import '../domain/sleep_plan.dart';

/// The plan Building your plan confirms and the plan summary shows: null
/// until read.
class SleepPlanCubit extends Cubit<SleepPlan?> {
  SleepPlanCubit(this._get) : super(null);

  final GetSleepPlan _get;

  Future<void> load() async {
    final plan = await _get();
    if (isClosed) return;
    switch (plan) {
      case Ok(:final value):
        emit(value);
      case Err(:final failure):
        Log.e('onboarding', 'plan not read: ${failure.message}');
    }
  }
}
