import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/features/subscription/domain/paywall_variant.dart';
import 'package:good_night/features/subscription/domain/subscription_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements PurchasesRepository {}

const _monthly = Plan(
  id: 'm',
  period: PlanPeriod.monthly,
  price: r'$9.99',
  priceAmount: 9.99,
  currencyCode: 'USD',
);
const _yearly = Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$49.99',
  priceAmount: 49.99,
  currencyCode: 'USD',
);

void main() {
  group('the paywall variant', () {
    test('is the one the metadata names', () {
      expect(paywallVariantOf({'paywall': 'shield'}), PaywallVariant.shield);
      expect(
        paywallVariantOf({'paywall': 'timeline'}),
        PaywallVariant.timeline,
      );
    });

    test('is the timeline when the metadata names none or one unknown', () {
      expect(paywallVariantOf({}), PaywallVariant.timeline);
      expect(paywallVariantOf({'paywall': 'cards'}), PaywallVariant.timeline);
      expect(paywallVariantOf({'paywall': 3}), PaywallVariant.timeline);
    });
  });

  group('GetPaywallOffering', () {
    late _MockRepository repository;

    setUp(() => repository = _MockRepository());

    test('puts Yearly first, keeping the metadata and id', () async {
      when(repository.offering).thenAnswer(
        (_) async => const Ok(
          Offering(
            [_monthly, _yearly],
            metadata: {'paywall': 'shield'},
            id: 'b',
          ),
        ),
      );
      final offering = (await GetPaywallOffering(repository)()).valueOrNull!;
      expect(offering.plans, [_yearly, _monthly]);
      expect(offering.metadata, {'paywall': 'shield'});
      expect(offering.id, 'b');
    });

    test("keeps only the yearly plan's free win-back offer", () async {
      const month = OfferPeriod(1, PeriodUnit.month);
      const free = WinBackOffer.free('wb_year', month);
      const discount = WinBackOffer.discount(
        'wb_discount',
        IntroOffer(price: r'$0.99', period: month, cycles: 1),
      );
      Plan plan(PlanPeriod period, WinBackOffer offer) => Plan(
        id: period.name,
        period: period,
        price: r'$9.99',
        priceAmount: 9.99,
        currencyCode: 'USD',
        winBack: offer,
      );
      when(repository.offering).thenAnswer(
        (_) async => Ok(
          Offering([
            plan(PlanPeriod.monthly, const WinBackOffer.free('wb_m', month)),
            plan(PlanPeriod.yearly, free),
          ]),
        ),
      );
      var plans = (await GetPaywallOffering(repository)()).valueOrNull!.plans;
      expect(plans.map((p) => p.winBack), [free, null]);
      expect(plans.last.id, 'monthly');

      when(repository.offering).thenAnswer(
        (_) async => Ok(Offering([plan(PlanPeriod.yearly, discount)])),
      );
      plans = (await GetPaywallOffering(repository)()).valueOrNull!.plans;
      expect(plans.single.winBack, isNull);
      expect(plans.single.price, r'$9.99');
    });

    test('passes a failure on', () async {
      when(repository.offering)
          .thenAnswer((_) async => const Err(NetworkFailure()));
      expect(
        (await GetPaywallOffering(repository)()).failureOrNull,
        const NetworkFailure(),
      );
    });
  });

  group('the trial is charged', () {
    final start = DateTime(2026, 12, 7, 21, 10);

    test('on day 7 of a 7-day or one-week trial', () {
      expect(trialChargeDay(const OfferPeriod(7, PeriodUnit.day), start), 7);
      expect(trialChargeDay(const OfferPeriod(1, PeriodUnit.week), start), 7);
    });

    test("on the calendar's day for a month or a year", () {
      expect(trialChargeDay(const OfferPeriod(1, PeriodUnit.month), start), 31);
      expect(
        trialChargeDay(
          const OfferPeriod(1, PeriodUnit.month),
          DateTime(2027, 2, 3),
        ),
        28,
      );
      expect(trialChargeDay(const OfferPeriod(1, PeriodUnit.year), start), 365);
    });
  });
}
