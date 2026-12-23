import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_analytics/forge_analytics.dart';
import 'package:go_router/go_router.dart';

import '../core/design/design.dart';
import '../core/l10n/l10n.dart';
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
import '../features/language/presentation/language_page.dart';
import '../features/onboarding/domain/onboarding.dart';
import '../features/onboarding/presentation/onboarding_page.dart';
import '../features/sounds/presentation/night_sounds_page.dart';
import '../features/soundscape/presentation/sounds_page.dart';
import '../features/subscription/presentation/fake_store_page.dart';
import '../features/subscription/presentation/paywall_page.dart';
import '../features/tonight/presentation/tonight_page.dart';
import '../features/tracked_night/domain/ended_night.dart';
import '../features/tracked_night/presentation/check_in_page.dart';
import '../features/tracked_night/presentation/night_report_page.dart';
import '../features/tracked_night/presentation/night_setup_page.dart';
import '../features/tracked_night/presentation/sleep_page.dart';
import 'app_shell.dart';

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

  /// The Sounds tab with the catalog theme [id] picked (an announcement's
  /// link).
  static String soundsTheme(String id) =>
      Uri(path: sounds, queryParameters: {'theme': id}).toString();
  static const settings = '/settings';
  static const auth = '$settings/auth';
  static const signIn = '$auth?mode=sign-in';
  static const feedback = '$settings/feedback';

  /// Help and feedback from the review prompt's Write to us.
  static const ratingFeedback = '/feedback';
  static const language = '$settings/language';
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

/// Whether [auth] still shows a user who is not Firebase's [current] one:
/// signed out, until the next guest is created (forge_auth's `AuthCubit`
/// says nothing of a sign-out before that), or just replaced.
bool isUserChanging(AuthState auth, AuthUser? current) =>
    auth is Authenticated && auth.user.id != current?.id;

/// Where the router sends [location], or null to stay: nowhere while an
/// account is being [deleting] (forge_account's `DeletionUnderway`), so its
/// page stays while the phone is cleared and if only the sign-in is left,
/// nor while the [userChanging] ([isUserChanging]): the entitlement is then
/// nobody's, not a lapse of the user shown.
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
/// pages open (the paywall's include Delete account, which its Account
/// opens), with a launch check-in, Sleep mode while that night runs, and
/// the report. Once done, a user known not to be [entitled] is back
/// at the paywall as in its stage, and Sleep mode stays open for a night
/// they are in. A guest due at the paywall (signed out there, or lapsed)
/// is at onboarding's steps instead, which resume at sign-in, and so is an
/// account owing the consent ([consentOwedBy] is its uid), entitled or
/// not, with Delete account open from the step's Account; one that signed in
/// there stays while its consent is not read yet ([consentUnread]). An
/// entitlement not known yet (null) blocks nothing and takes no guest from
/// the steps, where signing out led ([userChangedLocation]), and
/// neither does one while the app gate is [gateClosed] (an update required
/// or maintenance), whose page is over the app.
String? gateRedirect(
  String location, {
  required AuthState auth,
  required OnboardingStage? onboarding,
  bool? entitled,
  DateTime? checkIn,
  bool nightRunning = false,
  bool? accountDeleted = false,
  bool deleting = false,
  bool userChanging = false,
  bool gateClosed = false,
  String? consentOwedBy,
  bool consentUnread = false,
}) {
  if (deleting) return null;
  final atGate = _atGate(location);
  // Account deleted comes at once, and nobody is held at the gate.
  if (userChanging && !atGate && accountDeleted == false) return null;
  final lapsed =
      onboarding == OnboardingStage.done && entitled == false && !gateClosed;
  final guest = auth is Authenticated && auth.user.isAnonymous;
  final owing =
      !guest &&
      auth is Authenticated &&
      (auth.user.id == consentOwedBy ||
          consentUnread && location.startsWith(Routes.onboarding));
  final stage = switch (lapsed ? OnboardingStage.paywall : onboarding) {
    // An account owing the consent has only its step, whatever the stage
    // and the entitlement.
    final _? when owing => OnboardingStage.steps,
    // A guest cannot subscribe: the account comes first, at the steps'
    // sign-in, where the flow resumes past the steps.
    OnboardingStage.paywall when guest => OnboardingStage.steps,
    final stage => stage,
  };
  final target = switch (auth) {
    AuthUnknown() => Routes.splash,
    // A night runs on without a user: its page keeps its alarm.
    Unauthenticated() when location == Routes.sleep => null,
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
              location.startsWith(Routes.onboarding) &&
                  !(guest && entitled == null) ||
              location == Routes.accountDeleted
          ? Routes.home
          : null,
    Authenticated() =>
      _opensBeforeDone(
            location,
            stage!,
            nightRunning: nightRunning || lapsed,
            owing: owing,
          )
          ? null
          : _stageHome(stage),
  };
  return target == location ? null : target;
}

