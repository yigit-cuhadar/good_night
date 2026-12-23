import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:mocktail/mocktail.dart';

import 'test_app.dart';

void main() {
  setUpAll(() => registerFallbackValue(const NoParams()));

  testWidgets('a subscriber signs out: Settings stays until the guest is '
      'there, then onboarding, and nothing between or after', (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    await app.open(Routes.settings);
    app.reminder.calls.clear();

    await app.signOut();
    expect(app.cubit.user, account);
    await app.answer('nobody', TestApp.none);
    expect(app.front, Routes.settings);
    expect(app.moves(), isEmpty);

    await app.createGuest();
    expect(app.moves(), [Routes.onboarding]);

    await app.answer('guest', TestApp.none);
    expect(app.front, Routes.onboarding);
    expect(app.moves(), isEmpty);

    // What goes with a sign-out still does.
    expect(app.auth.log, ['push token of account forgotten', 'signed out']);
    expect(app.reminder.calls, contains('cancel'));
  });

  testWidgets('the store answers for nobody only after the guest is there', (
    tester,
  ) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    await app.open(Routes.settings);

    await app.signOut();
    await app.createGuest();
    expect(app.moves(), [Routes.onboarding]);
    await app.answer('nobody', TestApp.none);
    await app.answer('guest', TestApp.none);
    expect(app.moves(), isEmpty);
  });

  testWidgets("signed out from a lapsed account's paywall", (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.none);
    expect(app.front, Routes.paywall);
    app.moves();

    await app.signOut();
    await app.answer('nobody', TestApp.none);
    expect(app.moves(), isEmpty);
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), [Routes.onboarding]);
  });

  testWidgets("signed out from onboarding's paywall", (tester) async {
    final app = TestApp(tester, stage: OnboardingStage.paywall);
    await app.start(TestApp.none);
    expect(app.front, Routes.paywall);
    app.moves();

    await app.signOut();
    await app.answer('nobody', TestApp.none);
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), [Routes.onboarding]);
  });

  testWidgets('signed out from the consent owed, onboarding stays', (
    tester,
  ) async {
    final app = TestApp(tester, consentOwedBy: account.id);
    await app.start(TestApp.subscribed);
    expect(app.front, Routes.onboarding);
    app.moves();

    await app.signOut();
    await app.answer('nobody', TestApp.none);
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), isEmpty);
  });

  testWidgets("signed out from Settings' email page", (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    await app.open(Routes.settings);
    await app.open('${Routes.settings}/auth');

    await app.signOut();
    await app.answer('nobody', TestApp.none);
    expect(app.moves(), isEmpty);
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), [Routes.onboarding]);
  });

  testWidgets("signed out from onboarding's email page, it stays", (
    tester,
  ) async {
    final app = TestApp(tester, consentOwedBy: account.id);
    await app.start(TestApp.none);
    await app.open(Routes.onboardingLink);

    await app.signOut();
    await app.answer('nobody', TestApp.none);
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), isEmpty);
  });

  testWidgets('offline, no guest can be created: Could not start, and Try '
      'again leads to onboarding', (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    await app.open(Routes.settings);

    await app.signOut();
    app.store.switches['nobody']!.complete(const Err(NetworkFailure()));
    await tester.pump();
    expect(app.moves(), isEmpty);
    await app.createGuest(const Err(NetworkFailure()));
    expect(app.moves(), [Routes.startFailed]);

    app.auth.guest = Completer();
    unawaited(app.cubit.retryGuestSignIn());
    await tester.pumpAndSettle();
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), [Routes.splash, Routes.onboarding]);
  });

  testWidgets('a subscription that ends while signed in still opens the '
      'paywall', (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    await app.open(Routes.settings);

    app.store.updates.add(TestApp.none);
    await tester.pumpAndSettle();
    expect(app.moves(), [Routes.paywall]);
  });

  group('a guest past the steps signs in to an existing account', () {
    for (final (stage, entitlement, authFirst) in [
      for (final stage in [OnboardingStage.paywall, OnboardingStage.done])
        for (final entitlement in [TestApp.subscribed, TestApp.none])
          for (final authFirst in [true, false])
            (stage, entitlement, authFirst),
    ]) {
      final who =
          '${entitlement.isActive ? 'subscribed' : 'lapsed'}, at the '
          '${stage.name} stage, ${authFirst ? 'auth' : 'the store'} first';
      final next = stage == OnboardingStage.done && entitlement.isActive
          ? Routes.home
          : Routes.paywall;

      testWidgets('$who: the flow stays until its consent is read, and '
          'not agreed, stays for it', (tester) async {
        final app = TestApp(
          tester,
          user: guest,
          stage: stage,
          authFirst: authFirst,
        );
        await app.start(TestApp.none);
        final consented = Completer<Result<StoredProfile>>();
        final flow = await app.openFlow(consented);
        app.moves();

        await app.signInToExisting();
        unawaited(flow.signedIn());
        await app.answer('account', entitlement);
        expect(app.moves(), isEmpty);
        // Killed now, a relaunch asks for it.
        expect(app.kept.now.progress.consentOwedBy, account.id);

        consented.complete(const Ok((consented: false, profile: null)));
        await tester.pumpAndSettle();
        expect(app.moves(), isEmpty);
        expect(flow.state.consentOnly, isTrue);

        await flow.agree();
        await tester.pumpAndSettle();
        expect(app.moves(), [next]);
      });

      testWidgets('$who: agreed before, or unreadable, it goes on', (
        tester,
      ) async {
        for (final read in <Result<StoredProfile>>[
          const Ok((consented: true, profile: null)),
          const Err(NetworkFailure()),
        ]) {
          final app = TestApp(
            tester,
            user: guest,
            stage: stage,
            authFirst: authFirst,
          );
          await app.start(TestApp.none);
          final consented = Completer<Result<StoredProfile>>();
          final flow = await app.openFlow(consented);
          app.moves();

          await app.signInToExisting();
          unawaited(flow.signedIn());
          await app.answer('account', entitlement);
          consented.complete(read);
          await tester.pumpAndSettle();
          expect(app.moves(), [next]);
          expect(app.kept.now.progress.consentOwedBy, isNull);
        }
      });
    }
  });

  testWidgets('its consent read before the store answers, it goes on: a '
      'lapsed one sees home until then', (tester) async {
    for (final (stage, moves) in [
      (OnboardingStage.paywall, [Routes.paywall]),
      (OnboardingStage.done, [Routes.home, Routes.paywall]),
    ]) {
      final app = TestApp(tester, user: guest, stage: stage);
      await app.start(TestApp.none);
      final consented = Completer<Result<StoredProfile>>();
      final flow = await app.openFlow(consented);
      app.moves();

      await app.signInToExisting();
      unawaited(flow.signedIn());
      consented.complete(const Ok((consented: true, profile: null)));
      await tester.pumpAndSettle();
      expect(app.front, moves.first);
      await app.answer('account', TestApp.none);
      expect(app.moves(), moves);
    }
  });

  testWidgets('killed before its consent was read, a relaunch reads it and '
      'goes on, asking nothing', (tester) async {
    for (final (stage, next) in [
      (OnboardingStage.paywall, Routes.paywall),
      (OnboardingStage.done, Routes.home),
    ]) {
      final app = TestApp(tester, stage: stage, consentOwedBy: account.id);
      await app.start(TestApp.subscribed);
      expect(app.front, Routes.onboarding);
      app.moves();
      final consented = Completer<Result<StoredProfile>>();
      final flow = await app.openFlow(consented, opensOn: null);
      consented.complete(const Ok((consented: true, profile: null)));
      await tester.pumpAndSettle();
      expect(flow.state.step, isNull);
      expect(app.moves(), [next]);
    }
  });

  testWidgets('Firebase ends the session during a night: Sleep mode stays '
      'until the night ends, then onboarding follows', (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    app.router.go(Routes.sleep);
    await tester.pumpAndSettle();
    app.moves();

    app.auth.change(null);
    await tester.pumpAndSettle();
    await app.answer('nobody', TestApp.none);
    await app.createGuest();
    await app.answer('guest', TestApp.none);
    expect(app.moves(), isEmpty);

    final report = Routes.report(DateTime.utc(2026, 12, 22));
    app.router.go(report);
    await tester.pumpAndSettle();
    app.router.go(Routes.home);
    await tester.pumpAndSettle();
    expect(app.moves(), [report, Routes.onboarding]);
  });

  testWidgets('the same offline, with no guest: Could not start waits for '
      'the night to end', (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    app.router.go(Routes.sleep);
    await tester.pumpAndSettle();
    app.moves();

    app.auth.change(null);
    await tester.pumpAndSettle();
    await app.createGuest(const Err(NetworkFailure()));
    expect(app.cubit.state, const Unauthenticated());
    expect(app.moves(), isEmpty);

    app.router.go(Routes.home);
    await tester.pumpAndSettle();
    expect(app.moves(), [Routes.startFailed]);
  });

  testWidgets('an email change signs the same account back in, before the '
      'store has answered for nobody: nothing moves', (tester) async {
    final app = TestApp(tester);
    await app.start(TestApp.subscribed);
    await app.open(Routes.settings);

    app.auth.change(null);
    await tester.pumpAndSettle();
    app.auth.change(account);
    await tester.pumpAndSettle();
    await app.answer('nobody', TestApp.none);
    expect(app.moves(), isEmpty);
    await app.answer('account', TestApp.subscribed);
    expect(app.moves(), isEmpty);
  });
}
