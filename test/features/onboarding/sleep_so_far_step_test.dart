import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/health/domain/health_averages.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:good_night/features/onboarding/presentation/steps/sleep_so_far_step.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';

class _MockCubit extends MockCubit<OnboardingState>
    implements OnboardingCubit {}

void main() {
  late _MockCubit cubit;

  Future<void> show(WidgetTester tester, {HealthAverages? health}) async {
    cubit = _MockCubit();
    whenListen(
      cubit,
      const Stream<OnboardingState>.empty(),
      initialState: OnboardingState(
        step: OnboardingStep.sleepSoFar,
        health: health,
      ),
    );
    when(() => cubit.next(answers: any(named: 'answers')))
        .thenAnswer((_) async {});
    // A phone's height, so that the wheels and Continue both show.
    tester.view
      ..physicalSize = const Size(402, 874)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await loadNunito(tester);
    await tester.pumpWidget(
      gnHarness(
        width: 402,
        BlocProvider<OnboardingCubit>.value(
          value: cubit,
          child: const SleepSoFarStep(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  List<String> lines(WidgetTester tester) => [
    for (final line in tester.widgetList<GnLimitLine>(find.byType(GnLimitLine)))
      if (line.shown) line.message,
  ];

  // Columns: the bed's hour and minutes, the wake's hour and minutes, from
  // 23:00 and 07:00.
  testWidgets('times outside the ones offered stay on the wheels, one line '
      'names them and Continue is off', (tester) async {
    await show(tester);
    Future<void> goOn() async {
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
    }

    expect(lines(tester), isEmpty);
    await turnWheel(tester, 2, 6);
    expect(lines(tester), ['The wake time must be between 04:00 and 12:00.']);
    await goOn();
    await turnWheel(tester, 0, -4);
    expect(lines(tester), ['The bed time must be between 20:00 and 03:00.']);
    await goOn();
    verifyNever(() => cubit.next(answers: any(named: 'answers')));

    await turnWheel(tester, 0, 5);
    expect(lines(tester), ['The wake time must be between 04:00 and 12:00.']);
    await turnWheel(tester, 2, -5);
    expect(lines(tester), isEmpty);
    await goOn();
    final answers =
        verify(() => cubit.next(answers: captureAny(named: 'answers')))
                .captured
                .single
            as OnboardingAnswers;
    expect((answers.bedMinute, answers.wakeMinute), (0, 8 * 60));
  });

  testWidgets("the sheet of Health's bed judges it the same way", (
    tester,
  ) async {
    await show(
      tester,
      health: HealthAverages(
        bedMinute: 23 * 60,
        wakeMinute: 7 * 60,
        sourceName: null,
        watchFound: false,
        recent: List.filled(HealthAverages.chartDays, null),
        nights: 5,
        asleepMinutes: 7 * 60,
      ),
    );
    await tester.tap(find.text('23:00'));
    await tester.pumpAndSettle();
    await turnWheel(tester, 0, -4);
    expect(lines(tester), ['The bed time must be between 20:00 and 03:00.']);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(GnBottomSheet), findsOneWidget);
    await turnWheel(tester, 0, 1);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(GnBottomSheet), findsNothing);
    expect(find.text('20:00'), findsOneWidget);
  });
}
