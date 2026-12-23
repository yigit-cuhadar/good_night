import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/core/widgets/widgets.dart';
import 'package:good_night/features/account/presentation/account_sheet.dart';
import 'package:good_night/features/account/presentation/email_auth_page.dart';
import 'package:good_night/features/account/presentation/keep_your_nights_sheet.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/presentation/steps/consent_step.dart';
import 'package:good_night/features/onboarding/presentation/steps/plan_summary_step.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import 'test_app.dart';

const Result<StoredProfile> _owed = Ok((consented: false, profile: null));
const Result<StoredProfile> _given = Ok((consented: true, profile: null));
const Result<StoredProfile> _unread = Err(NetworkFailure());

/// How an account is reached on the email page.
enum _Way { email, provider, create, providerLinks }

void main() {
  setUpAll(() => registerFallbackValue(const NoParams()));

  /// [body] with the app's own pages, whichever of `AuthCubit` and the
  /// store's session hears of a user first.
  void testPages(
    String name,
    Future<void> Function(TestApp app, Completer<Result<StoredProfile>> read)
    body, {
    OnboardingStage stage = OnboardingStage.steps,
    Entitlement entitlement = TestApp.none,
    AuthUser user = guest,
    String? owedBy,
    TestVariant<Object?> variant = const DefaultTestVariant(),
    void Function(TestApp app, Completer<Result<StoredProfile>> read)? before,
  }) {
    for (final authFirst in [true, false]) {
      testWidgets('$name (${authFirst ? 'auth' : 'the store'} first)', (
        tester,
      ) async {
        final app = TestApp(
          tester,
          user: user,
          stage: stage,
          authFirst: authFirst,
          consentOwedBy: owedBy,
        );
        final read = Completer<Result<StoredProfile>>();
        before?.call(app, read);
        await app.startPages(entitlement, read);
        await body(app, read);
      }, variant: variant);
    }
  }

  Future<void> tap(TestApp app, String label) async {
    await app.tester.tap(find.text(label).last);
    await app.frames();
  }

  /// The page stays as it was filled in, busy, until the consent is read.
  void expectHeld(List<String> seen) {
    expect(seen, ['email page']);
    expect(find.byType(EmailAuthPage), findsOneWidget);
    expect(
      find.widgetWithText(GnTextField, 'a@b.co').evaluate().length +
          find.text('Check your email').evaluate().length +
          find
              .byWidgetPredicate(
                (w) =>
                    w is GnButton &&
                    w.label == 'Continue with Google' &&
                    w.busy,
              )
              .evaluate()
              .length,
      isPositive,
    );
  }

  Future<void> fill(TestApp app) async {
    final tester = app.tester;
    await tester.enterText(find.byType(GnTextField).at(0), 'a@b.co');
    await tester.enterText(find.byType(GnTextField).at(1), 'secret1');
    await tester.pump();
  }

  /// Signs in on the open email page; every screen seen from then on.
  Future<List<String>> signIn(TestApp app, _Way way) async {
    app.auth.providerExists = way != _Way.providerLinks;
    switch (way) {
      case _Way.email:
        await fill(app);
        await tap(app, 'Sign in');
        await app.tester.tap(find.text('Use existing account'));
      case _Way.provider:
        await tap(app, 'Continue with Google');
        await app.tester.tap(find.text('Use existing account'));
      case _Way.providerLinks:
        await app.tester.tap(find.text('Continue with Google'));
      case _Way.create:
        await tap(app, "Don't have an account? Create one");
        await fill(app);
        await tap(app, 'Create account');
        expect(find.text('Check your email'), findsWidgets);
        app.auth.verify();
    }
    return app.frames();
  }

  for (final way in _Way.values) {
    final links = way == _Way.create || way == _Way.providerLinks;

    group('${way.name} from Welcome', () {
      if (links) {
        testPages('a new account goes on with the questions', (app, _) async {
          await tap(app, 'I already have an account');
          expect(await signIn(app, way), ['reasons + email page', 'reasons']);
        });
        return;
      }
      for (final (read, name) in [
        (_given, 'given'),
        (_unread, 'not readable'),
      ]) {
        testPages('its consent $name: straight to the paywall', (
          app,
          consented,
        ) async {
          await tap(app, 'I already have an account');
          expectHeld(await signIn(app, way));
          consented.complete(read);
          expect(await app.frames(), [
            'email page',
            'email page + /paywall',
            '/paywall',
          ]);
        });
      }
      testPages('its consent owed: straight to its step', (
        app,
        consented,
      ) async {
        await tap(app, 'I already have an account');
        expectHeld(await signIn(app, way));
        consented.complete(_owed);
        expect(await app.frames(), ['consent + email page', 'consent']);
      });
    });

    for (final stage in [OnboardingStage.paywall, OnboardingStage.done]) {
      group(
        '${way.name} from the sign-in step, at the ${stage.name} stage',
        () {
          testPages('its consent owed: straight to its step', (
            app,
            consented,
          ) async {
            await tap(app, 'I already have an account');
            expectHeld(await signIn(app, way));
            consented.complete(_owed);
            expect(await app.frames(), [
              // The steps' own blend, under the page as it leaves.
              'sign-in step + consent + email page',
              'consent + email page',
              'consent',
            ]);
            expect(
              app.kept.now.progress.consentOwedBy,
              app.auth.currentUser!.id,
            );
          }, stage: stage);

          if (links) return;
          for (final read in [_given, _unread]) {
            testPages('its consent ${read.isOk ? 'given' : 'not readable'}: '
                'straight on', (app, consented) async {
              await tap(app, 'I already have an account');
              expectHeld(await signIn(app, way));
              await app.answerPages('account', TestApp.subscribed);
              consented.complete(read);
              final next = stage == OnboardingStage.done
                  ? Routes.home
                  : Routes.paywall;
              expect(await app.frames(), [
                'email page',
                'email page + $next',
                next,
              ]);
            }, stage: stage);
          }
        },
      );
    }
  }

  group("onboarding's email page", () {
    for (final (name, stage, below) in [
      ('Welcome', OnboardingStage.steps, 'welcome'),
      ('the sign-in step', OnboardingStage.paywall, 'sign-in step'),
    ]) {
      testPages('closed while the consent is read, from $name: the flow goes '
          'on and closes nothing more', (app, consented) async {
        await tap(app, 'I already have an account');
        expectHeld(await signIn(app, _Way.email));
        app.router.pop();
        expect((await app.frames()).last, below);
        consented.complete(_owed);
        expect((await app.frames()).last, 'consent');
        expect(app.front, Routes.onboarding);
      }, stage: stage);
    }

    testPages('verified while its Change email sheet is open: the sheet goes '
        'with the page', (app, _) async {
      await tap(app, 'I already have an account');
      await tap(app, "Don't have an account? Create one");
      await fill(app);
      await tap(app, 'Create account');
      await tap(app, 'Use another email');
      expect(find.byType(GnBottomSheet), findsOneWidget);
      app.auth.verify();
      expect((await app.frames()).last, 'reasons');
      expect(find.byType(GnBottomSheet), findsNothing);
      expect(app.front, Routes.onboarding);
    });

    for (final stage in OnboardingStage.values) {
      testPages('the end told late by the database, at the ${stage.name} '
          'stage: it stays until then', (app, consented) async {
        await tap(app, 'I already have an account');
        await signIn(app, _Way.email);
        await app.answerPages('account', TestApp.subscribed);
        app.kept.toldAfter = const Duration(milliseconds: 100);
        consented.complete(_given);
        final next = stage == OnboardingStage.done
            ? Routes.home
            : Routes.paywall;
        expect(await app.frames(), ['email page', 'email page + $next', next]);
      }, stage: stage);
    }

    testPages('the steps not ended: it closes, and the retry goes on', (
      app,
      consented,
    ) async {
      await tap(app, 'I already have an account');
      await signIn(app, _Way.email);
      app.kept.fails = true;
      consented.complete(_given);
      expect((await app.frames()).last, 'welcome');
      app.kept.fails = false;
      await app.tester.tap(find.text('Try again'));
      expect((await app.frames()).last, Routes.paywall);
    });
  });

  // iOS's edge swipe, the page following the finger until it is let go.
  group('swiped away while signing in', () {
    for (final (from, stage, below) in [
      ('Welcome', OnboardingStage.steps, 'welcome'),
      ('the sign-in step', OnboardingStage.paywall, 'sign-in step'),
      ('the sign-in step, done', OnboardingStage.done, 'sign-in step'),
    ]) {
      final next = stage == OnboardingStage.done ? Routes.home : Routes.paywall;
      for (final (read, name, leads) in [
        (_given, 'given', next),
        (_owed, 'owed', 'consent'),
      ]) {
        // How many of the account, the store's answer and the consent come
        // while the page is dragged and while it leaves; the rest after.
        for (final (dragged, leaving) in [(0, 0), (3, 0), (0, 3), (1, 1)]) {
          testPages(
            'from $from, its consent $name: $dragged of the answers '
            'while it is dragged, $leaving while it leaves',
            (app, consented) async {
              final tester = app.tester;
              app.auth.arrives = Completer();
              final answers = [
                () => app.auth.arrives!.complete(),
                () => app.store.switches['account']!.complete(
                  const Ok(TestApp.subscribed),
                ),
                () => consented.complete(read),
              ];
              Future<void> answer(int count) async {
                for (var i = 0; i < count; i++) {
                  answers.removeAt(0)();
                  await tester.pump();
                }
              }

              await tap(app, 'I already have an account');
              await fill(app);
              await tap(app, 'Sign in');
              await tap(app, 'Use existing account');
              expect(find.byType(EmailAuthPage), findsOneWidget);

              final finger = await tester.startGesture(const Offset(2, 300));
              for (var i = 0; i < 10; i++) {
                await finger.moveBy(const Offset(60, 0));
                await tester.pump(const Duration(milliseconds: 16));
              }
              await answer(dragged);
              await finger.up();
              await tester.pump(const Duration(milliseconds: 32));
              await answer(leaving);
              final left = (await app.frames()).last;
              expect(left, answers.isEmpty ? leads : below);

              await answer(answers.length);
              final seen = await app.frames();
              expect(seen.last, leads);
              expect(seen.join(), isNot(contains('email page')));
            },
            stage: stage,
            variant: TargetPlatformVariant.only(TargetPlatform.iOS),
          );
        }
      }
    }
  });

  group('not verified yet, the page closed before the account arrived', () {
    for (final (name, stage, open, below, leads) in [
      (
        'signed in from Welcome',
        OnboardingStage.steps,
        'I already have an account',
        'welcome',
        Routes.paywall,
      ),
      (
        'signed in from the sign-in step',
        OnboardingStage.paywall,
        'I already have an account',
        'sign-in step',
        Routes.paywall,
      ),
      (
        'created from Welcome',
        OnboardingStage.steps,
        'I already have an account',
        'welcome',
        'reasons',
      ),
      (
        'created from the sign-in step',
        OnboardingStage.paywall,
        'Continue with email',
        'sign-in step',
        Routes.paywall,
      ),
    ]) {
      testPages('$name: the button opens Check your email, and verified it '
          'goes on', (app, consented) async {
        app.auth
          ..arrives = Completer()
          ..existing = const AuthUser(
            id: 'account',
            email: 'a@b.co',
            signInMethods: {SignInMethod.email},
          );
        await tap(app, open);
        if (name.startsWith('signed in')) {
          await fill(app);
          await tap(app, 'Sign in');
          await tap(app, 'Use existing account');
        } else {
          if (open != 'Continue with email') {
            await tap(app, "Don't have an account? Create one");
          }
          await fill(app);
          await tap(app, 'Create account');
        }
        app.router.pop();
        await app.frames();
        app.auth.arrives!.complete();
        expect((await app.frames()).last, below);

        await tap(app, open);
        expect(find.text('Check your email'), findsWidgets);
        app.auth.verify();
        consented.complete(_given);
        expect((await app.frames()).last, leads);
      }, stage: stage);
    }
  });

  group('relaunched past the steps before the email was verified', () {
    const unverified = AuthUser(
      id: 'account',
      email: 'new@b.co',
      signInMethods: {SignInMethod.email},
    );
    for (final stage in [OnboardingStage.paywall, OnboardingStage.done]) {
      final next = stage == OnboardingStage.done ? Routes.home : Routes.paywall;
      for (final (read, name, leads) in [
        (_given, 'given', next),
        (_owed, 'owed', 'consent'),
      ]) {
        for (final button in [
          'Continue with Google',
          'Continue with email',
          'I already have an account',
        ]) {
          testPages(
            'at the ${stage.name} stage, "$button" opens Check your email, '
            'and verified, its consent $name, the flow goes on',
            (app, consented) async {
              expect((await app.frames()).last, 'sign-in step');
              await tap(app, button);
              expect(find.text('Check your email'), findsWidgets);
              expect(app.auth.sheets, isEmpty);
              app.auth.verify();
              consented.complete(read);
              expect((await app.frames()).last, leads);
              expect(app.consentReads, 1);
            },
            stage: stage,
            entitlement: TestApp.subscribed,
            user: unverified,
            owedBy: unverified.id,
          );
        }

        testPages(
          'at the ${stage.name} stage, verified in the browser meanwhile, '
          'its consent $name: straight on, asking for no sign-in',
          (app, _) async {
            expect(await app.frames(), [leads]);
            expect(app.consentReads, 1);
          },
          stage: stage,
          entitlement: TestApp.subscribed,
          user: unverified,
          owedBy: unverified.id,
          before: (app, consented) {
            app.auth.verifiedInBrowser = true;
            consented.complete(read);
          },
        );
      }

      testPages(
        'at the ${stage.name} stage, verified in the browser meanwhile but '
        'told late: the sign-in step, then on by itself',
        (app, consented) async {
          expect((await app.frames()).last, 'sign-in step');
          app.auth.reloads!.complete();
          consented.complete(_given);
          expect((await app.frames()).last, next);
        },
        stage: stage,
        entitlement: TestApp.subscribed,
        user: unverified,
        owedBy: unverified.id,
        before: (app, _) => app.auth
          ..verifiedInBrowser = true
          ..reloads = Completer(),
      );
    }
  });

  group('Continue on Your plan, in an account already', () {
    /// Linked by the sign-in step's own button, left with back meanwhile.
    Future<void> linkAndGoBack(TestApp app) async {
      app.auth
        ..arrives = Completer()
        ..providerExists = false;
      await tap(app, 'Continue with Google');
      await app.tester.binding.handlePopRoute();
      await app.frames();
      app.auth.arrives!.complete();
      await app.frames();
      expect(find.byType(PlanSummaryStep), findsOneWidget);
    }

    Finder busy() => find.byWidgetPredicate(
      (w) => w is GnButton && w.label == 'Continue' && w.busy,
    );

    testPages('busy while the consent is read, and a second tap reads nothing '
        'more', (app, consented) async {
      await linkAndGoBack(app);
      expect(busy(), findsNothing);
      await tap(app, 'Continue');
      expect(busy(), findsOneWidget);
      await tap(app, 'Continue');
      expect(app.consentReads, 1);
      consented.complete(_owed);
      expect((await app.frames()).last, 'consent');
      expect(app.consentReads, 1);
    }, stage: OnboardingStage.paywall);

    for (final (read, name, leads) in [
      (_given, 'given', Routes.paywall),
      (_owed, 'owed', 'consent'),
    ]) {
      testPages('left with back while the consent is read, it $name: the flow '
          'leads on all the same', (app, consented) async {
        await linkAndGoBack(app);
        await tap(app, 'Continue');
        await app.tester.binding.handlePopRoute();
        await app.frames();
        expect(find.byType(PlanSummaryStep), findsNothing);
        consented.complete(read);
        expect((await app.frames()).last, leads);
        expect(app.consentReads, 1);
      }, stage: OnboardingStage.paywall);
    }
  });

  group("a provider's button on the sign-in step", () {
    const unverified = AuthUser(
      id: 'guest',
      email: 'new@b.co',
      signInMethods: {SignInMethod.email},
    );
    for (final (provider, label) in [
      (SocialProvider.apple, 'Sign in with Apple'),
      (SocialProvider.google, 'Continue with Google'),
    ]) {
      testPages(
        '${provider.name}: its own sheet for a guest',
        (app, _) async {
          await tap(app, label);
          expect(app.auth.sheets, [provider]);
          expect(find.byType(EmailAuthPage), findsNothing);
        },
        stage: OnboardingStage.paywall,
        variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      );

      testPages(
        '${provider.name}: Check your email for an account not verified yet, '
        'and verified the flow goes on',
        (app, consented) async {
          app.auth.change(unverified);
          expect((await app.frames()).last, 'sign-in step');
          await tap(app, label);
          expect(find.text('Check your email'), findsWidgets);
          app.auth.verify();
          consented.complete(_given);
          expect((await app.frames()).last, Routes.paywall);
          expect(app.auth.sheets, isEmpty);
        },
        stage: OnboardingStage.paywall,
        variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      );

      testPages(
        '${provider.name}: its own sheet again after Sign out instead',
        (app, _) async {
          app.auth.change(unverified);
          await app.frames();
          await tap(app, label);
          await tap(app, 'Sign out instead');
          app.auth.guest.complete(
            const Ok(AuthUser(id: 'next', isAnonymous: true)),
          );
          await app.frames();
          expect(find.text('Check your email'), findsNothing);
          if (app.front != Routes.onboarding) app.router.pop();
          expect((await app.frames()).last, 'sign-in step');
          await tap(app, label);
          expect(app.auth.sheets, [provider]);
        },
        stage: OnboardingStage.paywall,
        variant: TargetPlatformVariant.only(TargetPlatform.iOS),
      );
    }
  });

  group("the sign-in step's own provider button", () {
    for (final (read, name, leads) in [
      (_given, 'given', Routes.paywall),
      (_owed, 'owed', 'consent'),
    ]) {
      testPages('back to the step before it while it signs in, its consent '
          '$name: the flow goes on', (app, consented) async {
        app.auth.arrives = Completer();
        await tap(app, 'Continue with Google');
        await tap(app, 'Use existing account');
        await app.tester.binding.handlePopRoute();
        expect((await app.frames()).last, isNot(contains('sign-in step')));
        app.auth.arrives!.complete();
        await app.frames();
        await app.answerPages('account', TestApp.none);
        consented.complete(read);
        expect((await app.frames()).last, leads);
      }, stage: OnboardingStage.paywall);
    }

    for (final stage in [OnboardingStage.paywall, OnboardingStage.done]) {
      final next = stage == OnboardingStage.done ? Routes.home : Routes.paywall;
      for (final (read, name, leads) in [
        (_given, 'given', next),
        (_owed, 'owed', 'consent'),
      ]) {
        testPages('back to Your plan while it links, at the ${stage.name} '
            'stage, its consent $name: it stays there, and Continue leads on '
            'without the sign-in step', (app, consented) async {
          app.auth
            ..arrives = Completer()
            ..providerExists = false;
          await tap(app, 'Continue with Google');
          await app.tester.binding.handlePopRoute();
          await app.frames();
          app.auth.arrives!.complete();
          await app.frames();
          expect(find.byType(PlanSummaryStep), findsOneWidget);
          expect(app.kept.now.progress.stage, stage);
          expect(app.kept.now.progress.consentOwedBy, app.auth.currentUser!.id);

          app.store.updates.add(TestApp.subscribed);
          await tap(app, 'Continue');
          consented.complete(read);
          final seen = await app.frames();
          expect(seen.last, leads);
          expect(seen.join(), isNot(contains('sign-in step')));
          expect(app.consentReads, 1);
        }, stage: stage);
      }
    }

    for (final stage in OnboardingStage.values) {
      if (stage == OnboardingStage.steps) continue;
      testPages('at the ${stage.name} stage: the flow moves once', (
        app,
        consented,
      ) async {
        await tap(app, 'Continue with Google');
        await app.tester.tap(find.text('Use existing account'));
        expect(await app.frames(), ['sign-in step']);
        expect(app.consentReads, 1);
        await app.answerPages('account', TestApp.subscribed);
        consented.complete(_given);
        final next = stage == OnboardingStage.done
            ? Routes.home
            : Routes.paywall;
        expect(await app.frames(), [
          'sign-in step',
          'sign-in step + $next',
          next,
        ]);
      }, stage: stage);
    }
  });

  group('signed out, then in again', () {
    for (final (from, owedBy) in [
      ("the paywall's Account", null),
      ("the owed consent's Account", account.id),
    ]) {
      testPages(
        'from $from',
        (app, consented) async {
          final tester = app.tester;
          final before = owedBy == null ? Routes.paywall : 'consent';
          if (owedBy != null) {
            consented.complete(_owed);
            await app.frames();
          }
          expect((await app.frames()).last, before);
          if (owedBy == null) {
            await app.cubit.signOut();
          } else {
            await tester.scrollUntilVisible(
              find.byType(AccountLink),
              200,
              scrollable: find
                  .descendant(
                    of: find.byType(ConsentStep),
                    matching: find.byType(Scrollable),
                  )
                  .first,
            );
            await app.frames();
            await tap(app, 'Account');
            await tester.tap(find.text('Sign out'));
          }
          expect(await app.frames(), [before]);
          app.auth.guest.complete(const Ok(guest));
          final out = await app.frames();
          expect(find.byType(GnBottomSheet), findsNothing);
          expect(out.last, 'sign-in step');
          expect(out.join(), isNot(contains('welcome')));
          expect(out.where((seen) => seen == before), hasLength(lessThan(2)));

          await tap(app, 'I already have an account');
          final into = await signIn(app, _Way.email);
          if (owedBy == null) {
            expectHeld(into);
            consented.complete(_owed);
            into.addAll(await app.frames());
          }
          expect(into.last, 'consent');
          expect(find.byType(EmailAuthPage), findsNothing);
        },
        stage: OnboardingStage.paywall,
        user: account,
        owedBy: owedBy,
      );
    }
  });

  group('Settings, a guest with the entitlement', () {
    Future<BuildContext> openSettings(TestApp app) async {
      expect(app.front, Routes.home);
      unawaited(app.router.push<void>(Routes.settings));
      expect((await app.frames()).last, Routes.settings);
      return app.tester.element(find.byType(StandInPage));
    }

    /// Signs in on Settings' email page; whether its caller was answered.
    void testSettings(
      String name,
      Future<void> Function(TestApp app, bool Function() returned) body, {
      String at = Routes.signIn,
    }) => testPages(
      name,
      (app, _) async {
        await openSettings(app);
        var returned = false;
        unawaited(app.router.push<void>(at).then((_) => returned = true));
        await app.frames();
        await body(app, () => returned);
      },
      stage: OnboardingStage.done,
      entitlement: TestApp.subscribed,
    );

    for (final way in [_Way.create, _Way.providerLinks]) {
      testSettings('${way.name}: linked, it returns to Settings', (
        app,
        returned,
      ) async {
        expect(await signIn(app, way), [
          'email page + ${Routes.settings}',
          Routes.settings,
        ]);
        expect(returned(), isTrue);
        expect(app.router.canPop(), isTrue);
      });
    }

    for (final way in [_Way.email, _Way.provider]) {
      testSettings('${way.name}: another account goes home, once', (
        app,
        _,
      ) async {
        final seen = await signIn(app, way);
        expect(seen.last, Routes.home);
        expect(seen.join(), isNot(contains(Routes.settings)));
        expect(app.front, Routes.home);
        expect(app.router.canPop(), isFalse);
      });
    }

    testSettings('closed with back as the account arrives: Settings stays', (
      app,
      _,
    ) async {
      await tap(app, "Don't have an account? Create one");
      await fill(app);
      await tap(app, 'Create account');
      app.router.pop();
      app.auth.verify();
      expect((await app.frames()).last, Routes.settings);
      expect(app.front, Routes.settings);
    });

    for (final (exists, late) in [
      (false, Duration.zero),
      (true, Duration.zero),
      // While Settings leaves with the sheet, and once they are gone.
      (true, const Duration(milliseconds: 100)),
      (true, const Duration(milliseconds: 700)),
    ]) {
      testPages(
        'Keep your nights with Google, the account '
        '${exists ? 'there already' : 'new'}, answered after '
        '${late.inMilliseconds} ms',
        (app, _) async {
          final context = await openSettings(app);
          app.auth
            ..providerExists = exists
            ..answersAfter = late;
          unawaited(showKeepYourNightsSheet(context, onUseEmail: () {}));
          await app.frames();
          await app.tester.tap(find.text('Continue with Google'));
          await app.frames();
          if (exists) {
            await app.tester.tap(find.text('Use existing account'));
            await app.frames();
          }
          final at = exists ? Routes.home : Routes.settings;
          expect((await app.frames()).last, at);
          expect(app.front, at);
          expect(find.byType(GnBottomSheet), findsNothing);
        },
        stage: OnboardingStage.done,
        entitlement: TestApp.subscribed,
      );
    }
  });

  group('the redirect passed again', () {
    /// Settings over home, and [Routes.language] pushed on it.
    void testRefresh(
      String name,
      Future<void> Function(TestApp app, void Function() refresh) body,
    ) => testPages(
      name,
      (app, _) async {
        unawaited(app.router.push<void>(Routes.settings));
        await app.frames();
        await body(app, () => app.gateClosed.value = !app.gateClosed.value);
      },
      stage: OnboardingStage.done,
      entitlement: TestApp.subscribed,
    );

    for (final before in [true, false]) {
      testRefresh('${before ? 'before' : 'after'} a page closes in the same '
          'frame does not bring it back', (app, refresh) async {
        unawaited(app.router.push<void>(Routes.signIn));
        await app.frames();
        if (before) refresh();
        app.router.pop();
        if (!before) refresh();
        expect((await app.frames()).last, Routes.settings);
      });
    }

    testRefresh('nothing passes it once the router is disposed', (
      app,
      refresh,
    ) async {
      await app.tester.pumpWidget(const SizedBox());
      app.router.dispose();
      refresh();
      expect(app.tester.takeException(), isNull);
    });

    testRefresh('leaves a pushed page its result', (app, refresh) async {
      Object? result;
      unawaited(app.router.push(Routes.signIn).then((r) => result = r));
      await app.frames();
      refresh();
      await app.frames();
      app.router.pop(true);
      await app.frames();
      expect(result, isTrue);
    });
  });
}
