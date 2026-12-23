import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_haptics/forge_haptics.dart';
import 'package:forge_messaging/forge_messaging.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:forge_sun/sun.dart';
import 'package:go_router/go_router.dart';
import 'package:good_night/app/announcement_taps.dart';
import 'package:good_night/app/router.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/scene/opening_film.dart';
import 'package:good_night/features/account/presentation/email_auth_page.dart';
import 'package:good_night/features/account/presentation/sign_out_cubit.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/backup/domain/backup_usecases.dart';
import 'package:good_night/features/backup/presentation/last_backup_cubit.dart';
import 'package:good_night/features/haptics/presentation/haptics.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/music_bed/presentation/music_bed_cubit.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_moments.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/onboarding/presentation/main_sounds_cubit.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_cubit.dart';
import 'package:good_night/features/onboarding/presentation/onboarding_gate.dart';
import 'package:good_night/features/onboarding/presentation/provider_sign_in_cubit.dart';
import 'package:good_night/features/onboarding/presentation/plan_lines_cubit.dart';
import 'package:good_night/features/onboarding/presentation/sleep_plan_cubit.dart';
import 'package:good_night/features/onboarding/presentation/steps/consent_step.dart';
import 'package:good_night/features/onboarding/presentation/steps/reasons_step.dart';
import 'package:good_night/features/onboarding/presentation/steps/sign_in_step.dart';
import 'package:good_night/features/onboarding/presentation/steps/welcome_step.dart';
import 'package:good_night/features/profile/domain/profile_repository.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:good_night/features/subscription/domain/subscription_repositories.dart';
import 'package:good_night/features/subscription/domain/subscription_usecases.dart';
import 'package:good_night/features/subscription/presentation/entitlement_gate.dart';
import 'package:good_night/features/subscription/presentation/purchaser_session.dart';
import 'package:good_night/features/subscription/presentation/subscription_settings_cubit.dart';
import 'package:good_night/features/subscription/presentation/trial_reminder_follower.dart';
import 'package:good_night/features/sun/domain/sun_usecases.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../features/analytics/recording_telemetry.dart';

const account = AuthUser(id: 'account', email: 'a@b.co', emailVerified: true);
const guest = AuthUser(id: 'guest', isAnonymous: true);

/// Firebase's order: its current user changes first, then every listener
/// of the user stream hears of it. The guest's creation waits for [guest].
class FakeAuth extends Mock implements AuthRepository {
  FakeAuth(this.currentUser);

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

  /// The account an email or a provider signs in to.
  AuthUser existing = account;

  /// What a sign-in waits for before its account arrives; null for nothing.
  Completer<void>? arrives;

  /// How long a provider's sign-in answers after its user was heard of.
  var answersAfter = Duration.zero;

  /// The providers whose own sheets opened.
  final sheets = <SocialProvider>[];

  /// Whether the provider's account exists already.
  var providerExists = true;

  @override
  DateTime? get verificationSentAt => null;

  @override
  Future<Result<AuthUser>> signInWithEmail(String _, String _) async {
    await arrives?.future;
    change(existing);
    return Ok(existing);
  }

  /// Links the guest, its address not verified yet.
  @override
  Future<Result<AuthUser>> signUpWithEmail(String _, String _) async {
    await arrives?.future;
    final linked = AuthUser(
      id: currentUser!.id,
      email: 'new@b.co',
      signInMethods: const {SignInMethod.email},
    );
    change(linked);
    return Ok(linked);
  }

  /// The link mailed to the address was opened.
  void verify() => change(
    AuthUser(
      id: currentUser!.id,
      email: currentUser!.email,
      signInMethods: const {SignInMethod.email},
      emailVerified: true,
    ),
  );

  @override
  Future<Result<void>> sendEmailVerification() async => const Ok(null);

  @override
  Future<Result<AuthUser>> reloadUser() async {
    await reloads?.future;
    if (verifiedInBrowser) {
      verifiedInBrowser = false;
      verify();
    }
    return Ok(currentUser!);
  }

