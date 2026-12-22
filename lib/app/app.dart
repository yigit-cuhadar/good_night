import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_analytics/forge_analytics.dart';
import 'package:forge_app_gate/forge_app_gate.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_ui/forge_ui.dart' show KeyboardDismissal;

import '../core/design/design.dart';
import '../core/l10n/l10n.dart';
import '../features/account/domain/account_deleted.dart';
import '../features/account/presentation/account_deleted_gate.dart';
import '../features/analytics/domain/analytics.dart';
import '../features/analytics/presentation/analytics_session.dart';
import '../features/gate/presentation/gate_hold.dart';
import '../features/gate/presentation/gate_pages.dart';
import '../features/haptics/presentation/haptics.dart';
import '../features/onboarding/presentation/onboarding_gate.dart';
import '../features/sounds_activity/domain/sounds_activity_usecases.dart';
import '../features/sounds_activity/sounds_activity_module.dart';
import '../features/subscription/presentation/entitlement_gate.dart';
import '../features/subscription/presentation/purchaser_session.dart';
import '../features/sun/presentation/sun_cubit.dart';
import '../features/tracked_night/domain/tracked_night_usecases.dart';
import '../features/tracked_night/tracked_night_module.dart';
import 'announcement_taps.dart';
import 'router.dart';
import 'sounds_activity_taps.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _gate = sl<AppGateCubit>();

  /// The paywall waits while the gate's page is over the app.
  late final _gateClosed = GateClosed(_gate);
  late final _router = buildRouter(
    sl<AuthCubit>(),
    currentUser: sl(),
    checkIn: sl<LaunchCheckIn>().day,
    nightRunning: sl<GetNightStart>()().then((r) => r.valueOrNull != null),
    onboarding: sl<OnboardingGate>(),
    consentOwedBy: sl<OnboardingGate>().consentOwedBy,
    consentUnread: sl<OnboardingGate>().consentUnread,
    entitled: sl<EntitlementGate>(),
    accountDeleted: sl<AccountDeletedGate>(),
    deleting: sl<DeletionUnderway>(),
    gateClosed: _gateClosed,
    onStartAgain: _startAgain,
  );

  /// The gate waits through a night, its alarm and the check-in.
  late final _gateHold = GateHold(
    _router.routerDelegate,
    () => openLocations(_router.routerDelegate.currentConfiguration),
  );

  static Future<void> _startAgain() async {
    if (await sl<StartAgain>()() case Err(:final failure)) {
      Log.e('account', 'not started again: ${failure.message}');
    }
  }

  /// The sun's place, looked for as the app opens and each time it
  /// comes back.
  late final _sun = sl<SunCubit>()..refresh();
  late final AppLifecycleListener _lifecycle;
  late final AnnouncementTaps _announcementTaps;
  late final SoundsActivityTaps _soundsActivityTaps;
  final _analytics = sl<Analytics>();

  /// A screen view each time another named screen comes in front.
  late final ScreenViews _screenViews;

  @override
  void initState() {
    super.initState();
    _announcementTaps = AnnouncementTaps(
      _router,
      sl(),
      sl<EntitlementGate>(),
      _analytics,
    );
    _soundsActivityTaps = SoundsActivityTaps(
      _router,
      sl<WatchSoundsLockScreenTaps>()(),
      sl<EntitlementGate>(),
    );
    _screenViews = ScreenViews(_router, _analytics.screen);
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _sun.refresh();
        sl<PurchaserSession>().resume();
        sl<AnalyticsSession>().resume();
        SoundsActivityModule.shown(sl);
      },
    );
  }

  @override
  void dispose() {
    _screenViews.dispose();
    unawaited(_announcementTaps.cancel());
    unawaited(_soundsActivityTaps.cancel());
    _lifecycle.dispose();
    _sun.close();
    _gateHold.dispose();
    _router.dispose();
    _gateClosed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: _analytics,
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: sl<AuthCubit>()),
          // Created with the app, so consent follows the user from the first
          // auth event.
          BlocProvider.value(value: sl<ConsentCubit>()),
          BlocProvider.value(value: _sun),
          BlocProvider.value(value: _gate),
        ],
        child: HapticsScope(
          haptics: sl<Haptics>(),
          child: ValueListenableBuilder(
            valueListenable: pickedLanguage,
            builder: (context, language, _) => MaterialApp.router(
              onGenerateTitle: (context) => context.l10n.appTitle,
              // Null follows the phone's languages.
              locale: pickedLocale(language),
              // material_ui's own delegates: flutter_localizations' (in the
              // generated list) localize the framework's old Material types.
              localizationsDelegates: const [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              supportedLocales: appLocales,
              localeListResolutionCallback: (languages, _) =>
                  resolvePhoneLocale(languages),
              // One appearance, always dark (SPEC › Design).
              theme: gnTheme(),
              routerConfig: _router,
              // Behaviour only: it draws nothing.
              // Light status bar on the always-dark app, whatever the system's
              // appearance.
              builder: (context, child) => AnnotatedRegion(
                value: SystemUiOverlayStyle.light,
                child: KeyboardDismissal(
                  child: AppGate(
                    strings: gateStrings(context.l10n),
                    updateRequiredBuilder: (_, onUpdate) =>
                        GateUpdateRequiredPage(onUpdate: onUpdate),
                    maintenanceBuilder: (_, message, retrying, onRetry) =>
                        GateMaintenancePage(
                          message: message,
                          retrying: retrying,
                          onRetry: onRetry,
                        ),
                    updateSheetBuilder: (_, onUpdate, onLater) =>
                        GateUpdateSheet(onUpdate: onUpdate, onLater: onLater),
                    hold: _gateHold,
                    child: child!,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
