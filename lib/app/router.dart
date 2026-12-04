import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_support/forge_support.dart';
import 'package:forge_ui/forge_ui.dart';
import 'package:go_router/go_router.dart';

import '../features/account/presentation/delete_account.dart';
import '../features/account/presentation/settings_page.dart';
import '../features/feedback/feedback_module.dart';
import '../features/home/presentation/home_page.dart';

abstract final class Routes {
  static const splash = '/splash';
  static const startFailed = '/start-failed';
  static const home = '/';
  static const settings = '/settings';
  static const auth = '$settings/auth';
  static const signIn = '$auth?mode=sign-in';
  static const feedback = '$settings/feedback';
  static const accountDelete = '$settings/delete';
}

/// The sign-in providers beside email. Apple on Apple platforms only:
/// elsewhere it would need a Services ID.
List<SocialProvider> get socialProviders => [
  if (defaultTargetPlatform case TargetPlatform.iOS || TargetPlatform.macOS)
    SocialProvider.apple,
  SocialProvider.google,
];

/// All routes live here. The app always has a user, a guest at first;
/// [Routes.startFailed] shows only when the guest could not be created.
GoRouter buildRouter(AuthCubit auth) {
  final router = GoRouter(
    initialLocation: Routes.splash,
    // Refresh only when the redirect can change. A refresh re-parses the
    // current location; if it lands while a page pops itself on the same
    // auth change (AuthPage.onSignedIn), it restores that page.
    refreshListenable: _StreamListenable(
      auth.stream.map((state) => state.runtimeType).distinct(),
    ),
    redirect: (context, state) {
      final atGate =
          state.matchedLocation == Routes.startFailed ||
          state.matchedLocation == Routes.splash;
      return switch (auth.state) {
        AuthUnknown() => Routes.splash,
        Unauthenticated() => Routes.startFailed,
        Authenticated() => atGate ? Routes.home : null,
      };
    },
    routes: [
      GoRoute(
        path: Routes.splash,
        // The plain ground for the moment auth takes to start; an app
        // with its own SplashScreen puts it here.
        builder: (_, _) => const Scaffold(),
      ),
      GoRoute(
        path: Routes.startFailed,
        builder: (_, _) => Scaffold(
          body: ErrorView(
            title: 'Could not start',
            message: 'Check your connection and try again.',
            retryLabel: 'Try again',
            onRetry: auth.retryGuestSignIn,
          ),
        ),
      ),
      GoRoute(path: Routes.home, builder: (_, _) => const HomePage()),
      GoRoute(
        path: Routes.settings,
        builder: (_, _) => const SettingsPage(),
        routes: [
          GoRoute(
            path: 'auth',
            // Email links the guest in create mode; sign-in replaces it.
            // Placeholders until the app has its mark, name and legal pages.
            builder: (context, state) => AuthPage(
              mark: const Icon(Icons.bedtime),
              name: 'GoodNight',
              tagline: '',
              onTerms: () {},
              onPrivacy: () {},
              providers: socialProviders,
              initialSignUp: state.uri.queryParameters['mode'] != 'sign-in',
              // A sign-in to another account may have gone home already.
              onSignedIn: () {
                if (context.mounted && context.canPop()) context.pop();
              },
            ),
          ),
          GoRoute(
            path: 'feedback',
            builder: (_, _) =>
                const FeedbackPage(source: FeedbackModule.settingsSource),
          ),
          GoRoute(
            path: 'delete',
            builder: (_, _) =>
                const DeleteAccountPage(strings: deleteAccountStrings),
          ),
        ],
      ),
    ],
  );
  // A new user (signing out or deleting starts a new guest; signing in to
  // an existing account replaces the guest) starts again at home. Not in
  // the redirect: it sees only the base location, never the pushed pages.
  var shownUid = auth.user?.id;
  auth.stream.listen((_) {
    final uid = auth.user?.id;
    if (uid == null) return;
    if (shownUid != null && uid != shownUid) router.go(Routes.home);
    shownUid = uid;
  });
  return router;
}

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