  /// The link was opened while the app was closed: told on a reload.
  var verifiedInBrowser = false;

  /// What a reload waits for; null for nothing.
  Completer<void>? reloads;

  @override
  Future<Result<AuthUser>> signInWithProvider(
    SocialProvider provider, {
    bool replaceGuest = false,
  }) async {
    sheets.add(provider);
    if (providerExists && !replaceGuest) {
      return const Err(AuthFailure('exists', code: accountExistsCode));
    }
    await arrives?.future;
    final user = providerExists
        ? existing
        : AuthUser(
            id: currentUser!.id,
            email: 'new@b.co',
            signInMethods: const {SignInMethod.google},
            emailVerified: true,
          );
    change(user);
    if (answersAfter > Duration.zero) await Future<void>.delayed(answersAfter);
    return Ok(user);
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
class FakeStore extends Mock implements PurchasesRepository {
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

class FakeReminder implements TrialReminderRepository {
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
class KeptOnboarding implements OnboardingRepository {
  KeptOnboarding(OnboardingStage stage, String? consentOwedBy)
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

  /// How long after a write its change is told.
  var toldAfter = Duration.zero;

  /// Whether nothing can be kept.
  var fails = false;

  @override
  Future<Result<void>> save(Onboarding onboarding) async {
    if (fails) return const Err(UnknownFailure());
    now = onboarding;
    unawaited(Future<void>.delayed(toldAfter, () => _changes.add(onboarding)));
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

class _MainSounds extends MockCubit<MainSoundsState>
    implements MainSoundsCubit {}

class _MusicBed extends MockCubit<MusicBedState> implements MusicBedCubit {}

class _SubscriptionSettings extends MockCubit<SubscriptionSettingsState>
    implements SubscriptionSettingsCubit {}

class _LastBackup extends Mock implements WatchLastBackup {}

class _SleepPlan extends Mock implements GetSleepPlan {}

class _PlanLines extends Mock implements GetPlanLines {}

class _Moments implements OnboardingMoments {
  @override
  void play(OnboardingMoment moment) {}
}

/// A page of the app at [path] that needs more of it than [TestApp] has.
class StandInPage extends StatelessWidget {
  const StandInPage(this.path, {super.key});

  final String path;

  @override
  Widget build(BuildContext context) => const Scaffold();
}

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
class TestApp {
  TestApp(
    this.tester, {
    AuthUser user = account,
    this.authFirst = false,
    OnboardingStage stage = OnboardingStage.done,
    String? consentOwedBy,
    Future<DateTime?>? checkIn,
    Future<bool>? nightRunning,
  }) : checkIn = checkIn ?? Future.value(),
       nightRunning = nightRunning ?? Future.value(false),
       auth = FakeAuth(user),
       kept = KeptOnboarding(stage, consentOwedBy);

  final WidgetTester tester;

  /// What the launch reads: the night to check in on, and whether one runs.
  final Future<DateTime?> checkIn;
  final Future<bool> nightRunning;

  /// Whether `AuthCubit` hears of a user before the store's session does;
  /// the streams promise no order.
  final bool authFirst;
  final FakeAuth auth;
  final KeptOnboarding kept;
  late final gate = OnboardingGate(WatchOnboarding(kept));
  final gateClosed = ValueNotifier(false);
  final accountDeleted = ValueNotifier<bool?>(false);
  late final EntitlementGate entitled;
  final store = FakeStore();
  final reminder = FakeReminder();
  final forgetPushToken = _ForgetPushToken();
  final _moves = <String>[];

  /// How often the flow read an account's consent.
  var consentReads = 0;
  late final AuthCubit cubit;
  late final EntitlementCubit entitlements;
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

  /// The store has not answered yet without an [entitlement].
  Future<void> start([Entitlement? entitlement]) async {
    _build();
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
    if (entitlement != null) await answer(auth.currentUser!.id, entitlement);
  }

  /// Starts with onboarding's pages and the email page as the app shows
  /// them, over bare ones ([StandInPage]).
  Future<void> startPages(
    Entitlement entitlement,
    Completer<Result<StoredProfile>> consented,
  ) async {
    _build();
    final sounds = _MainSounds();
    whenListen(
      sounds,
      Stream.value(const MainSoundsState(status: MainSoundsStatus.ready)),
      initialState: const MainSoundsState(),
    );
    when(sounds.start).thenAnswer((_) async {});
    final bed = _MusicBed();
    whenListen(
      bed,
      const Stream<MusicBedState>.empty(),
      initialState: const MusicBedState(),
    );
    when(bed.start).thenAnswer((_) async {});
    final subscription = _SubscriptionSettings();
    whenListen(
      subscription,
      const Stream<SubscriptionSettingsState>.empty(),
      initialState: const SubscriptionSettingsState(),
    );
    final plan = _SleepPlan();
    when(plan.call).thenAnswer((_) async => const Err(UnknownFailure()));
    final lines = _PlanLines();
    when(lines.call).thenAnswer((_) async => const Err(UnknownFailure()));
    final lastBackup = _LastBackup();
    when(lastBackup.call).thenAnswer((_) => const Stream.empty());
    sl
      ..registerFactory<MainSoundsCubit>(() => sounds)
      ..registerFactory<MusicBedCubit>(() => bed)
      ..registerFactory<OnboardingMoments>(_Moments.new)
      ..registerFactory(() => SleepPlanCubit(plan))
      ..registerFactory(() => PlanLinesCubit(lines))
      ..registerSingleton(entitlements)
      ..registerFactory<SubscriptionSettingsCubit>(() => subscription)
      ..registerFactory(() => LastBackupCubit(lastBackup))
      ..registerLazySingleton(
        () => SignOutCubit(
          _signOut,
          GetCurrentUser(auth),
          WatchAuthUser(auth),
          Analytics(RecordingTelemetry()),
        ),
      )
      ..registerFactory(() => _flow(consented))
      ..registerFactory(() => ProviderSignInCubit(SignInWithProvider(auth)))
      ..registerFactory(
        () => AuthFormCubit(
          signInWithEmail: SignInWithEmail(auth),
          signUpWithEmail: SignUpWithEmail(auth),
          signInWithProvider: SignInWithProvider(auth),
          sendPasswordReset: SendPasswordReset(auth),
          getCurrentUser: GetCurrentUser(auth),
          signInAnonymously: SignInAnonymously(auth),
        ),
      )
      ..registerFactory(
        () => EmailVerificationCubit(
          reloadUser: ReloadUser(auth),
          sendEmailVerification: SendEmailVerification(auth),
          changeEmail: ChangeEmail(auth),
          getVerificationSentAt: GetVerificationSentAt(auth),
          signOut: SignOut(auth),
        ),
      );
    addTearDown(sl.reset);
    _standIns();
    await tester.pumpWidget(
      BlocProvider<AuthCubit>.value(
        value: cubit,
        child: HapticsScope(
          haptics: Haptics(FakeHapticPlayer()),
          child: MaterialApp.router(
            theme: gnTheme(),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      ),
    );
    await frames();
    store.switches[auth.currentUser!.id]!.complete(Ok(entitlement));
    // Welcome's opening, whose buttons wait for its end.
    await tester.pump(OpeningFilm.length);
    await frames();
  }

  /// Bare pages in place of those that need the whole app; the routes are
  /// the app's.
  void _standIns() {
    final routes = router.configuration.routes;
    for (final (i, route) in routes.indexed.toList()) {
      final path = switch (route) {
        StatefulShellRoute() => Routes.home,
        GoRoute(:final path) => path,
        _ => null,
      };
      if (!_standIn.contains(path)) continue;
      routes[i] = GoRoute(
        path: path!,
        builder: (_, _) => StandInPage(path),
        routes: route is GoRoute ? route.routes : const [],
      );
    }
  }

  static const _standIn = [Routes.home, Routes.paywall, Routes.settings];

  /// The store's answer for [user] while the pages show.
  Future<List<String>> answerPages(String user, Entitlement entitlement) {
    store.switches[user]!.complete(Ok(entitlement));
    return frames();
  }

  /// Every screen seen, frame by frame, for a second: each change once.
  Future<List<String>> frames() async {
    final seen = <String>[];
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      final now = _screens().join(' + ');
      if (seen.isEmpty || seen.last != now) seen.add(now);
    }
    return seen;
  }

  /// The screens on stage, two while one takes the other's place.
  List<String> _screens() => [
    for (final (type, name) in const [
      (WelcomeStep, 'welcome'),
      (SignInStep, 'sign-in step'),
      (ConsentStep, 'consent'),
      (ReasonsStep, 'reasons'),
      (EmailAuthPage, 'email page'),
    ])
      for (final _ in find.byType(type).evaluate()) name,
    for (final page in tester.widgetList<StandInPage>(find.byType(StandInPage)))
      page.path,
  ];

  late final _signOut = SignOutForgettingPushToken(
    auth,
    GetCurrentUser(auth),
    forgetPushToken,
  );

  void _build() {
    when(() => forgetPushToken(any())).thenAnswer((call) async {
      auth.log.add('push token of ${call.positionalArguments.first} forgotten');
      return const Ok(null);
    });
    void followAuth() => cubit = AuthCubit(
      watchAuthUser: WatchAuthUser(auth),
      signOut: _signOut,
      deleteAccount: DeleteAccount(auth),
      signInAnonymously: SignInAnonymously(auth),
    );
    if (authFirst) followAuth();
    entitlements = EntitlementCubit(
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
      checkIn: checkIn,
      nightRunning: nightRunning,
      onboarding: gate,
      consentOwedBy: gate.consentOwedBy,
      consentUnread: gate.consentUnread,
      entitled: entitled = EntitlementGate(entitlements, session.identified),
      accountDeleted: accountDeleted,
      deleting: ValueNotifier(false),
      gateClosed: gateClosed,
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
  }

  /// The flow over [kept], the account's consent read when [consented]
  /// answers.
  OnboardingCubit _flow(Completer<Result<StoredProfile>> consented) {
    final notifications = _NotificationAccess();
    when(() => notifications(any())).thenAnswer((_) async => const Ok(true));
    final location = _LocationAccess();
    when(() => location(any()))
        .thenAnswer((_) async => const Ok(LocationAccess.allowed));
    final profile = _StoredProfile();
    when(() => profile(any())).thenAnswer((_) {
      consentReads++;
      return consented.future;
    });
    final record = _RecordConsent();
    when(() => record(any())).thenAnswer((_) async => const Ok(null));
    return OnboardingCubit(
      GetOnboarding(kept),
      SaveOnboardingStep(kept),
      KeepOnboarding(kept),
      ReachOnboardingPaywall(kept),
      notifications,
      location,
      GetCurrentUser(auth),
      ReloadUser(auth),
      record,
      profile,
      _SaveTargets(),
      _SaveProfile(),
      _ConnectHealth(),
      _HealthAverages(),
      Analytics(RecordingTelemetry()),
      gate.consentUnread,
    );
  }

  /// Onboarding's flow, as its page runs it; the account's consent is read
  /// when [consented] answers.
  Future<OnboardingCubit> openFlow(
    Completer<Result<StoredProfile>> consented, {
    OnboardingStep? opensOn = OnboardingStep.signIn,
  }) async {
    final flow = _flow(consented);
    cubit.stream.listen((_) => flow.accountArrived());
    unawaited(flow.load());
    await tester.pumpAndSettle();
    expect(flow.state.step, opensOn);
    return flow;
  }

  /// The guest signs in to an account that exists already.
  Future<void> signInToExisting() async {
    auth.change(account);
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

  Future<void> createGuest([Result<AuthUser> result = const Ok(guest)]) async {
    auth.guest.complete(result);
    await tester.pumpAndSettle();
  }
}
