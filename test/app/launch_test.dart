import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:good_night/app/announcement_taps.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:mocktail/mocktail.dart';

import '../features/analytics/recording_telemetry.dart';
import 'test_app.dart';

/// What the launch opens, the alarm stopped or a night running, and that it
/// opens once.
void main() {
  setUpAll(() => registerFallbackValue(const NoParams()));

  final day = DateTime.utc(2026, 12, 22);
  final checkIn = Routes.checkIn(day);
  final report = Routes.report(day);

  /// Everything the router listens to that can change by itself, now.
  Future<void> everythingChanges(TestApp app) async {
    app.gateClosed.value = true;
    await app.tester.pumpAndSettle();
    app.gateClosed.value = false;
    await app.tester.pumpAndSettle();
    await app.kept.save(app.kept.now);
    await app.tester.pumpAndSettle();
  }

  /// From check-in to its report and home, as their pages go.
  Future<void> leaveCheckIn(TestApp app) async {
    unawaited(app.router.pushReplacement<void>(report));
    await app.tester.pumpAndSettle();
    await everythingChanges(app);
    expect(app.front, report);
    app.router.go(Routes.home);
    await app.tester.pumpAndSettle();
  }

  for (final (who, stage, entitlement, after) in [
    ('a subscriber', OnboardingStage.done, TestApp.subscribed, Routes.home),
    ('a lapsed user', OnboardingStage.done, TestApp.none, Routes.paywall),
    (
      "a user at onboarding's paywall",
      OnboardingStage.paywall,
      TestApp.none,
      Routes.paywall,
    ),
  ]) {
    group('$who, the alarm stopped', () {
      for (final when in ['before', 'during', 'after']) {
        testWidgets('the store answers $when the check-in read', (
          tester,
        ) async {
          final read = Completer<DateTime?>();
          final app = TestApp(tester, stage: stage, checkIn: read.future);
          if (when == 'before') read.complete(day);
          await app.start(when == 'after' ? null : entitlement);
          if (when == 'during') {
            await everythingChanges(app);
            expect(app.moves(), isEmpty);
            read.complete(day);
          }
          if (when == 'after') {
            read.complete(day);
            await tester.pumpAndSettle();
            expect(app.front, checkIn);
            await app.answer(account.id, entitlement);
          }
          await tester.pumpAndSettle();
          expect(app.front, checkIn);
          await everythingChanges(app);
          expect(app.moves(), [checkIn]);

          await leaveCheckIn(app);
          await everythingChanges(app);
          expect(app.moves().last, after);
          expect(app.front, after);
        });
      }

      testWidgets('its check-in does not come back after signing out, '
          'offline too', (tester) async {
        final app = TestApp(tester, stage: stage, checkIn: Future.value(day));
        await app.start(entitlement);
        expect(app.front, checkIn);
        await leaveCheckIn(app);
        app.moves();

        await app.signOut();
        await app.answer('nobody', TestApp.none);
        await app.createGuest(const Err(NetworkFailure()));
        expect(app.front, Routes.startFailed);
        app.auth.guest = Completer();
        unawaited(app.cubit.retryGuestSignIn());
        await tester.pumpAndSettle();
        await app.createGuest();
        await app.answer('guest', TestApp.none);
        expect(app.moves(), [
          Routes.startFailed,
          Routes.splash,
          Routes.onboarding,
        ]);
      });
    });
  }

  // In the steps a new user moves nothing by itself (`userChangedLocation`):
  // Could not start's Try again passes the gate anew.
  for (final (what, day, running, opens) in [
    ('the check-in', day, false, checkIn),
    ('a night running', null, true, Routes.sleep),
  ]) {
    testWidgets('$what, left in the steps, does not come back once the '
        'session ends offline', (tester) async {
      final app = TestApp(
        tester,
        user: guest,
        stage: OnboardingStage.steps,
        checkIn: Future.value(day),
        nightRunning: Future.value(running),
      );
      await app.start(TestApp.none);
      expect(app.moves(), [opens]);
      app.router.go(report);
      await tester.pumpAndSettle();
      app.router.go(Routes.home);
      await tester.pumpAndSettle();
      expect(app.moves(), [report, Routes.onboarding]);

      app.auth.change(null);
      await tester.pumpAndSettle();
      await app.createGuest(const Err(NetworkFailure()));
      expect(app.front, Routes.startFailed);
      app.auth.guest = Completer();
      unawaited(app.cubit.retryGuestSignIn());
      await tester.pumpAndSettle();
      await app.createGuest(const Ok(AuthUser(id: 'new', isAnonymous: true)));
      expect(app.front, Routes.onboarding);
      expect(app.moves(), isNot(contains(opens)));
    });
  }

  testWidgets('from a splash already shown', (tester) async {
    final read = Completer<DateTime?>();
    final app = TestApp(tester, checkIn: read.future);
    app.accountDeleted.value = null;
    await app.start();
    expect(app.moves(), [Routes.splash]);
    app.accountDeleted.value = false;
    await tester.pumpAndSettle();
    await app.answer(account.id, TestApp.subscribed);
    await everythingChanges(app);
    expect(app.moves(), isEmpty);
    read.complete(day);
    await tester.pumpAndSettle();
    await everythingChanges(app);
    expect(app.moves(), [checkIn]);
  });

  testWidgets('an account owing the consent checks in first, then the '
      'consent', (tester) async {
    final read = Completer<DateTime?>();
    final app = TestApp(
      tester,
      consentOwedBy: account.id,
      checkIn: read.future,
    );
    await app.start(TestApp.subscribed);
    expect(app.moves(), isEmpty);
    read.complete(day);
    await tester.pumpAndSettle();
    expect(app.front, checkIn);
    await leaveCheckIn(app);
    expect(app.front, Routes.onboarding);
  });

  testWidgets('the paywall after check-in, then subscribing: home, no '
      'check-in again', (tester) async {
    final app = TestApp(
      tester,
      stage: OnboardingStage.paywall,
      checkIn: Future.value(day),
    );
    await app.start(TestApp.none);
    await leaveCheckIn(app);
    expect(app.front, Routes.paywall);
    app.moves();
    app.store.updates.add(TestApp.subscribed);
    await app.kept.save(
      const Onboarding(
        progress: OnboardingProgress(stage: OnboardingStage.done),
      ),
    );
    await tester.pumpAndSettle();
    expect(app.moves(), [Routes.home]);
  });

  testWidgets('Account deleted takes the place of the check-in, which does '
      'not follow it', (tester) async {
    final read = Completer<DateTime?>();
    final app = TestApp(tester, checkIn: read.future);
    app.accountDeleted.value = true;
    await app.start(TestApp.subscribed);
    read.complete(day);
    await tester.pumpAndSettle();
    expect(app.front, Routes.accountDeleted);
    app.accountDeleted.value = false;
    await tester.pumpAndSettle();
    expect(app.moves(), [Routes.accountDeleted, Routes.home]);
  });

  testWidgets('the session ended meanwhile: the new guest is at sign-in, and '
      'no check-in follows', (tester) async {
    final read = Completer<DateTime?>();
    final app = TestApp(tester, checkIn: read.future);
    await app.start(TestApp.subscribed);
    app.auth.change(null);
    await tester.pumpAndSettle();
    await app.createGuest();
    expect(app.front, Routes.onboarding);
    read.complete(day);
    await tester.pumpAndSettle();
    await everythingChanges(app);
    expect(app.moves(), [Routes.onboarding]);

    app.auth.guest = Completer();
    app.auth.change(null);
    await tester.pumpAndSettle();
    await app.createGuest(const Err(NetworkFailure()));
    app.auth.guest = Completer();
    unawaited(app.cubit.retryGuestSignIn());
    await tester.pumpAndSettle();
    await app.createGuest(const Ok(AuthUser(id: 'new', isAnonymous: true)));
    expect(app.moves(), isNot(contains(checkIn)));
    expect(app.front, Routes.onboarding);
  });

  group('a read that fails', () {
    testWidgets('the check-in: home, once the rest is read', (tester) async {
      final read = Completer<DateTime?>();
      final app = TestApp(tester, checkIn: read.future);
      await app.start(TestApp.subscribed);
      read.completeError(StateError('unreadable'));
      await tester.pumpAndSettle();
      expect(app.moves(), [Routes.home]);
    });

    testWidgets('the check-in, with a night running: its Sleep mode', (
      tester,
    ) async {
      final read = Completer<DateTime?>();
      final app = TestApp(
        tester,
        stage: OnboardingStage.paywall,
        checkIn: read.future,
        nightRunning: Future.value(true),
      );
      await app.start(TestApp.none);
      read.completeError(StateError('unreadable'));
      await tester.pumpAndSettle();
      expect(app.moves(), [Routes.sleep]);
    });

    testWidgets('the running night: the check-in', (tester) async {
      final running = Completer<bool>();
      final app = TestApp(
        tester,
        checkIn: Future.value(day),
        nightRunning: running.future,
      );
      await app.start(TestApp.subscribed);
      running.completeError(StateError('unreadable'));
      await tester.pumpAndSettle();
      expect(app.moves(), [checkIn]);
    });
  });

  group('a read past the limit', () {
    for (final (who, stage, entitlement, opens) in [
      ('subscribed', OnboardingStage.done, TestApp.subscribed, Routes.home),
      ('at the paywall', OnboardingStage.paywall, TestApp.none, Routes.paywall),
    ]) {
      testWidgets('$who: opens without it, and nothing once it ends', (
        tester,
      ) async {
        final ending = Completer<void>();
        var kept = false;
        final app = TestApp(
          tester,
          stage: stage,
          checkIn: () async {
            await ending.future;
            kept = true;
            return day;
          }(),
          // Read before the check-in ended it.
          nightRunning: Future.value(true),
        );
        await app.start(entitlement);
        await tester.pump(launchLimit - const Duration(seconds: 2));
        expect(app.moves(), isEmpty);
        await tester.pump(const Duration(seconds: 2));
        await tester.pumpAndSettle();
        expect(app.moves(), [opens]);

        ending.complete();
        await tester.pumpAndSettle();
        expect(kept, isTrue);
        await everythingChanges(app);
        expect(app.moves(), isEmpty);
      });
    }

    testWidgets('both reads share it', (tester) async {
      final app = TestApp(
        tester,
        checkIn: Completer<DateTime?>().future,
        nightRunning: Completer<bool>().future,
      );
      await app.start(TestApp.subscribed);
      await tester.pump(launchLimit);
      await tester.pumpAndSettle();
      expect(app.moves(), [Routes.home]);
    });

    testWidgets('failing after it changes nothing', (tester) async {
      final read = Completer<DateTime?>();
      final app = TestApp(tester, checkIn: read.future);
      await app.start(TestApp.subscribed);
      await tester.pump(launchLimit);
      read.completeError(StateError('unreadable'));
      await tester.pumpAndSettle();
      expect(app.moves(), [Routes.home]);
    });
  });

  for (final (who, user, stage, entitlement) in [
    ('a guest in the steps', guest, OnboardingStage.steps, TestApp.none),
    ('a subscriber', account, OnboardingStage.done, TestApp.subscribed),
  ]) {
    testWidgets('$who, the session ended offline during the read: after Could '
        'not start onboarding, no check-in', (tester) async {
      final read = Completer<DateTime?>();
      final app = TestApp(
        tester,
        user: user,
        stage: stage,
        checkIn: read.future,
      );
      await app.start(entitlement);
      app.auth.change(null);
      await tester.pumpAndSettle();
      await app.createGuest(const Err(NetworkFailure()));
      expect(app.moves(), [Routes.startFailed]);
      read.complete(day);
      await tester.pumpAndSettle();
      expect(app.moves(), isEmpty);

      app.auth.guest = Completer();
      unawaited(app.cubit.retryGuestSignIn());
      await tester.pumpAndSettle();
      await app.createGuest(const Ok(AuthUser(id: 'new', isAnonymous: true)));
      expect(app.front, Routes.onboarding);
      expect(app.moves(), isNot(contains(checkIn)));
    });
  }

  group('a night running', () {
    for (final (who, stage, entitlement, opens) in [
      ('in the steps', OnboardingStage.steps, TestApp.none, Routes.sleep),
      ('at the paywall', OnboardingStage.paywall, TestApp.none, Routes.sleep),
      ('lapsed', OnboardingStage.done, TestApp.none, Routes.sleep),
      ('subscribed', OnboardingStage.done, TestApp.subscribed, Routes.home),
    ]) {
      testWidgets('$who, read while the store answers', (tester) async {
        final running = Completer<bool>();
        final app = TestApp(tester, stage: stage, nightRunning: running.future);
        await app.start(entitlement);
        await everythingChanges(app);
        expect(app.moves(), isEmpty);
        running.complete(true);
        await tester.pumpAndSettle();
        await everythingChanges(app);
        expect(app.moves(), [opens]);
      });
    }

    testWidgets('its Sleep mode stays, and does not come back once the night '
        'ended, a sign-out offline included', (tester) async {
      final app = TestApp(
        tester,
        stage: OnboardingStage.paywall,
        nightRunning: Future.value(true),
      );
      await app.start(TestApp.none);
      await everythingChanges(app);
      expect(app.moves(), [Routes.sleep]);
      app.router.go(report);
      await tester.pumpAndSettle();
      app.router.go(Routes.home);
      await tester.pumpAndSettle();
      expect(app.moves(), [report, Routes.paywall]);

      await app.signOut();
      await app.answer('nobody', TestApp.none);
      await app.createGuest(const Err(NetworkFailure()));
      app.auth.guest = Completer();
      unawaited(app.cubit.retryGuestSignIn());
      await tester.pumpAndSettle();
      await app.createGuest();
      await app.answer('guest', TestApp.none);
      expect(app.moves(), [
        Routes.startFailed,
        Routes.splash,
        Routes.onboarding,
      ]);
    });
  });

  group('an announcement tapped at the same launch', () {
    Future<TestApp> launch(WidgetTester tester, DateTime? found) async {
      final read = Completer<DateTime?>();
      final app = TestApp(tester, checkIn: read.future);
      final taps = NotificationTaps();
      await app.start();
      final announcements = AnnouncementTaps(
        app.router,
        taps,
        app.entitled,
        Analytics(RecordingTelemetry()),
      );
      addTearDown(() => unawaited(announcements.cancel()));
      taps.add('/insights');
      await tester.pumpAndSettle();
      await app.answer(account.id, TestApp.subscribed);
      expect(app.moves(), isEmpty);
      read.complete(found);
      await tester.pumpAndSettle();
      await everythingChanges(app);
      return app;
    }

    testWidgets('waits, and is dropped for the check-in', (tester) async {
      final app = await launch(tester, day);
      expect(app.moves(), [checkIn]);
      await leaveCheckIn(app);
      expect(app.front, Routes.home);
    });

    testWidgets('waits, and opens without one', (tester) async {
      final app = await launch(tester, null);
      expect(app.moves(), [Routes.home, Routes.insights]);
    });
  });
}
