import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';

void main() {
  // Past the steps only an account is at the paywall.
  const user = Authenticated(AuthUser(id: 'account'));
  const guest = Authenticated(AuthUser(id: 'guest', isAnonymous: true));
  const steps = OnboardingStage.steps;
  const paywall = OnboardingStage.paywall;
  const done = OnboardingStage.done;
  final day = DateTime.utc(2026, 12, 6);
  const checkInDay = '/check-in/2026-12-06';
  const report = '/report/2026-12-06';

  String? at(
    String location, {
    AuthState auth = user,
    OnboardingStage? stage = steps,
    bool? entitled = true,
    DateTime? checkIn,
    bool running = false,
    bool? deleted = false,
    bool deleting = false,
    bool changing = false,
    bool gateClosed = false,
    String? consentOwedBy,
    bool consentUnread = false,
  }) => gateRedirect(
    location,
    auth: auth,
    onboarding: stage,
    entitled: entitled,
    checkIn: checkIn,
    nightRunning: running,
    accountDeleted: deleted,
    deleting: deleting,
    userChanging: changing,
    gateClosed: gateClosed,
    consentOwedBy: consentOwedBy,
    consentUnread: consentUnread,
  );

  group('before the gate knows', () {
    test('auth unknown: the splash, wherever the app opens', () {
      expect(at(Routes.splash, auth: const AuthUnknown()), isNull);
      expect(at(Routes.home, auth: const AuthUnknown()), Routes.splash);
    });

    test('no user: Could not start', () {
      expect(
        at(Routes.splash, auth: const Unauthenticated()),
        Routes.startFailed,
      );
    });

    test('before the first onboarding value: the splash, wherever the app '
        'opens', () {
      expect(at(Routes.splash, stage: null), isNull);
      expect(at(Routes.startFailed, stage: null), Routes.splash);
      expect(at(Routes.home, stage: null), Routes.splash);
      expect(at(Routes.onboarding, stage: null), Routes.splash);
      expect(at(Routes.sleep, stage: null, running: true), Routes.splash);
      expect(at(checkInDay, stage: null), Routes.splash);
    });
  });

  group('not onboarded', () {
    test('a new install starts onboarding', () {
      expect(at(Routes.splash), Routes.onboarding);
    });

    test('an install with nights but no onboarding kept starts it too '
        '(D1 B)', () {
      // Its database has no onboarding row: in its steps, like a new one.
      expect(at(Routes.splash), Routes.onboarding);
      expect(at(Routes.home), Routes.onboarding);
      expect(at(Routes.journal), Routes.onboarding);
    });

    test('the launch check-in comes first', () {
      expect(at(Routes.splash, checkIn: day), checkInDay);
      expect(at(checkInDay), isNull);
      expect(at(report), isNull);
      // Leaving them goes home, which is onboarding until it is done.
      expect(at(Routes.home), Routes.onboarding);
    });

    test('its pages stay open, sign-in included; others lead back', () {
      expect(at(Routes.onboarding), isNull);
      expect(at(Routes.onboardingLink), isNull);
      expect(at(Routes.settings), Routes.onboarding);
      expect(at(Routes.paywall), Routes.onboarding);
      expect(at(Routes.sleep), Routes.onboarding);
    });

    test('a user change stays in it', () {
      expect(
        userChangedLocation(
          onboarding: steps,
          location: Routes.paywall,
          guest: false,
        ),
        isNull,
      );
      expect(
        userChangedLocation(
          onboarding: null,
          location: Routes.paywall,
          guest: false,
        ),
        isNull,
      );
      const other = Authenticated(AuthUser(id: 'account'));
      expect(at(Routes.onboarding, auth: other), isNull);
      expect(at(Routes.onboardingLink, auth: other), isNull);
    });
  });

  group('at the paywall', () {
    test('signed in, the paywall follows and a relaunch returns to it', () {
      expect(at(Routes.onboarding, stage: paywall), Routes.paywall);
      expect(at(Routes.onboardingLink, stage: paywall), Routes.paywall);
      expect(at(Routes.splash, stage: paywall), Routes.paywall);
      expect(at(Routes.paywall, stage: paywall), isNull);
      expect(at(Routes.home, stage: paywall), Routes.paywall);
      expect(
        userChangedLocation(
          onboarding: paywall,
          location: Routes.paywall,
          guest: false,
        ),
        Routes.paywall,
      );
    });

    test("its Account's Delete account opens; the rest of Settings does "
        'not', () {
      expect(at(Routes.accountDelete, stage: paywall), isNull);
      expect(at(Routes.settings, stage: paywall), Routes.paywall);
      expect(at(Routes.auth, stage: paywall), Routes.paywall);
    });

    test('a launch check-in still comes first', () {
      expect(at(Routes.splash, stage: paywall, checkIn: day), checkInDay);
      expect(at(report, stage: paywall), isNull);
    });
  });

  group('an account owing the consent', () {
    test('has only its step at any stage, entitled or not, after a '
        'relaunch too', () {
      for (final stage in [paywall, done]) {
        for (final entitled in [true, false, null]) {
          String? owing(String location) => at(
            location,
            stage: stage,
            entitled: entitled,
            consentOwedBy: 'account',
          );
          expect(owing(Routes.splash), Routes.onboarding);
          expect(owing(Routes.home), Routes.onboarding);
          expect(owing(Routes.paywall), Routes.onboarding);
          expect(owing(Routes.onboarding), isNull);
        }
      }
    });

    test('a launch check-in and a running night still come first', () {
      expect(
        at(Routes.splash, stage: done, consentOwedBy: 'account', checkIn: day),
        checkInDay,
      );
      expect(
        at(Routes.splash, stage: done, consentOwedBy: 'account', running: true),
        Routes.sleep,
      );
      expect(
        at(Routes.sleep, stage: done, consentOwedBy: 'account', running: true),
        isNull,
      );
      expect(at(report, stage: done, consentOwedBy: 'account'), isNull);
    });

    test('once agreed, an entitled account is home', () {
      expect(at(Routes.onboarding, stage: done), Routes.home);
      expect(at(Routes.onboarding, stage: paywall), Routes.paywall);
    });

    test("its Account's Delete account opens; the rest stays closed", () {
      for (final stage in [steps, paywall, done]) {
        expect(
          at(Routes.accountDelete, stage: stage, consentOwedBy: 'account'),
          isNull,
        );
        expect(
          at(Routes.settings, stage: stage, consentOwedBy: 'account'),
          Routes.onboarding,
        );
      }
      // Not owed: in the steps it stays closed.
      expect(at(Routes.accountDelete), Routes.onboarding);
    });

    test('not read yet, an account that signed in there stays, and is '
        'called there from nowhere else', () {
      for (final stage in [paywall, done]) {
        for (final entitled in [true, false, null]) {
          expect(
            at(
              Routes.onboarding,
              stage: stage,
              entitled: entitled,
              consentUnread: true,
            ),
            isNull,
          );
        }
      }
      expect(at(Routes.settings, stage: done, consentUnread: true), isNull);
      // A guest whose entitlement came back still goes home.
      expect(
        at(Routes.onboarding, auth: guest, stage: done, consentUnread: true),
        Routes.home,
      );
    });

    test('owed by another uid, it is ignored', () {
      expect(at(Routes.home, stage: done, consentOwedBy: 'other'), isNull);
      expect(
        at(Routes.paywall, stage: paywall, consentOwedBy: 'other'),
        isNull,
      );
    });

    test('a guest is at sign-in, not the consent', () {
      expect(
        at(
          Routes.paywall,
          auth: guest,
          stage: paywall,
          consentOwedBy: 'account',
        ),
        Routes.onboarding,
      );
    });
  });

  test('a night keeps its Sleep mode when Firebase ends the session, with a '
      'new guest or without', () {
    for (final stage in [steps, paywall, done]) {
      for (final isGuest in [true, false]) {
        expect(
          userChangedLocation(
            onboarding: stage,
            location: Routes.sleep,
            guest: isGuest,
          ),
          isNull,
        );
      }
      expect(
        at(Routes.sleep, auth: const Unauthenticated(), stage: stage),
        isNull,
      );
    }
    for (final entitled in [true, false, null]) {
      expect(
        at(Routes.sleep, auth: guest, stage: done, entitled: entitled),
        isNull,
      );
    }
  });

  test("a user change on onboarding's pages moves nothing", () {
    expect(
      userChangedLocation(
        onboarding: done,
        location: Routes.onboardingLink,
        guest: false,
      ),
      isNull,
    );
    expect(
      userChangedLocation(
        onboarding: paywall,
        location: Routes.onboarding,
        guest: false,
      ),
      isNull,
    );
    expect(
      userChangedLocation(
        onboarding: done,
        location: Routes.auth,
        guest: false,
      ),
      Routes.home,
    );
  });

  group('a guest due at the paywall', () {
    // Signed out from the paywall's Account, or from Settings and lapsed.
    test("is at the steps' sign-in instead, also after a relaunch", () {
      expect(
        at(Routes.paywall, auth: guest, stage: paywall),
        Routes.onboarding,
      );
      expect(at(Routes.splash, auth: guest, stage: paywall), Routes.onboarding);
      expect(at(Routes.onboarding, auth: guest, stage: paywall), isNull);
      expect(at(Routes.onboardingSignIn, auth: guest, stage: paywall), isNull);
      expect(
        at(Routes.accountDelete, auth: guest, stage: paywall),
        Routes.onboarding,
      );
    });

    test('lapsed, the same; a launch check-in and a night still come '
        'first', () {
      String? lapsedGuest(String location, {DateTime? checkIn}) => at(
        location,
        auth: guest,
        stage: done,
        entitled: false,
        checkIn: checkIn,
      );
      expect(lapsedGuest(Routes.splash), Routes.onboarding);
      expect(lapsedGuest(Routes.home), Routes.onboarding);
      expect(lapsedGuest(Routes.paywall), Routes.onboarding);
      expect(lapsedGuest(Routes.onboarding), isNull);
      expect(lapsedGuest(Routes.splash, checkIn: day), checkInDay);
      expect(lapsedGuest(Routes.sleep), isNull);
      expect(lapsedGuest(report), isNull);
    });

    test('done, its entitlement back (renewed, restored) lets it home '
        'again', () {
      expect(
        at(Routes.onboarding, auth: guest, stage: done, entitled: false),
        isNull,
      );
      expect(
        at(Routes.onboarding, auth: guest, stage: done, entitled: true),
        Routes.home,
      );
    });

    test('an entitlement not known yet blocks nothing, and takes them '
        'nowhere from sign-in', () {
      expect(at(Routes.home, auth: guest, stage: done, entitled: null), isNull);
      expect(
        at(Routes.onboarding, auth: guest, stage: done, entitled: null),
        isNull,
      );
      expect(
        at(Routes.paywall, auth: guest, stage: done, entitled: null),
        Routes.home,
      );
    });

    test('a new one goes there at once, but in the steps stays', () {
      for (final stage in [paywall, done]) {
        for (final from in [Routes.home, Routes.paywall]) {
          expect(
            userChangedLocation(onboarding: stage, location: from, guest: true),
            Routes.onboarding,
          );
        }
      }
      expect(
        userChangedLocation(
          onboarding: steps,
          location: Routes.home,
          guest: true,
        ),
        isNull,
      );
    });

    test('signed in again, the paywall follows', () {
      expect(at(Routes.onboarding, stage: paywall), Routes.paywall);
    });
  });

  group('while the user changes', () {
    test('no page moves, whatever the entitlement says meanwhile', () {
      for (final entitled in [true, false, null]) {
        for (final location in [
          Routes.home,
          Routes.settings,
          Routes.paywall,
          Routes.onboarding,
        ]) {
          expect(
            at(location, stage: done, entitled: entitled, changing: true),
            isNull,
          );
        }
      }
    });

    test('Account deleted still comes at once, and the gate holds nobody', () {
      expect(
        at(Routes.accountDelete, deleted: true, changing: true),
        Routes.accountDeleted,
      );
      expect(at(Routes.splash, stage: done, changing: true), Routes.home);
    });

    test('it is a user shown who is no longer the signed-in one', () {
      const same = AuthUser(id: 'account');
      const other = AuthUser(id: 'guest', isAnonymous: true);
      expect(isUserChanging(user, same), isFalse);
      expect(isUserChanging(user, null), isTrue);
      expect(isUserChanging(user, other), isTrue);
      expect(isUserChanging(const AuthUnknown(), null), isFalse);
      expect(isUserChanging(const Unauthenticated(), null), isFalse);
    });
  });

  group('onboarded', () {
    test('home at launch; onboarding and the paywall lead home', () {
      expect(at(Routes.splash, stage: done), Routes.home);
      expect(at(Routes.paywall, stage: done), Routes.home);
      expect(at(Routes.onboarding, stage: done), Routes.home);
      expect(at(Routes.home, stage: done), isNull);
      expect(at(Routes.settings, stage: done), isNull);
      expect(at(Routes.sleep, stage: done), isNull);
      expect(
        userChangedLocation(
          onboarding: done,
          location: Routes.paywall,
          guest: false,
        ),
        Routes.home,
      );
    });

    test('a launch check-in still comes first', () {
      expect(at(Routes.splash, stage: done, checkIn: day), checkInDay);
    });

    test('a night running at launch opens home as before', () {
      expect(at(Routes.splash, stage: done, running: true), Routes.home);
    });
  });

  group('a night running at launch', () {
    test('before onboarding is done, Sleep mode opens and stays', () {
      expect(at(Routes.splash, running: true), Routes.sleep);
      expect(at(Routes.sleep, running: true), isNull);
      expect(at(Routes.splash, stage: paywall, running: true), Routes.sleep);
      expect(at(Routes.sleep, stage: paywall, running: true), isNull);
    });

    test('its end opens the report; leaving goes back to the stage', () {
      expect(at(report, running: true), isNull);
      expect(at(Routes.home, running: true), Routes.onboarding);
      expect(at(Routes.home, stage: paywall, running: true), Routes.paywall);
    });

    test('a check-in still comes first', () {
      expect(at(Routes.splash, running: true, checkIn: day), checkInDay);
    });
  });

  group('onboarded without the entitlement', () {
    String? lapsed(
      String location, {
      DateTime? checkIn,
      bool running = false,
    }) => at(
      location,
      stage: done,
      entitled: false,
      checkIn: checkIn,
      running: running,
    );

    test('only the paywall opens', () {
      expect(lapsed(Routes.splash), Routes.paywall);
      expect(lapsed(Routes.home), Routes.paywall);
      expect(lapsed(Routes.journal), Routes.paywall);
      expect(lapsed(Routes.settings), Routes.paywall);
      expect(lapsed(Routes.onboarding), Routes.paywall);
      expect(lapsed(Routes.paywall), isNull);
    });

    test("the paywall's Account opens Delete account; Settings stays "
        'closed', () {
      expect(lapsed(Routes.accountDelete), isNull);
      expect(lapsed(Routes.feedback), Routes.paywall);
    });

    test("a night's own pages stay open, Sleep mode included", () {
      expect(lapsed(Routes.splash, checkIn: day), checkInDay);
      expect(lapsed(Routes.splash, running: true), Routes.sleep);
      // Lapsed during the night: its Sleep mode is not taken away.
      expect(lapsed(Routes.sleep), isNull);
      expect(lapsed(report), isNull);
    });

    test('with it again, the paywall leads home', () {
      expect(at(Routes.paywall, stage: done), Routes.home);
    });

    test('an entitlement not known yet blocks nothing', () {
      expect(at(Routes.splash, stage: done, entitled: null), Routes.home);
      expect(at(Routes.settings, stage: done, entitled: null), isNull);
    });

    test("the paywall waits while the gate's page is over the app", () {
      String? closed(String location) =>
          at(location, stage: done, entitled: false, gateClosed: true);
      expect(closed(Routes.home), isNull);
      expect(closed(Routes.splash), Routes.home);
      expect(closed(Routes.paywall), Routes.home);
      expect(closed(Routes.sleep), isNull);
      // Before onboarding is done, its own paywall step stays.
      expect(
        at(Routes.paywall, stage: paywall, entitled: false, gateClosed: true),
        isNull,
      );
    });

    test('before onboarding is done, the entitlement changes nothing', () {
      expect(at(Routes.onboarding, entitled: false), isNull);
      expect(at(Routes.paywall, stage: paywall, entitled: false), isNull);
      expect(at(Routes.paywall, stage: paywall, entitled: null), isNull);
    });
  });

  group('account deleted', () {
    test('before the mark is read: the splash', () {
      expect(at(Routes.splash, deleted: null), isNull);
      expect(at(Routes.home, stage: done, deleted: null), Routes.splash);
    });

    test('Account deleted, wherever the app is, launch check-in and '
        'onboarding included', () {
      expect(at(Routes.splash, deleted: true), Routes.accountDeleted);
      expect(at(Routes.accountDelete, deleted: true), Routes.accountDeleted);
      expect(at(Routes.onboarding, deleted: true), Routes.accountDeleted);
      expect(
        at(Routes.splash, deleted: true, checkIn: day),
        Routes.accountDeleted,
      );
      expect(at(Routes.accountDeleted, deleted: true), isNull);
    });

    test('while the account is being deleted the page stays, the phone '
        'cleared or only the sign-in left', () {
      expect(at(Routes.accountDelete, deleting: true), isNull);
      expect(at(Routes.accountDelete, deleting: true, deleted: true), isNull);
      expect(at(Routes.accountDelete, deleted: true), Routes.accountDeleted);
    });

    test('Start again leads to Welcome', () {
      expect(at(Routes.accountDeleted), Routes.onboarding);
      expect(at(Routes.accountDeleted, stage: done), Routes.home);
    });
  });
}
