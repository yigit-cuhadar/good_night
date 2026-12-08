import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';

import '../core/design/design.dart';
import '../core/mascot/puff.dart';
import '../core/widgets/widgets.dart';
import '../features/account/presentation/account_deleted_page.dart';
import '../features/account/presentation/delete_account_page.dart';
import '../features/account/presentation/email_auth_page.dart';
import '../features/alarm_debug/presentation/alarm_debug_page.dart';
import '../features/account/presentation/settings_page.dart';
import '../features/capture/presentation/capture_debug_page.dart';
import '../features/feedback/feedback_module.dart';
import '../features/feedback/presentation/help_feedback_page.dart';
import '../features/insights/presentation/insights_page.dart';
import '../features/journal/presentation/journal_page.dart';
import '../features/onboarding/domain/onboarding.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/sounds/presentation/night_sounds_page.dart';
import '../features/subscription/presentation/fake_store_page.dart';
import '../features/subscription/presentation/paywall_page.dart';
import '../features/tonight/presentation/tonight_page.dart';
import '../features/tracked_night/domain/ended_night.dart';
import '../features/tracked_night/presentation/check_in_page.dart';
import '../features/tracked_night/presentation/night_report_page.dart';
import '../features/tracked_night/presentation/night_setup_page.dart';
import '../features/tracked_night/presentation/sleep_page.dart';
import 'app_shell.dart';
import 'empty_tab_page.dart';
import 'forge_theme.dart';

abstract final class Routes {
  static const splash = '/splash';
  static const startFailed = '/start-failed';
  static const home = '/';
  static const onboarding = '/onboarding';
  static const onboardingLink = '$onboarding/auth';
  static const onboardingSignIn = '$onboardingLink?mode=sign-in';
  static const paywall = '/paywall';
  static const journal = '/journal';
  static const insights = '/insights';
  static const sounds = '/sounds';
  static const settings = '/settings';
  static const auth = '$settings/auth';
  static const signIn = '$auth?mode=sign-in';
  static const feedback = '$settings/feedback';
  static const accountDelete = '$settings/delete';
  static const accountDeleted = '/account-deleted';
  static const captureDebug = '$settings/capture-debug';
  static const alarmDebug = '$settings/alarm-debug';
  static const fakeStore = '$settings/fake-store';
  static const nightSetup = '/night-setup';
  static const sleep = '/sleep';

  /// The report of the night of [day] ([Night.day]).
  static String report(DateTime day) => '/report/${dayKey(day)}';

  /// The sounds of the night of [day], over its report.
  static String nightSounds(DateTime day) => '${report(day)}/sounds';

  /// Morning check-in for the night of [day]; [fromReport] returns there.
  static String checkIn(DateTime day, {bool fromReport = false}) =>
      '/check-in/${dayKey(day)}${fromReport ? '?from=report' : ''}';

  static String dayKey(DateTime day) =>
      '${day.year.toString().padLeft(4, '0')}-'
      '${day.month.toString().padLeft(2, '0')}-'
      '${day.day.toString().padLeft(2, '0')}';

  /// The day of a `yyyy-mm-dd` path parameter, as a UTC midnight.
  static DateTime parseDay(String key) => DateTime.parse('${key}T00:00:00Z');
}

/// The sign-in providers beside email. Apple on Apple platforms only:
/// elsewhere it would need a Services ID.
List<SocialProvider> get socialProviders => [
  if (defaultTargetPlatform case TargetPlatform.iOS || TargetPlatform.macOS)
    SocialProvider.apple,
  SocialProvider.google,
];

/// forge_auth's texts with the app's own for signing in to an existing
/// account in place of the guest: the nights stay on the phone.
const authStrings = AuthStrings(
  replaceGuestTitle: 'Use your existing account?',
  replaceGuestBody:
      'Your nights on this phone stay. The account\'s own settings are used '
      'from now on.',
);