/// Whether [location] is one the app starts at, before any of its pages.
bool _atGate(String location) =>
    location == Routes.startFailed || location == Routes.splash;

/// How long the splash waits for what the launch found: recovering a loud
/// night can take minutes, and goes on behind the page that opens instead.
const launchLimit = Duration(seconds: 10);

Future<T> _readAtLaunch<T>(Future<T> read, {required T orElse}) async {
  try {
    return await read;
  } catch (error, stack) {
    Log.e('router', 'launch not read', error, stack);
    return orElse;
  }
}

String _stageHome(OnboardingStage stage) =>
    stage == OnboardingStage.paywall ? Routes.paywall : Routes.onboarding;

bool _opensBeforeDone(
  String location,
  OnboardingStage stage, {
  required bool nightRunning,
  required bool owing,
}) =>
    (stage == OnboardingStage.paywall
        ? location == Routes.paywall
        : location.startsWith(Routes.onboarding)) ||
    // The Account of the paywall or of the consent owed.
    (stage == OnboardingStage.paywall || owing) &&
        location == Routes.accountDelete ||
    nightRunning && location == Routes.sleep ||
    location.startsWith('/check-in/') ||
    location.startsWith('/report/');

/// Where a new user goes. A new [guest] (signing out starts one) past the
/// steps goes to onboarding, which opens at sign-in
/// (`OnboardingCubit.load`). An account that replaced the guest goes home
/// once onboarding is done, or to the paywall at its stage. In the steps,
/// the flow stays, and its sign-in moves on to the paywall (Studio › D8 A).
/// A change made on onboarding's own pages (its sign-in) moves nothing:
/// the flow goes on from there. Nor does one during a night (a session
/// Firebase ended), whose Sleep mode runs its smart wake and its alarm;
/// leaving it passes [gateRedirect].
String? userChangedLocation({
  required OnboardingStage? onboarding,
  required String location,
  required bool guest,
}) => location.startsWith(Routes.onboarding) || location == Routes.sleep
    ? null
    : switch (onboarding) {
        OnboardingStage.steps || null => null,
        _ when guest => Routes.onboarding,
        OnboardingStage.done => Routes.home,
        OnboardingStage.paywall => Routes.paywall,
      };

