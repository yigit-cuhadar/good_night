import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_messaging/forge_messaging.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:forge_sun/sun.dart';
import 'package:go_router/go_router.dart';
import 'package:good_night/app/announcement_taps.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_gate.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:good_night/features/subscription/domain/subscription_repositories.dart';
import 'package:good_night/features/subscription/domain/subscription_usecases.dart';
import 'package:good_night/features/subscription/presentation/entitlement_gate.dart';
import 'package:good_night/features/subscription/presentation/purchaser_session.dart';
import 'package:good_night/features/subscription/presentation/trial_reminder_follower.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../features/analytics/recording_telemetry.dart';

const _account = AuthUser(id: 'account', email: 'a@b.co', emailVerified: true);
const _guest = AuthUser(id: 'guest', isAnonymous: true);

/// Firebase's order: its current user changes first, then every listener
/// of the user stream hears of it. The guest's creation waits for [guest].
class _Auth extends Mock implements AuthRepository {
  _Auth(this.currentUser);

  @override
  AuthUser? currentUser;
  final _users = StreamController<AuthUser?>.broadcast();
  var guest = Completer<Result<AuthUser>>();
  final log = <String>[];

  void change(AuthUser? user) {
    currentUser = user;
    _users.add(user);
  }

  @override
  Stream<AuthUser?> watchUser() async* {
    yield currentUser;
    yield* _users.stream;
  }

  @override
  Future<Result<void>> signOut() async {
    log.add('signed out');
    change(null);
    return const Ok(null);
  }

  @override
  Future<Result<AuthUser>> signInAnonymously() async {
    final result = await guest.future;
    if (result case Ok(:final value)) change(value);
    return result;
  }
}

/// A store whose user switches answer when told to.
class _Store extends Mock implements PurchasesRepository {
  final switches = <String, Completer<Result<Entitlement>>>{};
  final updates = StreamController<Entitlement>.broadcast();

  Future<Result<Entitlement>> _switch(String user) =>
      (switches[user] = Completer()).future;

  @override
  Future<Result<void>> configure() async => const Ok(null);

  @override
  Stream<Entitlement> watchEntitlement() => updates.stream;

  @override
  Future<Result<Entitlement>> identify(String userId) => _switch(userId);

  @override
  Future<Result<Entitlement>> reset() => _switch('nobody');
}

class _ForgetPushToken extends Mock implements ForgetPushToken {}

class _Reminder implements TrialReminderRepository {
  final calls = <String>[];

  @override
  Future<Result<void>> schedule(DateTime at) async {
    calls.add('schedule');
    return const Ok(null);
  }

  @override
  Future<Result<void>> cancel() async {
    calls.add('cancel');
    return const Ok(null);
  }
}

/// Onboarding's row, its changes told as the database does: later.
class _Kept implements OnboardingRepository {
  _Kept(OnboardingStage stage, String? consentOwedBy)
    : now = Onboarding(
        progress: OnboardingProgress(
          stage: stage,
          consentOwedBy: consentOwedBy,
        ),
      );

  Onboarding now;
  final _changes = StreamController<Onboarding>.broadcast();

  @override
  Future<Result<Onboarding>> get() async => Ok(now);

  @override
  Future<Result<void>> save(Onboarding onboarding) async {
    _changes.add(now = onboarding);
    return const Ok(null);
  }

  @override
  Future<Result<void>> update(Onboarding Function(Onboarding kept) change) =>
      save(change(now));

  @override
  Stream<Onboarding> watch() async* {
    yield now;
    yield* _changes.stream;
  }
}

class _NotificationAccess extends Mock implements GetNotificationAccess {}

class _LocationAccess extends Mock implements GetLocationAccess {}

class _StoredProfile extends Mock implements GetStoredProfile {}

class _RecordConsent extends Mock implements RecordConsent {}

class _SaveTargets extends Mock implements SaveSleepTargets {}

class _SaveProfile extends Mock implements SaveProfile {}

class _ConnectHealth extends Mock implements ConnectHealth {}

class _HealthAverages extends Mock implements GetHealthAverages {}

/// The router's delegate without its pages, which need the whole app.
class _NoPages extends RouterDelegate<RouteMatchList> with ChangeNotifier {
  _NoPages(this._delegate) {
    _delegate.addListener(notifyListeners);
  }

