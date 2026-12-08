import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';

import '../domain/onboarding_usecases.dart';
import '../domain/plan_lines.dart';

/// Building your plan's lines: null until read, none when they cannot be
/// read, so See my plan still works.
class PlanLinesCubit extends Cubit<List<PlanLine>?> {
  PlanLinesCubit(this._get) : super(null);

  final GetPlanLines _get;

  Future<void> load() async {
    final lines = await _get();
    if (isClosed) return;
    switch (lines) {
      case Ok(:final value):
        emit(value);
      case Err(:final failure):
        Log.e('onboarding', 'plan lines not read: ${failure.message}');
        emit(const []);
    }
  }
}
