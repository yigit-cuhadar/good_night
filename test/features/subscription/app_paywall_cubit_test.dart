import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/presentation/app_paywall_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetOffering extends Mock implements GetOffering {}

class _MockPurchasePlan extends Mock implements PurchasePlan {}

class _MockRestore extends Mock implements RestorePurchases {}

class _MockTrack extends Mock implements TrackPaywallImpression {}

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

  setUpAll(() => registerFallbackValue(const NoParams()));

  setUp(() {
    getOffering = _MockGetOffering();
    track = _MockTrack();
    when(() => track(any())).thenAnswer((_) async => const Ok(null));
  });

  AppPaywallCubit build() => AppPaywallCubit(
    getOffering: getOffering,
    purchasePlan: _MockPurchasePlan(),
    restorePurchases: _MockRestore(),
    trackImpression: track,
  );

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
