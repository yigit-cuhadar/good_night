import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/data/device_trial_reminder_repository.dart';
import 'package:good_night/features/subscription/domain/subscription_repositories.dart';
import 'package:good_night/features/subscription/domain/subscription_usecases.dart';
import 'package:good_night/features/subscription/presentation/trial_reminder_follower.dart';
import 'package:good_night/features/subscription/subscription_module.dart';
import 'package:mocktail/mocktail.dart';

class _FakeReminder implements TrialReminderRepository {
  final calls = <String>[];
  Completer<void>? hold;

  @override
  Future<Result<void>> schedule(DateTime at) async {
    calls.add('schedule $at');
    await hold?.future;
    return const Ok(null);
  }

  @override
  Future<Result<void>> cancel() async {
    calls.add('cancel');
    return const Ok(null);
  }
}

class _MockNotifications extends Mock implements Notifications {}

class _MockEntitlementCubit extends MockCubit<EntitlementState>
    implements EntitlementCubit {}

class _MockSync extends Mock implements SyncTrialReminder {}

final _now = DateTime(2026, 12, 7, 21);
final _end = DateTime(2026, 12, 14, 21);

Entitlement _trial({bool willRenew = true, DateTime? end}) => Entitlement(
  isActive: true,
  isInTrial: true,
  willRenew: willRenew,
  expiresAt: end ?? _end,
);

void main() {
  setUpAll(() => registerFallbackValue(const Entitlement.none()));

  group('SyncTrialReminder', () {
    late _FakeReminder reminder;
    late SyncTrialReminder sync;

    setUp(() {
      reminder = _FakeReminder();
      sync = SyncTrialReminder(reminder, now: () => _now);
    });

    test('sets it two days before a renewing trial ends', () async {
      await sync(_trial());
      expect(reminder.calls, ['schedule ${DateTime(2026, 12, 12, 21)}']);
    });

    test('a trial of two days gets none: its moment is its start', () async {
      await sync(_trial(end: _now.add(const Duration(days: 2))));
      expect(reminder.calls, isEmpty);
    });

    test('takes it away once the trial will not renew, converted or '
        'ended', () async {
      await sync(_trial(willRenew: false));
      await sync(Entitlement(isActive: true, willRenew: true, expiresAt: _end));
      await sync(const Entitlement.none());
      expect(reminder.calls, ['cancel', 'cancel', 'cancel']);
    });

    test('leaves one already due alone, so a shown one stays', () async {
      await sync(_trial(end: DateTime(2026, 12, 9, 9)));
      expect(reminder.calls, isEmpty);
    });

    test('runs its calls one after another', () async {
      reminder.hold = Completer();
      final first = sync(_trial());
      final second = sync(_trial(willRenew: false));
      await pumpEventQueue();
      expect(reminder.calls, hasLength(1));
      reminder.hold!.complete();
      await Future.wait([first, second]);
      expect(reminder.calls.last, 'cancel');
    });
  });

  test("a lapsed subscriber's free win-back month is reminded of a day "
      'before it ends, as a trial is', () async {
    var now = DateTime(2026, 12, 12, 21);
    final store = FakePurchasesRepository(
      plans: fakePlans,
      purchaseDelay: Duration.zero,
      clock: () => now,
    );
    await store.configure();
    await store.identify('u1');
    await store.purchase(fakePlans.first);
    now = DateTime(2026, 12, 30, 21);
    store.lapse();
    final yearly = (await store.offering()).valueOrNull!.plans.first;
    expect(yearly.winBack, isNotNull);
    final free = (await store.purchase(yearly)).valueOrNull!;
    expect(free.expiresAt, DateTime(2027, 1, 30, 21));

    final reminder = _FakeReminder();
    await SyncTrialReminder(reminder, now: () => now)(free);
    expect(reminder.calls, ['schedule ${DateTime(2027, 1, 28, 21)}']);
  });

  group('DeviceTrialReminderRepository', () {
    late _MockNotifications notifications;
    late DeviceTrialReminderRepository repository;

    setUp(() {
      notifications = _MockNotifications();
      repository = DeviceTrialReminderRepository(Future.value(notifications));
    });

    test('schedules its own id on its own channel, in words that fit a '
        "trial and a win-back's free month alike", () async {
      when(
        () => notifications.scheduleAt(
          any(),
          any(),
          title: any(named: 'title'),
          body: any(named: 'body'),
          payload: any(named: 'payload'),
          channel: any(named: 'channel'),
        ),
      ).thenAnswer((_) async => const Ok(null));
      final at = DateTime(2026, 12, 13, 21);
      expect(await repository.schedule(at), isA<Ok<void>>());
      verify(
        () => notifications.scheduleAt(
          DeviceTrialReminderRepository.id,
          at,
          title: 'Your free period ends in two days',
          body: 'Nothing is charged if you cancel today.',
          payload: 'trial',
          channel: any(
            named: 'channel',
            that: isA<NotificationChannel>()
                .having((c) => c.id, 'id', 'trial')
                .having((c) => c.name, 'name', 'Free period reminder'),
          ),
        ),
      ).called(1);
    });

    test('cancels its own id', () async {
      when(() => notifications.cancel(any()))
          .thenAnswer((_) async => const Ok(null));
      await repository.cancel();
      verify(() => notifications.cancel(DeviceTrialReminderRepository.id))
          .called(1);
    });
  });

  test(
    'the follower syncs each known entitlement, none for inactive',
    () async {
      final entitlement = _MockEntitlementCubit();
      final sync = _MockSync();
      when(() => sync(any())).thenAnswer((_) async => const Ok(null));
      whenListen(
        entitlement,
        Stream.fromIterable([
          const EntitlementUnknown(),
          EntitlementActive(_trial()),
          const EntitlementInactive(),
        ]),
        initialState: const EntitlementUnknown(),
      );
      final follower = TrialReminderFollower(entitlement, sync)..start();
      await pumpEventQueue();
      verifyInOrder([
        () => sync(_trial()),
        () => sync(const Entitlement.none()),
      ]);
      verifyNoMoreInteractions(sync);
      await follower.stop();
    },
  );
}
