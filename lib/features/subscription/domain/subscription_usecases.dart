import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';

import 'subscription_repositories.dart';

/// The store's offering with Yearly before Monthly, as the paywall shows
/// them whatever order the store gives (GoodNight Studio › PlanOption):
/// the paywall picks the first. A win-back offer is kept only where it is
/// the yearly plan's free one (owner, 2026-12-11); any other is left out,
/// so that plan is bought and shown at its price.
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
          [for (final plan in offering.plans) _withWinBackKept(plan)]..sort(
            (a, b) => _order.indexOf(a.period) - _order.indexOf(b.period),
          ),
          metadata: offering.metadata,
          id: offering.id,
        ),
      );

  static Plan _withWinBackKept(Plan plan) =>
      plan.winBack == null ||
          plan.period == PlanPeriod.yearly && plan.winBack!.free != null
      ? plan
      : Plan(
          id: plan.id,
          period: plan.period,
          price: plan.price,
          priceAmount: plan.priceAmount,
          currencyCode: plan.currencyCode,
          trial: plan.trial,
          intro: plan.intro,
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

/// How long before a free period ends its reminder comes (owner,
/// 2026-12-20): a week's trial reminds on day 5, the sixth night of
/// onboarding's trial step, tonight being the first.
const trialReminderLead = Duration(days: 2);

/// When the reminder of a free period ending at [end] comes.
DateTime trialReminderAt(DateTime end) => end.subtract(trialReminderLead);

/// The day, counting [start] as day 0, the reminder of a [trial] started on
/// [start] comes ([trialReminderAt]); null when that is not after the
/// start day, a trial of two days or less, which gets no reminder, so no
/// screen promises one.
int? trialReminderDay(OfferPeriod trial, DateTime start) {
  final day = trialChargeDay(trial, start) - trialReminderLead.inDays;
  return day >= 1 ? day : null;
}

/// Keeps the trial reminder matching [Entitlement]: set
/// [trialReminderLead] before the end of a trial that will renew, taken away once it will not (the
/// trial converted, was cancelled or ended). Once that day has come, a
/// reminder already shown stays.
///
/// Calls run one after another, so an older entitlement never lands after
/// a newer one: register one instance.
class SyncTrialReminder implements UseCase<void, Entitlement> {
  SyncTrialReminder(this._reminder, {this._now = DateTime.now});

  final TrialReminderRepository _reminder;
  final DateTime Function() _now;
  Future<Result<void>> _queue = Future.value(const Ok(null));

  @override
  Future<Result<void>> call(Entitlement params) =>
      _queue = _queue.then((_) => _sync(params));

  Future<Result<void>> _sync(Entitlement entitlement) async {
    final end = entitlement.expiresAt;
    final renewingTrial =
        entitlement.isActive && entitlement.isInTrial && entitlement.willRenew;
    if (!renewingTrial || end == null) return _reminder.cancel();
    final at = trialReminderAt(end);
    if (!at.isAfter(_now())) return const Ok(null);
    return _reminder.schedule(at);
  }
}

class ManageSubscription implements UseCase<void, NoParams> {
  const ManageSubscription(this._management);
  final SubscriptionManagementRepository _management;

  @override
  Future<Result<void>> call([NoParams params = const NoParams()]) =>
      _management.open();
}
