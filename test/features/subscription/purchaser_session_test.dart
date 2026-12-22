import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/presentation/purchaser_session.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockEntitlementCubit extends Mock implements EntitlementCubit {}

void main() {
  const guest = AuthUser(id: 'g1', isAnonymous: true);
  const linked = AuthUser(id: 'g1', email: 'a@b.co');
  const other = AuthUser(id: 'u2', email: 'c@d.co');

  late StreamController<AuthUser?> users;
  late _MockAuthRepository auth;
  late _MockEntitlementCubit entitlement;
  late PurchaserSession session;

  setUp(() {
    users = StreamController<AuthUser?>();
    auth = _MockAuthRepository();
    when(auth.watchUser).thenAnswer((_) => users.stream);
    entitlement = _MockEntitlementCubit();
    when(() => entitlement.identify(any()))
        .thenAnswer((_) async => const Ok(null));
    when(entitlement.reset).thenAnswer((_) async => const Ok(null));
  });

  void start() => session = PurchaserSession(
    watchAuthUser: WatchAuthUser(auth),
    entitlement: entitlement,
    retryDelay: const Duration(seconds: 1),
    maxRetryDelay: const Duration(seconds: 2),
  );

  test('identifies the signed-in uid and resets when signed out', () async {
    start();
    users
      ..add(null)
      ..add(guest)
      ..add(other)
      ..add(null);
    await pumpEventQueue();
    await session.cancel();

    verifyInOrder([
      entitlement.reset,
      () => entitlement.identify('g1'),
      () => entitlement.identify('u2'),
      entitlement.reset,
    ]);
  });

  test(
    'linking a guest keeps the uid, so the store is not asked again',
    () async {
      start();
      users
        ..add(guest)
        ..add(linked);
      await pumpEventQueue();
      await session.cancel();

      verify(() => entitlement.identify('g1')).called(1);
    },
  );

  test('a failed switch is retried, backing off, until it succeeds', () {
    fakeAsync((async) {
      var calls = 0;
      when(() => entitlement.identify('g1')).thenAnswer((_) async {
        calls++;
        return calls < 4 ? const Err(NetworkFailure()) : const Ok(null);
      });
      start();
      users.add(guest);
      async.flushMicrotasks();
      expect(calls, 1);

      async.elapse(const Duration(seconds: 1));
      expect(calls, 2);
      // Doubled to 2 s, the most.
      async.elapse(const Duration(seconds: 1));
      expect(calls, 2);
      async.elapse(const Duration(seconds: 1));
      expect(calls, 3);
      async.elapse(const Duration(seconds: 2));
      expect(calls, 4);
      async.elapse(const Duration(seconds: 10));
      expect(calls, 4);
      session.cancel();
    });
  });

  test("identified once the store is on the signed-in user, not on nobody's "
      'or an earlier answer', () async {
    final switches = <Completer<Result<void>>>[];
    Future<Result<void>> next() {
      switches.add(Completer());
      return switches.last.future;
    }

    when(() => entitlement.identify(any())).thenAnswer((_) => next());
    when(entitlement.reset).thenAnswer((_) => next());
    start();
    users.add(other);
    await pumpEventQueue();
    expect(session.identified.value, isFalse);
    switches[0].complete(const Ok(null));
    await pumpEventQueue();
    expect(session.identified.value, isTrue);

    // The same user twice, the first time's answer the last to come: it is
    // from before nobody was there.
    users
      ..add(null)
      ..add(other)
      ..add(null)
      ..add(other);
    await pumpEventQueue();
    switches[2].complete(const Ok(null));
    await pumpEventQueue();
    expect(session.identified.value, isFalse);
    switches[4].complete(const Ok(null));
    await pumpEventQueue();
    expect(session.identified.value, isTrue);
    switches.removeRange(1, switches.length);

    users
      ..add(null)
      ..add(other);
    await pumpEventQueue();
    expect(session.identified.value, isFalse);
    switches[1].complete(const Ok(null));
    await pumpEventQueue();
    expect(session.identified.value, isFalse);
    switches[2].complete(const Ok(null));
    await pumpEventQueue();
    expect(session.identified.value, isTrue);

    users.add(null);
    await pumpEventQueue();
    switches[3].complete(const Ok(null));
    await pumpEventQueue();
    expect(session.identified.value, isFalse);
    await session.cancel();
  });

  test('resume retries a failed switch at once', () {
    fakeAsync((async) {
      var calls = 0;
      when(() => entitlement.identify('g1')).thenAnswer((_) async {
        calls++;
        return calls == 1 ? const Err(NetworkFailure()) : const Ok(null);
      });
      start();
      users.add(guest);
      async.flushMicrotasks();
      session.resume();
      async.flushMicrotasks();
      expect(calls, 2);
      // Nothing failed, so nothing more.
      session.resume();
      async.elapse(const Duration(seconds: 5));
      expect(calls, 2);
      session.cancel();
    });
  });

  test("a later user's switch replaces a failed one's retry", () {
    fakeAsync((async) {
      when(() => entitlement.identify('g1'))
          .thenAnswer((_) async => const Err(NetworkFailure()));
      start();
      users.add(guest);
      async.flushMicrotasks();
      users.add(other);
      async.flushMicrotasks();
      async.elapse(const Duration(seconds: 10));

      verify(() => entitlement.identify('g1')).called(1);
      verify(() => entitlement.identify('u2')).called(1);
      session.cancel();
    });
  });
}
