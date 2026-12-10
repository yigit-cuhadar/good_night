import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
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
  price: r'$49.99',
  priceAmount: 49.99,
  currencyCode: 'USD',
);

void main() {
  late _MockGetOffering getOffering;
  late _MockTrack track;
  late _MockEvents events;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(PaywallContext.ended);
  });

  setUp(() {
    getOffering = _MockGetOffering();
    track = _MockTrack();
    events = _MockEvents();
    when(() => track(any())).thenAnswer((_) async => const Ok(null));
    when(() => events.paywallView(any())).thenAnswer((_) async {});
  });

  AppPaywallCubit build([PaywallContext context = PaywallContext.ended]) =>
      AppPaywallCubit(
        getOffering: getOffering,
        purchasePlan: _MockPurchasePlan(),
        restorePurchases: _MockRestore(),
        trackImpression: track,
        events: events,
        context: context,
      );

  for (final context in PaywallContext.values) {
    blocTest<AppPaywallCubit, PaywallState>(
      'logs paywall_view once, with its context (${context.name}), also '
      'when the plans are loaded again',
      setUp: () =>
          when(() => getOffering(any()))
              .thenAnswer((_) async => const Err(NetworkFailure())),
      build: () => build(context),
      act: (cubit) async {
        await cubit.load();
        await cubit.load();
      },
      verify: (_) => verify(() => events.paywallView(context)).called(1),
    );
  }

  test('each paywall shown logs its view', () async {
    when(() => getOffering(any()))
        .thenAnswer((_) async => const Ok(Offering([_yearly])));
    for (var i = 0; i < 2; i++) {
      final cubit = build(PaywallContext.onboarding);
      await cubit.load();
      await cubit.close();
    }
    verify(() => events.paywallView(PaywallContext.onboarding)).called(2);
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
