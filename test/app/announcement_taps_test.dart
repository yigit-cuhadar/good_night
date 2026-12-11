import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/admin/announcement_destinations.dart';
import 'package:good_night/app/announcement_taps.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/features/announcements/announcements_module.dart';

void main() {
  const tonight = (to: Routes.home, push: false);
  Destination? destination(
    String payload, {
    List<String> open = const [Routes.home],
    bool? entitled = true,
  }) => announcementDestination(payload, open: open, entitled: entitled);

  group('isAnnouncementTap', () {
    test("an announcement's link or its payload without one", () {
      expect(isAnnouncementTap(AnnouncementsModule.tapPayload), isTrue);
      expect(isAnnouncementTap('/journal'), isTrue);
    });

    test("the reminders' taps, none and a link outside the app are not", () {
      expect(isAnnouncementTap('bedtime'), isFalse);
      expect(isAnnouncementTap('trial'), isFalse);
      expect(isAnnouncementTap(null), isFalse);
      expect(isAnnouncementTap('https://example.com/journal'), isFalse);
      expect(isAnnouncementTap('//example.com'), isFalse);
    });
  });

  group('tapWaits', () {
    test('while the app starts', () {
      expect(tapWaits(const []), isTrue);
      expect(tapWaits(const [Routes.splash]), isTrue);
      expect(tapWaits(const [Routes.startFailed]), isTrue);
    });

    test('not once anything else is in front', () {
      expect(tapWaits(const [Routes.home]), isFalse);
      expect(tapWaits(const [Routes.onboarding]), isFalse);
      expect(tapWaits(const [Routes.sleep]), isFalse);
    });
  });

  group('announcementDestination', () {
    test('the tabs are gone to', () {
      expect(destination('/journal'), (to: Routes.journal, push: false));
      expect(
        destination('/insights', open: const [Routes.home, Routes.settings]),
        (to: Routes.insights, push: false),
      );
      expect(destination('/sounds'), (to: Routes.sounds, push: false));
      expect(destination('/'), tonight);
    });

    test('a theme opens the Sounds tab with it picked', () {
      expect(destination('/sounds?theme=night_garden'), (
        to: Routes.soundsTheme('night_garden'),
        push: false,
      ));
      expect(Routes.soundsTheme('night_garden'), '/sounds?theme=night_garden');
    });

    test('a theme id of another form opens the Sounds tab alone', () {
      for (final link in [
        '/sounds?theme=',
        '/sounds?theme=a%2Fb',
        '/sounds?theme=${'x' * 65}',
      ]) {
        expect(destination(link), (to: Routes.sounds, push: false));
      }
    });

    test('Settings is pushed, and stays when already open', () {
      expect(destination('/settings'), (to: Routes.settings, push: true));
      expect(
        destination(
          '/settings',
          open: const [Routes.home, Routes.settings, Routes.language],
        ),
        isNull,
      );
    });

    test('without a link, with an unknown one or the paywall, Tonight', () {
      expect(destination(AnnouncementsModule.tapPayload), tonight);
      expect(destination('/programs/p1'), tonight);
      expect(destination(Routes.accountDelete), tonight);
      expect(destination(Routes.paywall), tonight);
      expect(destination('https://example.com'), tonight);
    });

    test('an unknown entitlement blocks nothing, as in the router', () {
      expect(destination('/journal', entitled: null), (
        to: Routes.journal,
        push: false,
      ));
    });

    test('dropped while the user is known not to be entitled', () {
      for (final payload in [
        '/journal',
        Routes.paywall,
        AnnouncementsModule.tapPayload,
      ]) {
        expect(
          destination(payload, open: const [Routes.paywall], entitled: false),
          isNull,
        );
      }
    });

    test('dropped over a night, check-in, onboarding or a deletion', () {
      for (final open in [
        const [Routes.sleep],
        const [Routes.home, Routes.nightSetup],
        ['/check-in/2026-12-10'],
        ['/report/2026-12-10', '/check-in/2026-12-10?from=report'],
        const [Routes.onboarding],
        const [Routes.onboarding, Routes.onboardingLink],
        const [Routes.paywall],
        const [Routes.accountDeleted],
        const [Routes.home, Routes.settings, Routes.accountDelete],
      ]) {
        expect(destination('/journal', open: open), isNull, reason: '$open');
        expect(
          destination(AnnouncementsModule.tapPayload, open: open),
          isNull,
          reason: '$open',
        );
      }
    });

    test("opens over a night's report and the pages above Tonight", () {
      expect(destination('/insights', open: ['/report/2026-12-10']), (
        to: Routes.insights,
        push: false,
      ));
      expect(
        destination('/journal', open: const [Routes.home, Routes.feedback]),
        (to: Routes.journal, push: false),
      );
    });
  });

  group("the panel's destinations", () {
    test("are the app's paths, each opening its screen", () {
      expect(
        [
          for (final each in announcementDestinations(
            themes: (_) async => throw UnimplementedError(),
          ))
            if (!each.needsItem) each.linkTo(),
        ],
        [
          Routes.journal,
          Routes.insights,
          Routes.sounds,
          Routes.settings,
          Routes.paywall,
        ],
      );
      expect(soundThemeLink('storm'), Routes.soundsTheme('storm'));
      expect(destination(soundThemeLink('storm')), (
        to: Routes.soundsTheme('storm'),
        push: false,
      ));
    });
  });
}