/// All routes live here. The app always has a user, a guest at first;
/// [Routes.startFailed] shows only when the guest could not be created.
/// The first time past the gate opens the launch check-in when there is
/// one ([gateRedirect]).
GoRouter buildRouter(
  AuthCubit auth, {
  required GetCurrentUser currentUser,
  required Future<DateTime?> checkIn,
  required Future<bool> nightRunning,
  required ValueListenable<OnboardingStage?> onboarding,
  required ValueListenable<String?> consentOwedBy,
  required ValueListenable<bool> consentUnread,
  required ValueListenable<bool?> entitled,
  required ValueListenable<bool?> accountDeleted,
  required ValueListenable<bool> deleting,
  required ValueListenable<bool> gateClosed,
  required VoidCallback onStartAgain,
}) {
  // Opened once, as the splash is left; null from then on. Not before it is
  // read: a refresh drops the redirect that waits for it. Together under
  // [launchLimit]: a check-in still read is of a night being ended, whose
  // Sleep mode must not open either.
  Future<(DateTime?, bool)>? launch =
      (
        _readAtLaunch(checkIn, orElse: null),
        _readAtLaunch(nightRunning, orElse: false),
      ).wait.timeout(
        launchLimit,
        onTimeout: () {
          Log.e(
            'router',
            'launch still read after $launchLimit, opened without',
          );
          return (null, false);
        },
      );
  // Whether a night ran at launch: its Sleep mode stays open before
  // onboarding is done.
  var running = false;
  late final GoRouter router;
  // Not in the redirect: it sees only the base location, never the pushed
  // pages. Going there passes the redirect again. Listens before
  // [_redirectAgain] does, which would leave the splash for home first
  // (Could not start, then Try again).
  var shownUid = auth.user?.id;
  auth.stream.listen((_) {
    final user = auth.user;
    if (user == null) return;
    final uid = user.id;
    if (shownUid != null && uid != shownUid) {
      final to = userChangedLocation(
        onboarding: onboarding.value,
        location: router.routerDelegate.currentConfiguration.uri.path,
        guest: user.isAnonymous,
      );
      if (to != null) router.go(to);
    }
    shownUid = uid;
  });
  router = GoRouter(
    initialLocation: Routes.splash,
    // Only what can change the redirect.
    refreshListenable: _RedirectSources(
      Listenable.merge([
        _StreamListenable(
          auth.stream.map((state) => state.runtimeType).distinct(),
        ),
        onboarding,
        consentOwedBy,
        consentUnread,
        entitled,
        accountDeleted,
        deleting,
        gateClosed,
      ]),
      () => _redirectAgain(router),
    ),
    redirect: (context, state) {
      final location = state.matchedLocation;
      final atGate = _atGate(location);
      String? to((DateTime?, bool) launched) => gateRedirect(
        location,
        auth: auth.state,
        onboarding: onboarding.value,
        entitled: entitled.value,
        checkIn: launched.$1,
        nightRunning: atGate ? launched.$2 : running,
        accountDeleted: accountDeleted.value,
        deleting: deleting.value,
        userChanging: isUserChanging(auth.state, currentUser()),
        gateClosed: gateClosed.value,
        consentOwedBy: consentOwedBy.value,
        consentUnread: consentUnread.value,
      );
      final leaving =
          auth.state is Authenticated &&
          onboarding.value != null &&
          accountDeleted.value != null &&
          atGate;
      if (leaving && launch != null) {
        return launch!.then((found) {
          launch = null;
          running = found.$2;
          return to(found);
        });
      }
      return to((null, false));
    },
    routes: [
      GoRoute(
        path: Routes.splash,
        // The plain ground for the moment auth takes to start; an app
        // with its own SplashScreen puts it here.
        builder: (_, _) => const Scaffold(),
      ),
      namedScreen(
        'account_deleted',
        GoRoute(
          path: Routes.accountDeleted,
          builder: (_, _) => AccountDeletedPage(onStartAgain: onStartAgain),
        ),
      ),
      namedScreen(
        'start_failed',
        GoRoute(
          path: Routes.startFailed,
          builder: (context, _) => Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(GnSpace.lg),
                child: GnStatusView.error(
                  art: const Puff(state: PuffState.concerned, size: 120),
                  title: context.l10n.appStartFailedTitle,
                  message: context.l10n.appStartFailedMessage,
                  actionLabel: context.l10n.appTryAgain,
                  onAction: auth.retryGuestSignIn,
                ),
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
              namedScreen(
                'tonight',
                GoRoute(
                  path: Routes.home,
                  builder: (_, _) => const TonightPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              namedScreen(
                'journal',
                GoRoute(
                  path: Routes.journal,
                  builder: (_, _) => const JournalPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              namedScreen(
                'insights',
                GoRoute(
                  path: Routes.insights,
                  builder: (_, _) => const InsightsPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              namedScreen(
                'sounds',
                GoRoute(
                  path: Routes.sounds,
                  builder: (_, state) =>
                      SoundsPage(theme: state.uri.queryParameters['theme']),
                ),
              ),
            ],
          ),
        ],
      ),
      namedScreen(
        'onboarding',
        GoRoute(
          path: Routes.onboarding,
          builder: (_, _) => const OnboardingPage(),
          routes: [
            namedScreen(
              'onboarding_email',
              GoRoute(
                path: 'auth',
                // The flow closes it (`leaveEmailSignIn`).
                builder: (_, state) => _authPage(state),
              ),
            ),
          ],
        ),
      ),
      namedScreen(
        'paywall',
        GoRoute(
          path: Routes.paywall,
          builder: (_, _) => PaywallPage(
            onboarding: onboarding.value == OnboardingStage.paywall,
          ),
        ),
      ),
      namedScreen(
        'feedback_rating',
        GoRoute(
          path: Routes.ratingFeedback,
          builder: (_, _) =>
              const HelpFeedbackPage(source: FeedbackModule.ratingSource),
        ),
      ),
      namedScreen(
        'night_setup',
        GoRoute(
          path: Routes.nightSetup,
          builder: (_, _) => const NightSetupPage(),
        ),
      ),
      namedScreen(
        'sleep_mode',
        GoRoute(path: Routes.sleep, builder: (_, _) => const SleepPage()),
      ),
      namedScreen(
        'night_report',
        GoRoute(
          path: '/report/:day',
          builder: (_, state) => NightReportPage(
            day: Routes.parseDay(state.pathParameters['day']!),
            ended: state.extra as EndedNight?,
          ),
          routes: [
            namedScreen(
              'night_sounds',
              GoRoute(
                path: 'sounds',
                builder: (_, state) => NightSoundsPage(
                  day: Routes.parseDay(state.pathParameters['day']!),
                ),
              ),
            ),
          ],
        ),
      ),
      namedScreen(
        'check_in',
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
      ),
      namedScreen(
        'settings',
        GoRoute(
          path: Routes.settings,
          builder: (_, _) => const SettingsPage(),
          routes: [
            namedScreen(
              'settings_email',
              GoRoute(
                path: 'auth',
                builder: (context, state) => _authPage(
                  state,
                  // A sign-in to another account may have gone home already.
                  onSignedIn: () =>
                      closePushedPage(GoRouter.of(context), state.pageKey),
                ),
              ),
            ),
            namedScreen(
              'feedback',
              GoRoute(
                path: 'feedback',
                builder: (_, _) => const HelpFeedbackPage(
                  source: FeedbackModule.settingsSource,
                ),
              ),
            ),
            namedScreen(
              'language',
              GoRoute(
                path: 'language',
                builder: (_, _) => const LanguagePage(),
              ),
            ),
            GoRoute(
              path: 'capture-debug',
              builder: (_, _) => const CaptureDebugPage(),
            ),
            namedScreen(
              'account_delete',
              GoRoute(
                path: 'delete',
                builder: (_, _) => const AccountDeletionPage(),
              ),
            ),
            GoRoute(
              path: 'alarm-debug',
              builder: (_, _) => const AlarmDebugPage(),
            ),
            GoRoute(
              path: 'fake-store',
              builder: (_, _) => const FakeStorePage(),
            ),
          ],
        ),
      ),
    ],
  );
  return router;
}

/// The key of the page pushed at [location], or null when it is not open.
LocalKey? pushedPage(GoRouter router, String location) => router
    .routerDelegate
    .currentConfiguration
    .matches
    .whereType<ImperativeRouteMatch>()
    .where((page) => page.matchedLocation == location)
    .lastOrNull
    ?.pageKey;

/// Closes the page pushed as [key] ([pushedPage]) with its own sheets and
/// dialogs. Nothing once it is gone: closed with back, or left behind where
/// the router led. A `pop` would then close another page.
void closePushedPage(GoRouter router, LocalKey key) {
  final open = router.routerDelegate.currentConfiguration;
  final page = open.matches
      .whereType<ImperativeRouteMatch>()
      .where((page) => page.pageKey == key)
      .firstOrNull;
  if (page == null) return;
  router.restore(open.remove(page));
  page.complete();
}

/// The router's `refreshListenable`, so followed until the router is
/// disposed, with [_again] ([_redirectAgain]) in place of its own refresh.
class _RedirectSources implements Listenable {
  const _RedirectSources(this._sources, this._again);

  final Listenable _sources;
  final VoidCallback _again;

  @override
  void addListener(VoidCallback _) => _sources.addListener(_again);

  @override
  void removeListener(VoidCallback _) => _sources.removeListener(_again);
}

/// Passes the open pages by the redirect again. Not GoRouter's own refresh,
/// which opens a copy of the pages last reported to the platform, a frame
/// behind: a page closed in the frame of a refresh, before or after it, came
/// back as a new one, and a pushed page left open lost its caller, who never
/// got its result.
void _redirectAgain(GoRouter router) {
  final open = router.routerDelegate.currentConfiguration;
  // Empty before the first page.
  open.isEmpty ? router.refresh() : router.restore(open);
}

/// The email page (Studio › Account · email): creating an account links
/// the guest; `mode=sign-in` signs in to an existing one, with Apple and
/// Google above the form.
Widget _authPage(GoRouterState state, {VoidCallback? onSignedIn}) =>
    EmailAuthPage(
      signUp: state.uri.queryParameters['mode'] != 'sign-in',
      onSignedIn: onSignedIn,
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
