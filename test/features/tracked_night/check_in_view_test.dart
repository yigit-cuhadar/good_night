import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/presentation/check_in_cubit.dart';
import 'package:good_night/features/tracked_night/presentation/check_in_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';

class _MockCubit extends MockCubit<CheckInState> implements CheckInCubit {}

void main() {
  testWidgets('the note field takes no more than the backup does', (
    tester,
  ) async {
    final cubit = _MockCubit();
    when(() => cubit.state)
        .thenReturn(const CheckInState(status: CheckInStatus.editing));
    await loadNunito(tester);
    await tester.binding.setSurfaceSize(const Size(402, 874));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      gnHarness(
        BlocProvider<CheckInCubit>.value(
          value: cubit,
          child: CheckInView(
            title: 'Friday night',
            start: DateTime.utc(2026, 12, 6, 23),
            end: DateTime.utc(2026, 12, 7, 7),
            onDone: (_) {},
          ),
        ),
        width: 402,
      ),
    );
    await tester.enterText(find.byType(TextField), 'x' * (Night.maxNote + 100));
    verify(() => cubit.setNote('x' * Night.maxNote)).called(1);
    await tester.pumpWidget(const SizedBox());
  });
}
