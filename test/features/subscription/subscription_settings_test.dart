import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/subscription/data/store_subscription_management.dart';
import 'package:good_night/features/subscription/domain/subscription_usecases.dart';
import 'package:good_night/features/subscription/presentation/subscription_settings_cubit.dart';
import 'package:good_night/features/subscription/presentation/subscription_status_text.dart';
import 'package:mocktail/mocktail.dart';

class _MockPurchases extends Mock implements PurchasesRepository {}

class _MockGetOffering extends Mock implements GetPaywallOffering {}

class _MockManage extends Mock implements ManageSubscription {}

const _yearly = Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$39.99',
  priceAmount: 39.99,
  currencyCode: 'USD',
);

final _now = DateTime(2026, 12, 7, 21);

void main() {
  group('the Subscription row', () {
    ({String title, String? line}) row(Entitlement e, [Plan? plan]) =>
        subscriptionRow(e, plan, currentLocalizations(), now: _now);

    test('a renewing trial or win-back free month: its end and the price '
        'after it, named alike as the store does not tell them apart', () {
      final e = Entitlement(
        isActive: true,
        isInTrial: true,
        willRenew: true,
        expiresAt: DateTime(2026, 12, 14, 21),
      );
      expect(row(e, _yearly), (
        title: 'GoodNight Yearly',
        line: r'Free until 14 Dec, then $39.99/year',
      ));
      expect(row(e), (title: 'GoodNight', line: 'Free until 14 Dec'));
    });

    test('a renewal in another year carries the year', () {
      final e = Entitlement(
        isActive: true,
        willRenew: true,
        expiresAt: DateTime(2027, 12, 14, 21),
      );
      expect(row(e, _yearly).line, r'Renews 14 Dec 2027 at $39.99/year');
      expect(row(e).line, 'Renews 14 Dec 2027');
    });

    test('one that will not renew ends, trial or not', () {
      for (final trial in [true, false]) {
        final e = Entitlement(
          isActive: true,
          isInTrial: trial,
          expiresAt: DateTime(2027, 1, 14, 12),
        );
        expect(row(e, _yearly).line, 'Ends 14 Jan 2027');
      }
    });

    test('nothing to say without an end', () {
      expect(row(const Entitlement(isActive: true)).line, isNull);
    });
  });

  group('StoreSubscriptionManagement', () {
    late _MockPurchases purchases;
    late List<Uri> opened;
    var opens = true;

    StoreSubscriptionManagement management() => StoreSubscriptionManagement(
      purchases,
      openUrl: (url) async {
        opened.add(url);
        return opens;
      },
    );

    final page = Uri.parse('https://apps.apple.com/account/subscriptions');

    setUp(() {
      purchases = _MockPurchases();
      opened = [];
      opens = true;
      when(() => purchases.managementUrl()).thenAnswer((_) async => Ok(page));
    });

    test('the Customer Center where it shows', () async {
      when(() => purchases.presentCustomerCenter())
          .thenAnswer((_) async => const Ok(true));
      expect(await management().open(), isA<Ok<void>>());
      expect(opened, isEmpty);
    });

    test("else the platform's page", () async {
      when(() => purchases.presentCustomerCenter())
          .thenAnswer((_) async => const Ok(false));
      expect(await management().open(), isA<Ok<void>>());
      expect(opened, [page]);
    });

    test('fails when the page does not open or has no address', () async {
      when(() => purchases.presentCustomerCenter())
          .thenAnswer((_) async => const Err(UnknownFailure('x')));
      opens = false;
      expect(await management().open(), isA<Err<void>>());
      when(() => purchases.managementUrl())
          .thenAnswer((_) async => const Err(NetworkFailure()));
      expect(await management().open(), isA<Err<void>>());
    });
  });

  group('SubscriptionSettingsCubit', () {
    late _MockGetOffering getOffering;
    late _MockManage manage;

    setUp(() {
      getOffering = _MockGetOffering();
      manage = _MockManage();
    });

    blocTest<SubscriptionSettingsCubit, SubscriptionSettingsState>(
      'loads the plans to name the subscribed one',
      setUp: () =>
          when(() => getOffering())
              .thenAnswer((_) async => const Ok(Offering([_yearly]))),
      build: () => SubscriptionSettingsCubit(getOffering, manage),
      act: (cubit) => cubit.load(),
      expect: () => const [
        SubscriptionSettingsState(plans: [_yearly]),
      ],
      verify: (cubit) => expect(cubit.state.planOf('y'), _yearly),
    );

    blocTest<SubscriptionSettingsCubit, SubscriptionSettingsState>(
      'without the store it names no plan',
      setUp: () =>
          when(() => getOffering())
              .thenAnswer((_) async => const Err(NetworkFailure())),
      build: () => SubscriptionSettingsCubit(getOffering, manage),
      act: (cubit) => cubit.load(),
      expect: () => const <SubscriptionSettingsState>[],
    );

    blocTest<SubscriptionSettingsCubit, SubscriptionSettingsState>(
      'each failed Manage says so; an opened one says nothing',
      setUp: () {
        var calls = 0;
        when(() => manage()).thenAnswer(
          (_) async =>
              calls++ == 1 ? const Ok(null) : const Err(UnknownFailure('x')),
        );
      },
      build: () => SubscriptionSettingsCubit(getOffering, manage),
      act: (cubit) async {
        await cubit.manage();
        await cubit.manage();
        await cubit.manage();
      },
      expect: () => const [
        SubscriptionSettingsState(manageFailed: 1),
        SubscriptionSettingsState(manageFailed: 2),
      ],
    );
  });
}
