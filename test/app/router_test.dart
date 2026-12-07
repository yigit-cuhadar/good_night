import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:good_night/app/router.dart';

void main() {
  group('gateRedirect', () {
    const user = Authenticated(AuthUser(id: 'guest', isAnonymous: true));

    String? at(
      String location, {
      AuthState auth = user,
      bool? done = false,
      DateTime? checkIn,
    }) => gateRedirect(
      location,
      auth: auth,
      onboardingDone: done,
      checkIn: checkIn,
    );

    test('waits on the splash for auth and for onboarding to be read', () {
      expect(at(Routes.splash, auth: const AuthUnknown()), isNull);
      expect(at(Routes.home, auth: const AuthUnknown()), Routes.splash);
      expect(at(Routes.splash, done: null), isNull);
      expect(at(Routes.startFailed, done: null), Routes.splash);
    });

    test('without a user, Could not start', () {
      expect(
        at(Routes.splash, auth: const Unauthenticated()),
        Routes.startFailed,
      );
    });

    test('a new install starts onboarding', () {
      expect(at(Routes.splash), Routes.onboarding);
    });

    test('an install with nights but no onboarding kept starts it too '
        '(D1 B)', () {
      // Its database has no onboarding row: not done, like a new one.
      expect(at(Routes.splash), Routes.onboarding);
      expect(at(Routes.home), Routes.onboarding);
      expect(at(Routes.journal), Routes.onboarding);
    });

    test('the launch check-in comes first, onboarding done or not', () {
      final day = DateTime.utc(2026, 12, 6);
      expect(at(Routes.splash, checkIn: day), '/check-in/2026-12-06');
      expect(
        at(Routes.splash, done: true, checkIn: day),
        '/check-in/2026-12-06',
      );
      expect(at('/check-in/2026-12-06'), isNull);
      expect(at('/report/2026-12-06'), isNull);
      // Leaving them goes home, which is onboarding until it is done.
      expect(at(Routes.home), Routes.onboarding);
    });

    test('during onboarding its pages stay, sign-in included', () {
      expect(at(Routes.onboarding), isNull);
      expect(at(Routes.onboardingLink), isNull);
      expect(at(Routes.settings), Routes.onboarding);
      expect(at(Routes.paywall), Routes.onboarding);
    });

    test('a user change during onboarding stays in it', () {
      expect(userChangedLocation(onboardingDone: false), isNull);
      expect(userChangedLocation(onboardingDone: null), isNull);
      const other = Authenticated(AuthUser(id: 'account'));
      expect(at(Routes.onboarding, auth: other), isNull);
      expect(at(Routes.onboardingLink, auth: other), isNull);
    });

    test('done: home at launch, the paywall from onboarding, a user change '
        'home', () {
      expect(at(Routes.splash, done: true), Routes.home);
      expect(at(Routes.onboarding, done: true), Routes.paywall);
      expect(at(Routes.onboardingLink, done: true), Routes.paywall);
      expect(at(Routes.paywall, done: true), isNull);
      expect(at(Routes.home, done: true), isNull);
      expect(at(Routes.settings, done: true), isNull);
      expect(userChangedLocation(onboardingDone: true), Routes.home);
    });
  });
}
