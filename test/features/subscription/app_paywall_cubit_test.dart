import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/subscription/domain/subscription_events.dart';
import 'package:good_night/features/subscription/presentation/app_paywall_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../analytics/recording_telemetry.dart';

class _MockGetOffering extends Mock implements GetOffering {}

class _MockPurchasePlan extends Mock implements PurchasePlan {}

class _MockRestore extends Mock implements RestorePurchases {}

class _MockTrack extends Mock implements TrackPaywallImpression {}

const _yearly = Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$39.99',
  priceAmount: 39.99,
  currencyCode: 'USD',
  trial: OfferPeriod(3, PeriodUnit.day),
);

const _shield = Offering([_yearly], metadata: {'paywall': 'shield'});

void main() {
  late _MockGetOffering getOffering;
  late _MockTrack track;
  late _MockPurchasePlan purchasePlan;
  late _MockRestore restore;
  late RecordingTelemetry telemetry;
  late bool entitled;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(_yearly);
  });

  setUp(() {
    getOffering = _MockGetOffering();
    track = _MockTrack();
    purchasePlan = _MockPurchasePlan();
    restore = _MockRestore();
    telemetry = RecordingTelemetry();
    entitled = false;
    when(() => track(any())).thenAnswer((_) async => const Ok(null));
  });

  AppPaywallCubit build([PaywallContext context = PaywallContext.ended]) =>
      AppPaywallCubit(
        getOffering: getOffering,
        purchasePlan: purchasePlan,
        restorePurchases: restore,
        isEntitled: () => entitled,
        trackImpression: track,
        events: Analytics(telemetry),
        context: context,
      );

  for (final context in PaywallContext.values) {
    blocTest<AppPaywallCubit, PaywallState>(
      'a failed load logs paywall_load_fail once, with its context '
      '(${context.name}), also when it fails again; no view',
      setUp: () =>
          when(() => getOffering(any()))
              .thenAnswer((_) async => const Err(NetworkFailure())),
      build: () => build(context),
      act: (cubit) async {
        await cubit.load();
        await cubit.load();
      },
      verify: (_) {
        expect(telemetry.of('paywall_load_fail'), [
          {'context': context.name},
        ]);
        expect(telemetry.of('paywall_view'), isEmpty);
      },
    );
  }

  test('each paywall shown logs its view once, with the variant and the '
      "selected plan's offer, and sets paywall_arm", () async {
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    for (var i = 0; i < 2; i++) {
      final cubit = build(PaywallContext.onboarding)..plansShown();
      await cubit.load();
      await cubit.load();
      cubit.plansShown();
      await cubit.close();
    }
    expect(telemetry.of('paywall_view'), [
      for (var i = 0; i < 2; i++)
        {'context': 'onboarding', 'paywall': 'shield', 'offer': 'trial'},
    ]);
    expect(telemetry.properties['paywall_arm'], 'shield');
  });

  test('loaded plans log no view until they show, as the trial step may '
      'come first', () async {
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    final cubit = build(PaywallContext.onboarding);
    await cubit.load();
    expect(telemetry.of('paywall_view'), isEmpty);
    verifyNever(() => track(any()));
    cubit.plansShown();
    await pumpEventQueue();
    expect(telemetry.of('paywall_view'), hasLength(1));
    verify(() => track(any())).called(1);
    await cubit.close();
  });

  test('no view to a user already entitled', () async {
    entitled = true;
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    final cubit = build();
    await cubit.load();
    cubit.plansShown();
    expect(telemetry.of('paywall_view'), isEmpty);
    verifyNever(() => track(any()));
    await cubit.close();
  });

  test('plans shown after a failed load log their view, the timeline when '
      'the offering names none', () async {
    when(() => getOffering(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    final cubit = build();
    await cubit.load();
    when(() => getOffering(any()))
        .thenAnswer((_) async => const Ok(Offering([_yearly])));
    await cubit.load();
    cubit.plansShown();
    expect(telemetry.of('paywall_load_fail'), hasLength(1));
    expect(telemetry.of('paywall_view'), [
      {'context': 'ended', 'paywall': 'timeline', 'offer': 'trial'},
    ]);
    await cubit.close();
  });

  test('a cancelled purchase logs paywall_purchase_fail with its reason; '
      'a purchase paywall_purchase', () async {
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    when(() => purchasePlan(any())).thenAnswer(
      (_) async => const Err(PurchaseFailure(PurchaseFailureReason.cancelled)),
    );
    final cubit = build();
    await cubit.load();
    await cubit.purchase();
    when(() => purchasePlan(any()))
        .thenAnswer((_) async => const Ok(Entitlement(isActive: true)));
    await cubit.purchase();
    const plan = {
      'paywall': 'shield',
      'plan': 'yearly',
      'context': 'ended',
      'offer': 'trial',
    };
    expect(telemetry.of('paywall_purchase_fail'), [
      {'reason': 'cancelled', ...plan},
    ]);
    expect(telemetry.of('paywall_purchase'), [plan]);
    await cubit.close();
  });

  test('restores log their result', () async {
    when(() => getOffering(any())).thenAnswer((_) async => const Ok(_shield));
    final cubit = build();
    await cubit.load();
    when(() => restore(any()))
        .thenAnswer((_) async => const Ok(Entitlement(isActive: false)));
    await cubit.restore();
    when(() => restore(any()))
        .thenAnswer((_) async => const Err(NetworkFailure()));
    await cubit.restore();
    when(() => restore(any()))
        .thenAnswer((_) async => const Ok(Entitlement(isActive: true)));
    await cubit.restore();
    expect(telemetry.of('paywall_restore'), [
      {'result': 'nothing', 'context': 'ended'},
      {'result': 'failed', 'context': 'ended'},
      {'result': 'restored', 'context': 'ended'},
    ]);
    await cubit.close();
  });

  blocTest<AppPaywallCubit, PaywallState>(
    'tells the store once that the plans showed',
    setUp: () =>
        when(() => getOffering(any()))
            .thenAnswer((_) async => const Ok(Offering([_yearly]))),
    build: build,
    act: (cubit) async {
      cubit.plansShown();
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
      cubit.plansShown();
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
    act: (cubit) => (cubit..plansShown()).load(),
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
