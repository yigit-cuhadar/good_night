import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/night/presentation/sleep_settings_cubit.dart';
import 'package:good_night/features/night/presentation/sleep_settings_section.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/_harness.dart';

class _MockCubit extends MockCubit<SleepSettingsState>
    implements SleepSettingsCubit {}

void main() {
  late _MockCubit cubit;

  setUpAll(() => registerFallbackValue(Duration.zero));

  setUp(() {
    cubit = _MockCubit();
    whenListen(
      cubit,
      const Stream<SleepSettingsState>.empty(),
      initialState: const SleepSettingsState(
        targets: UserTargets(goalMinutes: 11 * 60, wakeTime: 7 * 60),
        bedTime: 19 * 60 + 30,
      ),
    );
    when(() => cubit.setGoal(any())).thenAnswer((_) async {});
    sl.registerFactory<SleepSettingsCubit>(() => cubit);
  });
  tearDown(sl.reset);

  testWidgets('a goal past 12 hours stays on the wheel and cannot be saved', (
    tester,
  ) async {
    await tester.pumpWidget(gnHarness(const SleepSettingsSection()));
    await tester.tap(find.text('Sleep goal'));
    await tester.pumpAndSettle();
    Duration shown() =>
        tester.widget<GnDurationWheel>(find.byType(GnDurationWheel)).value;
    GnLimitLine line() => tester.widget(find.byType(GnLimitLine));

    await turnWheel(tester, 0, 1);
    expect(shown(), const Duration(hours: 12));
    expect(line().shown, isFalse);

    await turnWheel(tester, 1, 6);
    expect(shown(), const Duration(hours: 12, minutes: 30));
    expect(line().shown, isTrue);
    expect(line().message, 'The sleep goal can be at most 12\u00A0h.');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(GnBottomSheet), findsOneWidget);
    verifyNever(() => cubit.setGoal(any()));

    await turnWheel(tester, 0, -1);
    expect(line().shown, isFalse);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    verify(() => cubit.setGoal(const Duration(hours: 11, minutes: 30)))
        .called(1);
  });
}