/// Where the router sends [location], or null to stay: nowhere while an
/// account is being [deleting] (forge_account's `DeletionUnderway`), so its
/// page stays while the phone is cleared and if only the sign-in is left.
/// Else, in order: the
/// splash while auth or the [onboarding] stage is unknown, wherever the
/// app opens; Could not start without a user; then, on the way out of
/// the splash, Morning check-in for [checkIn]'s night (an alarm stopped
/// from its notification, `CheckInAfterAlarm`); then home once onboarding
/// is done; Account deleted while [accountDeleted], before anything but
/// the splash (null: not read yet, which keeps the splash); then Sleep
/// mode for a night [nightRunning] at launch; then
/// the stage: onboarding's steps, every install alike (Studio › D1 B), or
/// the paywall after sign-in. Before it is done only the stage's own
/// pages open, with a launch check-in, Sleep mode while that night runs,
/// and the report. Once done, a user known not to be [entitled] is back
/// at the paywall as in its stage, and Sleep mode stays open for a night
/// they are in; an entitlement not known yet (null) blocks nothing.
String? gateRedirect(
  String location, {
  required AuthState auth,
  required OnboardingStage? onboarding,
  bool? entitled,
  DateTime? checkIn,
  bool nightRunning = false,
  bool? accountDeleted = false,
  bool deleting = false,
}) {
  if (deleting) return null;
  final atGate = location == Routes.startFailed || location == Routes.splash;
  final lapsed = onboarding == OnboardingStage.done && entitled == false;
  final stage = lapsed ? OnboardingStage.paywall : onboarding;
  final target = switch (auth) {
    AuthUnknown() => Routes.splash,
    Unauthenticated() => Routes.startFailed,
    Authenticated() when stage == null || accountDeleted == null =>
      Routes.splash,
    Authenticated() when accountDeleted! => Routes.accountDeleted,
    Authenticated() when atGate =>
      checkIn != null
          ? Routes.checkIn(checkIn)
          : stage == OnboardingStage.done
          ? Routes.home
          : nightRunning
          ? Routes.sleep
          : _stageHome(stage!),
    Authenticated() when stage == OnboardingStage.done =>
      location == Routes.paywall ||
              location.startsWith(Routes.onboarding) ||
              location == Routes.accountDeleted
          ? Routes.home
          : null,
    Authenticated() =>
      _opensBeforeDone(location, stage!, nightRunning: nightRunning || lapsed)
          ? null
          : _stageHome(stage),
  };
  return target == location ? null : target;
}

String _stageHome(OnboardingStage stage) =>
    stage == OnboardingStage.paywall ? Routes.paywall : Routes.onboarding;

bool _opensBeforeDone(
  String location,
  OnboardingStage stage, {
  required bool nightRunning,
}) =>
    (stage == OnboardingStage.paywall
        ? location == Routes.paywall
        : location.startsWith(Routes.onboarding)) ||
    nightRunning && location == Routes.sleep ||
    location.startsWith('/check-in/') ||
    location.startsWith('/report/');

/// Where a new user goes (signing out or deleting starts a new guest;
/// signing in to an existing account replaces the guest): home once
/// onboarding is done; before, the flow stays, and its sign-in moves on
/// to the paywall (Studio › D8 A).
String? userChangedLocation({required OnboardingStage? onboarding}) =>
    onboarding == OnboardingStage.done ? Routes.home : null;

