import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

/// The store's offering with Yearly before Monthly, as the paywall shows
/// them whatever order the store gives (GoodNight Studio › PlanOption):
/// the paywall picks the first.
class GetPaywallOffering extends GetOffering {
  const GetPaywallOffering(super.repository);

  static const _order = [
    PlanPeriod.yearly,
    PlanPeriod.monthly,
    PlanPeriod.lifetime,
  ];

  @override
  Future<Result<Offering>> call([NoParams params = const NoParams()]) async =>
      (await super.call(params)).map(
        (offering) => Offering(
          [...offering.plans]..sort(
            (a, b) => _order.indexOf(a.period) - _order.indexOf(b.period),
          ),
          metadata: offering.metadata,
          id: offering.id,
        ),
      );
}

/// The day a [trial] started on [start] is charged, counting [start] as
/// day 0: 7 for a week. Months and years count their calendar days.
int trialChargeDay(OfferPeriod trial, DateTime start) {
  final from = DateTime.utc(start.year, start.month, start.day);
  final to = switch (trial.unit) {
    PeriodUnit.day => from.add(Duration(days: trial.count)),
    PeriodUnit.week => from.add(Duration(days: 7 * trial.count)),
    PeriodUnit.month => DateTime.utc(
      from.year,
      from.month + trial.count,
      from.day,
    ),
    PeriodUnit.year => DateTime.utc(
      from.year + trial.count,
      from.month,
      from.day,
    ),
  };
  return to.difference(from).inDays;
}
