import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_review/forge_review.dart';
import 'package:go_router/go_router.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/alarm/domain/alarm_usecases.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/domain/sleep_plan.dart';
import 'package:good_night/features/sun/presentation/sun_cubit.dart';
import 'package:good_night/features/tonight/presentation/tonight_page.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../tracked_night/night_logs.dart';

class _MockWatchTargets extends Mock implements WatchSleepTargets {}

class _MockWatchBedTime extends Mock implements WatchTargetBedTime {}

class _MockWatchNights extends Mock implements WatchNightsSince {}

class _MockMeasurement extends Mock implements GetMeasurement {}

class _MockAllowMicrophone extends Mock implements AllowMicrophone {}

class _MockSaveWake extends Mock implements SaveWakeTarget {}

class _MockSaveBedTime extends Mock implements SaveTargetBedTime {}

class _MockReview extends MockCubit<ReviewPromptState>
    implements ReviewPromptCubit {}

class _MockSun extends MockCubit<SunState> implements SunCubit {}

class _MockGate extends MockCubit<AppGateState> implements AppGateCubit {}

void main() {
  /// Cut off at 02:20 by the clock it was recorded on.
  final cutOff = phoneNight(epochs: 400, end: null);
  late DateTime now;

  setUpAll(() => registerFallbackValue(DateTime(2026)));
  tearDown(sl.reset);

  Future<void> open(WidgetTester tester, DateTime at) async {
    now = at;
    final watchTargets = _MockWatchTargets();
    when(() => watchTargets()).thenAnswer((_) => Stream.value(defaultTargets));
    final watchBedTime = _MockWatchBedTime();
    when(() => watchBedTime()).thenAnswer((_) => Stream.value(22 * 60 + 30));
    final watchNights = _MockWatchNights();
    when(() => watchNights(any()))
        .thenAnswer((_) => Stream.value(<Night>[cutOff]));
    final measurement = _MockMeasurement();
    when(() => measurement()).thenAnswer(
      (_) async => const Ok((watch: PlanWatch.none, measured: Measured.phone)),
    );
    final review = _MockReview();
    when(() => review.state).thenReturn(ReviewPromptState.idle);
    when(() => review.opened(canAsk: any(named: 'canAsk')))
        .thenAnswer((_) async {});
    final sun = _MockSun();
    when(() => sun.state).thenReturn(const SunState());
    final gate = _MockGate();
    when(() => gate.state).thenReturn(const AppGateState());
    sl
      ..registerFactory<WatchSleepTargets>(() => watchTargets)
      ..registerFactory<WatchTargetBedTime>(() => watchBedTime)
      ..registerFactory<WatchNightsSince>(() => watchNights)
      ..registerFactory<GetMeasurement>(() => measurement)
      ..registerFactory<AllowMicrophone>(_MockAllowMicrophone.new)
      ..registerFactory<SaveWakeTarget>(_MockSaveWake.new)
      ..registerFactory<SaveTargetBedTime>(_MockSaveBedTime.new)
      ..registerFactory<ReviewPromptCubit>(() => review);
    final router = GoRouter(
      initialLocation: Routes.home,
      routes: [
        GoRoute(
          path: Routes.home,
          builder: (_, _) => Scaffold(body: TonightPage(now: () => now)),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.binding.setSurfaceSize(const Size(402, 874));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<SunCubit>.value(value: sun),
          BlocProvider<AppGateCubit>.value(value: gate),
        ],
        child: MaterialApp.router(
          theme: gnTheme(),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  void showsStartSleep() {
    expect(find.text('Start sleep'), findsOneWidget);
    expect(find.text('Last night'), findsNothing);
  }

  void showsLastNight() {
    expect(find.text('Start sleep'), findsNothing);
    expect(find.text('Last night'), findsOneWidget);
    expect(find.text('Check in'), findsOneWidget);
  }

  testWidgets('after a night cut off Start sleep is there until the smart '
      'window, whose first minute brings last night by itself', (tester) async {
    await open(tester, DateTime(2026, 12, 6, 6, 28, 30));
    showsStartSleep();
    now = DateTime(2026, 12, 6, 6, 29);
    await tester.pump(const Duration(seconds: 30));
    showsStartSleep();
    now = DateTime(2026, 12, 6, 6, 30);
    await tester.pump(const Duration(minutes: 1));
    showsLastNight();
  });

  testWidgets('a return to the app after that minute shows last night '
      'at once', (tester) async {
    await open(tester, DateTime(2026, 12, 6, 3, 5));
    showsStartSleep();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    now = DateTime(2026, 12, 6, 6, 40);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    showsLastNight();
  });
}