  final GoRouterDelegate _delegate;

  @override
  RouteMatchList get currentConfiguration => _delegate.currentConfiguration;

  @override
  Future<void> setNewRoutePath(RouteMatchList configuration) =>
      _delegate.setNewRoutePath(configuration);

  @override
  Future<bool> popRoute() async => false;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

/// The app's router over the real session, entitlement and reminder, with
/// every page in front since the last [moves] read.
class _App {
  _App(
    this.tester, {
    AuthUser user = _account,
    this.authFirst = false,
    OnboardingStage stage = OnboardingStage.done,
    String? consentOwedBy,
  }) : auth = _Auth(user),
       kept = _Kept(stage, consentOwedBy);

  final WidgetTester tester;

  /// Whether `AuthCubit` hears of a user before the store's session does;
  /// the streams promise no order.
  final bool authFirst;
  final _Auth auth;
  final _Kept kept;
  late final gate = OnboardingGate(WatchOnboarding(kept));
  final store = _Store();
  final reminder = _Reminder();
  final forgetPushToken = _ForgetPushToken();
  final _moves = <String>[];
  late final AuthCubit cubit;
  late final GoRouter router;

  static const subscribed = Entitlement(isActive: true);
  static const none = Entitlement.none();

  String get front =>
      openLocations(router.routerDelegate.currentConfiguration).last;

  List<String> moves() {
    final moves = [..._moves];
    _moves.clear();
    return moves;
  }