/// All routes live here. The app always has a user, a guest at first;
/// [Routes.startFailed] shows only when the guest could not be created.
/// The first time past the gate opens the launch check-in when there is
/// one ([gateRedirect]).
GoRouter buildRouter(
  AuthCubit auth, {
  required Future<DateTime?> checkIn,
  required Future<bool> nightRunning,
  required ValueListenable<OnboardingStage?> onboarding,
  required ValueListenable<bool?> entitled,
  required ValueListenable<bool?> accountDeleted,
  required ValueListenable<bool> deleting,
  required VoidCallback onStartAgain,
}) {
  // Read once, as the splash is left.
  Future<(DateTime?, bool)>? launch = (checkIn, nightRunning).wait.catchError((
    Object error,
    StackTrace stack,
  ) {
    Log.e('router', 'launch not read', error, stack);
    return (null, false);
  });
  // Whether a night ran at launch: its Sleep mode stays open before
  // onboarding is done.
  var running = false;
  final router = GoRouter(
    initialLocation: Routes.splash,
    // Refresh only when the redirect can change. A refresh re-parses the
    // current location; if it lands while a page pops itself on the same
    // auth change (AuthPage.onSignedIn), it restores that page.
    refreshListenable: Listenable.merge([
      _StreamListenable(
        auth.stream.map((state) => state.runtimeType).distinct(),
      ),
      onboarding,
      entitled,
      accountDeleted,
      deleting,
    ]),
    redirect: (context, state) {
      final location = state.matchedLocation;
      String? to(DateTime? day) => gateRedirect(
        location,
        auth: auth.state,
        onboarding: onboarding.value,
        entitled: entitled.value,
        checkIn: day,
        nightRunning: running,
        accountDeleted: accountDeleted.value,
        deleting: deleting.value,
      );
      final leaving =
          auth.state is Authenticated &&
          onboarding.value != null &&
          accountDeleted.value != null &&
          (location == Routes.startFailed || location == Routes.splash);
      if (leaving && launch != null) {
        final pending = launch!;
        launch = null;
        return pending.then((found) {
          running = found.$2;
          return to(found.$1);
        });
      }
      return to(null);
    },
    routes: [
      GoRoute(
        path: Routes.splash,
        // The plain ground for the moment auth takes to start; an app
        // with its own SplashScreen puts it here.
        builder: (_, _) => const Scaffold(),
      ),
      GoRoute(
        path: Routes.accountDeleted,
        builder: (_, _) => AccountDeletedPage(onStartAgain: onStartAgain),
      ),
      GoRoute(
        path: Routes.startFailed,
        builder: (_, _) => Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(GnSpace.lg),
              child: GnStatusView.error(
                art: const Puff(state: PuffState.concerned, size: 120),
                title: 'Could not start',
                message: 'Check your connection and try again.',
                actionLabel: 'Try again',
                onAction: auth.retryGuestSignIn,
              ),
            ),
          ),
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.home,
                builder: (_, _) => const TonightPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.journal,
                builder: (_, _) => const JournalPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.insights,
                builder: (_, _) => const InsightsPage(),
              ),
            ],
          ),
          // A placeholder until feature 13 fills this tab.
          _emptyTab(
            Routes.sounds,
            title: 'Sounds',
            empty: 'No sounds yet',
            message: 'Sounds to fall asleep to are on their way.',
          ),
        ],
      ),
      GoRoute(
        path: Routes.onboarding,
        builder: (_, _) => const OnboardingPage(),
        routes: [
          GoRoute(
            path: 'auth',
            builder: (context, state) => _authPage(
              context,
              state,
              // Pops with whether it signed in, for the flow to finish.
              onSignedIn: () {
                if (context.mounted && context.canPop()) context.pop(true);
              },
            ),
          ),
        ],
      ),
      GoRoute(
        path: Routes.paywall,
        builder: (_, _) => PaywallPage(
          onboarding: onboarding.value == OnboardingStage.paywall,
        ),
      ),
      GoRoute(
        path: Routes.nightSetup,
        builder: (_, _) => const NightSetupPage(),
      ),
      GoRoute(path: Routes.sleep, builder: (_, _) => const SleepPage()),
      GoRoute(
        path: '/report/:day',
        builder: (_, state) => NightReportPage(
          day: Routes.parseDay(state.pathParameters['day']!),
          ended: state.extra as EndedNight?,
        ),
        routes: [
          GoRoute(
            path: 'sounds',
            builder: (_, state) => NightSoundsPage(
              day: Routes.parseDay(state.pathParameters['day']!),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/check-in/:day',
        builder: (context, state) {
          final day = Routes.parseDay(state.pathParameters['day']!);
          return CheckInPage(
            day: day,
            // Opened at launch, it has nothing beneath it.
            onBack: () =>
                context.canPop() ? context.pop() : context.go(Routes.home),
            onDone: (_) => state.uri.queryParameters['from'] == 'report'
                ? context.pop()
                : context.pushReplacement(Routes.report(day)),
          );
        },
      ),
      GoRoute(
        path: Routes.settings,
        builder: (_, _) => const SettingsPage(),
        routes: [
          GoRoute(
            path: 'auth',
            builder: (context, state) => _authPage(
              context,
              state,
              // A sign-in to another account may have gone home already.
              onSignedIn: () {
                if (context.mounted && context.canPop()) context.pop();
              },
            ),
          ),
          GoRoute(
            path: 'feedback',
            builder: (_, _) =>
                const HelpFeedbackPage(source: FeedbackModule.settingsSource),
          ),
          GoRoute(
            path: 'capture-debug',
            builder: (_, _) => const CaptureDebugPage(),
          ),
          GoRoute(
            path: 'delete',
            builder: (_, _) => const AccountDeletionPage(),
          ),
          GoRoute(
            path: 'alarm-debug',
            builder: (_, _) => const AlarmDebugPage(),
          ),
          GoRoute(path: 'fake-store', builder: (_, _) => const FakeStorePage()),
        ],
      ),
    ],
  );
  // Not in the redirect: it sees only the base location, never the pushed
  // pages. Going home passes the redirect again.
  var shownUid = auth.user?.id;
  auth.stream.listen((_) {
    final uid = auth.user?.id;
    if (uid == null) return;
    if (shownUid != null && uid != shownUid) {
      final to = userChangedLocation(onboarding: onboarding.value);
      if (to != null) router.go(to);
    }
    shownUid = uid;
  });
  return router;
}

/// Creating an account links the guest by email on the app's own page
/// (Studio › Account · email); signing in (`mode=sign-in`) to an existing
/// account, with Apple, Google or email, is still forge_auth's page, whose
/// mark, name and legal pages are placeholders.
Widget _authPage(
  BuildContext context,
  GoRouterState state, {
  required VoidCallback onSignedIn,
}) => state.uri.queryParameters['mode'] == 'sign-in'
    ? ForgeThemed(
        child: AuthPage(
          mark: const Icon(Icons.bedtime),
          name: 'GoodNight',
          tagline: '',
          onTerms: () {},
          onPrivacy: () {},
          strings: authStrings,
          providers: socialProviders,
          onSignedIn: onSignedIn,
        ),
      )
    : EmailAuthPage(signUp: true, onSignedIn: onSignedIn);

StatefulShellBranch _emptyTab(
  String path, {
  required String title,
  required String empty,
  required String message,
}) => StatefulShellBranch(
  routes: [
    GoRoute(
      path: path,
      builder: (_, _) =>
          EmptyTabPage(title: title, empty: empty, message: message),
    ),
  ],
);

class _StreamListenable extends ChangeNotifier {
  _StreamListenable(Stream<Object?> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
