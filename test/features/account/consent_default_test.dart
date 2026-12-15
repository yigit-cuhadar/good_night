import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/account/account_module.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements AuthRepository {}

class _MockConsents extends Mock implements ConsentRepository {}

class _MockTelemetry extends Mock implements Telemetry {}

/// Analytics is on until the user turns it off (SPEC Decisions › Analytics):
/// the switch and collection follow the app's [AppAccountModule]
/// default for a user who never answered.
void main() {
  const guest = AuthUser(id: 'g', isAnonymous: true);

  late _MockAuth auth;
  late _MockConsents consents;
  late _MockTelemetry telemetry;
  late StreamController<AuthUser?> users;
  late StreamController<StoredConsent> stored;
  late ConsentCubit cubit;

  setUp(() {
    auth = _MockAuth();
    consents = _MockConsents();
    telemetry = _MockTelemetry();
    users = StreamController<AuthUser?>();
    stored = StreamController<StoredConsent>();
    when(() => auth.watchUser()).thenAnswer((_) => users.stream);
    when(() => auth.currentUser).thenReturn(guest);
    when(() => consents.watchConsent('g')).thenAnswer((_) => stored.stream);
    when(() => telemetry.follow(any())).thenAnswer((_) async => const Ok(null));
    when(() => telemetry.apply(any(), any()))
        .thenAnswer((_) async => const Ok(null));
    cubit = ConsentCubit(
      watchAuthUser: WatchAuthUser(auth),
      getCurrentUser: GetCurrentUser(auth),
      deletionUnderway: DeletionUnderway(),
      watchConsent: WatchAnalyticsConsent(consents),
      saveConsent: SaveAnalyticsConsent(consents),
      followUser: FollowAnalyticsUser(telemetry),
      applyConsent: ApplyAnalyticsConsent(telemetry),
      collectUnanswered: AppAccountModule.collectUnanswered,
    );
  });

  tearDown(() => cubit.close());

  Future<void> read(bool? consent, {bool fromServer = true}) async {
    users.add(guest);
    await pumpEventQueue();
    stored.add((consent: consent, fromServer: fromServer));
    await pumpEventQueue();
  }

  test('a user who never answered is collected for', () {
    expect(AppAccountModule.collectUnanswered, isTrue);
  });

  test('the switch shows on for a user who never answered, and the server\'s '
      'missing answer applies the default', () async {
    await read(null);

    expect(cubit.state.loaded, isTrue);
    expect(cubit.state.sharing, isTrue);
    verify(() => telemetry.apply('g', null)).called(1);
  });

  test('a cached copy without an answer turns nothing on', () async {
    await read(null, fromServer: false);

    expect(cubit.state.sharing, isTrue);
    verifyNever(() => telemetry.apply(any(), any()));
  });

  test('a no given on another device stays off here', () async {
    await read(false);

    expect(cubit.state.sharing, isFalse);
    verify(() => telemetry.apply('g', false)).called(1);
  });
}
