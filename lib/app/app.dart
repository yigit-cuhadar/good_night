import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_ui/forge_ui.dart' show KeyboardDismissal;

import '../core/design/design.dart';
import '../features/onboarding/presentation/onboarding_gate.dart';
import '../features/sun/presentation/sun_cubit.dart';
import '../features/tracked_night/domain/tracked_night_usecases.dart';
import '../features/tracked_night/tracked_night_module.dart';
import 'router.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final _router = buildRouter(
    sl<AuthCubit>(),
    checkIn: sl<LaunchCheckIn>().day,
    nightRunning: sl<GetNightStart>()().then((r) => r.valueOrNull != null),
    onboardingDone: sl<OnboardingGate>(),
  );

  /// The sky's place, looked for as the app opens.
  late final _sun = sl<SunCubit>()..refresh();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<AuthCubit>()),
        // Created with the app, so consent follows the user from the first
        // auth event.
        BlocProvider.value(value: sl<ConsentCubit>()),
        BlocProvider.value(value: _sun),
      ],
      child: MaterialApp.router(
        title: 'GoodNight',
        // One appearance, always dark (SPEC › Design).
        theme: gnTheme(),
        routerConfig: _router,
        // Behaviour only: it draws nothing.
        // Light status bar on the always-dark app, whatever the system's
        // appearance.
        builder: (context, child) => AnnotatedRegion(
          value: SystemUiOverlayStyle.light,
          child: KeyboardDismissal(child: child!),
        ),
      ),
    );
  }
}