  Future<void> start(Entitlement entitlement) async {
    when(() => forgetPushToken(any())).thenAnswer((call) async {
      auth.log.add('push token of ${call.positionalArguments.first} forgotten');
      return const Ok(null);
    });
    void followAuth() => cubit = AuthCubit(
      watchAuthUser: WatchAuthUser(auth),
      signOut: SignOutForgettingPushToken(
        auth,
        GetCurrentUser(auth),
        forgetPushToken,
      ),
      deleteAccount: DeleteAccount(auth),
      signInAnonymously: SignInAnonymously(auth),
    );
    if (authFirst) followAuth();
    final entitlements = EntitlementCubit(
      configure: ConfigurePurchases(store),
      watchEntitlement: WatchEntitlement(store),
      identify: IdentifyPurchaser(store),
      reset: ResetPurchaser(store),
      refresh: RefreshEntitlement(store),
      getManagementUrl: GetManagementUrl(store),
      presentCustomerCenter: PresentCustomerCenter(store),
    );
    final session = PurchaserSession(
      watchAuthUser: WatchAuthUser(auth),
      entitlement: entitlements,
    );
    TrialReminderFollower(entitlements, SyncTrialReminder(reminder)).start();
    if (!authFirst) followAuth();
    router = buildRouter(
      cubit,
      currentUser: GetCurrentUser(auth),
      checkIn: Future.value(),
      nightRunning: Future.value(false),
      onboarding: gate,
      consentOwedBy: gate.consentOwedBy,
      consentUnread: gate.consentUnread,
      entitled: EntitlementGate(entitlements, session.identified),
      accountDeleted: ValueNotifier(false),
      deleting: ValueNotifier(false),
      gateClosed: ValueNotifier(false),
      onStartAgain: () {},
    );
    String? last;
    router.routerDelegate.addListener(() {
      final open = openLocations(router.routerDelegate.currentConfiguration);
      if (open.isEmpty || open.last == last) return;
      _moves.add(last = open.last);
    });
    // Not awaited: it ends in the test's own zone, which no longer runs.
    addTearDown(() => unawaited(session.cancel()));
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Router(
          routeInformationProvider: router.routeInformationProvider,
          routeInformationParser: router.routeInformationParser,
          routerDelegate: _NoPages(router.routerDelegate),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await answer(auth.currentUser!.id, entitlement);
  }

  /// Onboarding's flow, as its page runs it; the account's consent is read
  /// when [consented] answers.
  Future<OnboardingCubit> openFlow(
    Completer<Result<StoredProfile>> consented, {
    OnboardingStep? opensOn = OnboardingStep.signIn,
  }) async {
    final notifications = _NotificationAccess();
    when(() => notifications(any())).thenAnswer((_) async => const Ok(true));
    final location = _LocationAccess();
    when(() => location(any()))
        .thenAnswer((_) async => const Ok(LocationAccess.allowed));
    final profile = _StoredProfile();
    when(() => profile(any())).thenAnswer((_) => consented.future);
    final record = _RecordConsent();
    when(() => record(any())).thenAnswer((_) async => const Ok(null));
    final flow = OnboardingCubit(
      GetOnboarding(kept),
      SaveOnboardingStep(kept),
      KeepOnboarding(kept),
      ReachOnboardingPaywall(kept),
      notifications,
      location,
      GetCurrentUser(auth),
      record,
      profile,
      _SaveTargets(),
      _SaveProfile(),
      _ConnectHealth(),
      _HealthAverages(),
      Analytics(RecordingTelemetry()),
      gate.consentUnread,
    );
    var completing = false;
    flow.stream.listen((state) {
      final ended = completing && !state.completing && state.failure == null;
      completing = state.completing;
      if (ended && flow.pastSteps) router.go(Routes.paywall);
    });
    cubit.stream.listen((_) => flow.accountArrived());
    unawaited(flow.load());
    await tester.pumpAndSettle();
    expect(flow.state.step, opensOn);
    return flow;
  }

  /// The guest signs in to an account that exists already.
  Future<void> signInToExisting() async {
    auth.change(_account);
    await tester.pumpAndSettle();
  }

  Future<void> answer(String user, Entitlement entitlement) async {
    store.switches[user]!.complete(Ok(entitlement));
    await tester.pumpAndSettle();
  }

  Future<void> open(String location) async {
    unawaited(router.push<void>(location));
    await tester.pumpAndSettle();
    expect(front, location);
    moves();
  }

  Future<void> signOut() async {
    await cubit.signOut();
    await tester.pumpAndSettle();
  }

  Future<void> createGuest([Result<AuthUser> result = const Ok(_guest)]) async {
    auth.guest.complete(result);
    await tester.pumpAndSettle();
  }
}

void main() {
  setUpAll(() => registerFallbackValue(const NoParams()));

  testWidgets('a subscriber signs out: Settings stays until the guest is '
      'there, then onboarding, and nothing between or after', (tester) async {
    final app = _App(tester);
    await app.start(_App.subscribed);
    await app.open(Routes.settings);
    app.reminder.calls.clear();

    await app.signOut();
    expect(app.cubit.user, _account);
    await app.answer('nobody', _App.none);
    expect(app.front, Routes.settings);
    expect(app.moves(), isEmpty);

    await app.createGuest();
    expect(app.moves(), [Routes.onboarding]);

    await app.answer('guest', _App.none);
    expect(app.front, Routes.onboarding);
    expect(app.moves(), isEmpty);

    // What goes with a sign-out still does.
    expect(app.auth.log, ['push token of account forgotten', 'signed out']);
    expect(app.reminder.calls, contains('cancel'));
  });

  testWidgets('the store answers for nobody only after the guest is there', (
    tester,
  ) async {
    final app = _App(tester);
    await app.start(_App.subscribed);
    await app.open(Routes.settings);

    await app.signOut();
    await app.createGuest();
    expect(app.moves(), [Routes.onboarding]);
    await app.answer('nobody', _App.none);
    await app.answer('guest', _App.none);
    expect(app.moves(), isEmpty);
  });

  testWidgets("signed out from a lapsed account's paywall", (tester) async {
    final app = _App(tester);
    await app.start(_App.none);
    expect(app.front, Routes.paywall);
    app.moves();

    await app.signOut();
    await app.answer('nobody', _App.none);
    expect(app.moves(), isEmpty);
    await app.createGuest();
    await app.answer('guest', _App.none);
    expect(app.moves(), [Routes.onboarding]);
  });

  testWidgets("signed out from onboarding's paywall", (tester) async {
    final app = _App(tester, stage: OnboardingStage.paywall);
    await app.start(_App.none);
    expect(app.front, Routes.paywall);
    app.moves();

    await app.signOut();
    await app.answer('nobody', _App.none);
    await app.createGuest();
    await app.answer('guest', _App.none);
    expect(app.moves(), [Routes.onboarding]);
  });

  testWidgets('signed out from the consent owed, onboarding stays', (
    tester,
  ) async {
    final app = _App(tester, consentOwedBy: _account.id);
    await app.start(_App.subscribed);
    expect(app.front, Routes.onboarding);
    app.moves();

    await app.signOut();
    await app.answer('nobody', _App.none);
    await app.createGuest();
    await app.answer('guest', _App.none);
    expect(app.moves(), isEmpty);
  });

  testWidgets("signed out from Settings' email page", (tester) async {
    final app = _App(tester);
    await app.start(_App.subscribed);
    await app.open(Routes.settings);
    await app.open('${Routes.settings}/auth');

    await app.signOut();
    await app.answer('nobody', _App.none);
    expect(app.moves(), isEmpty);
    await app.createGuest();
    await app.answer('guest', _App.none);
    expect(app.moves(), [Routes.onboarding]);
  });

  testWidgets("signed out from onboarding's email page, it stays", (
    tester,
  ) async {
    final app = _App(tester, consentOwedBy: _account.id);
    await app.start(_App.none);
    await app.open(Routes.onboardingLink);

    await app.signOut();
    await app.answer('nobody', _App.none);
    await app.createGuest();
    await app.answer('guest', _App.none);
    expect(app.moves(), isEmpty);
  });

  testWidgets('offline, no guest can be created: Could not start, and Try '
      'again leads to onboarding', (tester) async {
    final app = _App(tester);
    await app.start(_App.subscribed);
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
    await app.answer('guest', _App.none);
    expect(app.moves(), [Routes.splash, Routes.onboarding]);
  });

  testWidgets('a subscription that ends while signed in still opens the '
      'paywall', (tester) async {
    final app = _App(tester);
    await app.start(_App.subscribed);
    await app.open(Routes.settings);

    app.store.updates.add(_App.none);
    await tester.pumpAndSettle();
    expect(app.moves(), [Routes.paywall]);
  });

  group('a guest past the steps signs in to an existing account', () {
    for (final (stage, entitlement, authFirst) in [
      for (final stage in [OnboardingStage.paywall, OnboardingStage.done])
        for (final entitlement in [_App.subscribed, _App.none])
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
        final app = _App(
          tester,
          user: _guest,
          stage: stage,
          authFirst: authFirst,
        );
        await app.start(_App.none);
        final consented = Completer<Result<StoredProfile>>();
        final flow = await app.openFlow(consented);
        app.moves();

        await app.signInToExisting();
        unawaited(flow.signedIn());
        await app.answer('account', entitlement);
        expect(app.moves(), isEmpty);
        // Killed now, a relaunch asks for it.
        expect(app.kept.now.progress.consentOwedBy, _account.id);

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
          final app = _App(
            tester,
            user: _guest,
            stage: stage,
            authFirst: authFirst,
          );
          await app.start(_App.none);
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
      final app = _App(tester, user: _guest, stage: stage);
      await app.start(_App.none);
      final consented = Completer<Result<StoredProfile>>();
      final flow = await app.openFlow(consented);
      app.moves();

      await app.signInToExisting();
      unawaited(flow.signedIn());
      consented.complete(const Ok((consented: true, profile: null)));
      await tester.pumpAndSettle();
      expect(app.front, moves.first);
      await app.answer('account', _App.none);
      expect(app.moves(), moves);
    }
  });

  testWidgets('killed before its consent was read, a relaunch reads it and '
      'goes on, asking nothing', (tester) async {
    for (final (stage, next) in [
      (OnboardingStage.paywall, Routes.paywall),
      (OnboardingStage.done, Routes.home),
    ]) {
      final app = _App(tester, stage: stage, consentOwedBy: _account.id);
      await app.start(_App.subscribed);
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
    final app = _App(tester);
    await app.start(_App.subscribed);
    app.router.go(Routes.sleep);
    await tester.pumpAndSettle();
    app.moves();

    app.auth.change(null);
    await tester.pumpAndSettle();
    await app.answer('nobody', _App.none);
    await app.createGuest();
    await app.answer('guest', _App.none);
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
    final app = _App(tester);
    await app.start(_App.subscribed);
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
    final app = _App(tester);
    await app.start(_App.subscribed);
    await app.open(Routes.settings);

    app.auth.change(null);
    await tester.pumpAndSettle();
    app.auth.change(_account);
    await tester.pumpAndSettle();
    await app.answer('nobody', _App.none);
    expect(app.moves(), isEmpty);
    await app.answer('account', _App.subscribed);
    expect(app.moves(), isEmpty);
  });
}
