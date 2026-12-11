import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/domain/paywall_variant.dart';
import 'package:good_night/features/subscription/domain/subscription_events.dart';
import 'package:good_night/features/subscription/presentation/app_paywall_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetOffering extends Mock implements GetOffering {}

class _MockPurchasePlan extends Mock implements PurchasePlan {}

class _MockRestore extends Mock implements RestorePurchases {}

class _MockTrack extends Mock implements TrackPaywallImpression {}

class _MockEvents extends Mock implements SubscriptionEvents {}

const _yearly = Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$39.99',
  priceAmount: 39.99,
  currencyCode: 'USD',
);

const _shield = Offering([_yearly], metadata: {'paywall': 'shield'});

void main() {
  late _MockGetOffering getOffering;
  late _MockTrack track;
  late _MockPurchasePlan purchasePlan;
  late _MockEvents events;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(PaywallContext.ended);
    registerFallbackValue(PaywallVariant.timeline);
    registerFallbackValue(PlanPeriod.yearly);
    registerFallbackValue(_yearly);
  });

  setUp(() {
    getOffering = _MockGetOffering();
    track = _MockTrack();
    purchasePlan = _MockPurchasePlan();
    events = _MockEvents();
    when(() => track(any())).thenAnswer((_) async => const Ok(null));
    when(() => events.paywallView(any(), any())).thenAnswer((_) async {});
    when(() => events.paywallPurchase(any(), any())).thenAnswer((_) async {});
  });

  AppPaywallCubit build([PaywallContext context = PaywallContext.ended]) =>
      AppPaywallCubit(
        getOffering: getOffering,
        purchasePlan: purchasePlan,
        restorePurchases: _MockRestore(),
        trackImpression: track,
        events: events,
        context: context,
      );

  for (final context in PaywallContext.values) {
    blocTest<AppPaywallCubit, PaywallState>(
      'a failed load logs paywall_view once, with its context '
      '(${context.name}) and no variant, also when it fails again',
      setUp: () =>
          when(() => getOffering(any()))
              .thenAnswer((_) async => const Err(NetworkFailure())),
      build: () => build(context),
      act: (cubit) async {
        await cubit.load();
        await cubit.load();
      },
      verify: (_) => verify(() => events.paywallView(context, null)).called(1),
    );
  }

  test('each paywall shown logs its view with the variant shown', () async {
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    for (var i = 0; i < 2; i++) {
      final cubit = build(PaywallContext.onboarding);
      await cubit.load();
      await cubit.load();
      await cubit.close();
    }
    verify(
      () =>
          events.paywallView(PaywallContext.onboarding, PaywallVariant.shield),
    ).called(2);
  });

  test('plans shown after a failed load log the view of their variant too, '
      'the timeline when the offering names none', () async {
    when(() => getOffering(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    final cubit = build();
    await cubit.load();
    when(() => getOffering(any()))
        .thenAnswer((_) async => const Ok(Offering([_yearly])));
    await cubit.load();
    verifyInOrder([
      () => events.paywallView(PaywallContext.ended, null),
      () => events.paywallView(PaywallContext.ended, PaywallVariant.timeline),
    ]);
    await cubit.close();
  });

  test('a purchase logs paywall_purchase with the variant and the plan; '
      'a cancelled one logs nothing', () async {
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    when(() => purchasePlan(any())).thenAnswer(
      (_) async => const Err(PurchaseFailure(PurchaseFailureReason.cancelled)),
    );
    final cubit = build();
    await cubit.load();
    await cubit.purchase();
    verifyNever(() => events.paywallPurchase(any(), any()));
    when(() => purchasePlan(any()))
        .thenAnswer((_) async => const Ok(Entitlement(isActive: true)));
    await cubit.purchase();
    verify(
      () => events.paywallPurchase(PaywallVariant.shield, PlanPeriod.yearly),
    ).called(1);
    await cubit.close();
  });

  blocTest<AppPaywallCubit, PaywallState>(
    'tells the store once that the plans showed',
    setUp: () =>
        when(() => getOffering(any()))
            .thenAnswer((_) async => const Ok(Offering([_yearly]))),
    build: build,
    act: (cubit) async {
      await cubit.load();
      await cubit.load();
    },
    verify: (_) => verify(() => track(any())).called(1),
  );

  blocTest<AppPaywallCubit, PaywallState>(
    'tells nothing while the plans could not be loaded, then once they show',
    setUp: () =>
        when(() => getOffering(any()))
            .thenAnswer((_) async => const Err(NetworkFailure())),
    build: build,
    act: (cubit) async {
      await cubit.load();
      verifyNever(() => track(any()));
      when(() => getOffering(any()))
          .thenAnswer((_) async => const Ok(Offering([_yearly])));
      await cubit.load();
    },
    verify: (_) => verify(() => track(any())).called(1),
  );

  blocTest<AppPaywallCubit, PaywallState>(
    'a failed impression leaves the paywall as it is',
    setUp: () {
      when(() => getOffering(any()))
          .thenAnswer((_) async => const Ok(Offering([_yearly])));
      when(() => track(any()))
          .thenAnswer((_) async => const Err(NetworkFailure()));
    },
    build: build,
    act: (cubit) => cubit.load(),
    expect: () => [
      const PaywallState(),
      const PaywallState(
        status: PaywallStatus.ready,
        plans: [_yearly],
        selected: _yearly,
      ),
    ],
  );
}
