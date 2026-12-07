import 'package:forge_purchases/forge_purchases.dart';

import '../../../core/widgets/gn_time_format.dart';
import 'paywall_text.dart';

/// Settings' Subscription row for an active [entitlement] (GoodNight
/// Studio › Settings, P2 A): the plan by name when the store's [plan] is
/// known, and its status: the trial's end and the price after it, the
/// renewal and its price, or the end of one that will not renew. Dates
/// carry their year only when it is not [now]'s.
({String title, String? line}) subscriptionRow(
  Entitlement entitlement,
  Plan? plan, {
  required DateTime now,
}) {
  final end = entitlement.expiresAt?.toLocal();
  final date = switch (end) {
    null => null,
    _ when end.year == now.year => gnFormatShortDate(end),
    _ => '${gnFormatShortDate(end)} ${end.year}',
  };
  final price = plan == null ? null : perPeriod(plan);
  return (
    title: plan == null ? 'GoodNight' : 'GoodNight ${planName(plan)}',
    line: switch ((date, entitlement.willRenew, entitlement.isInTrial)) {
      (null, _, _) => null,
      (final date?, false, _) => 'Ends $date',
      (final date?, true, true) =>
        price == null ? 'Trial until $date' : 'Trial until $date, then $price',
      (final date?, true, false) =>
        price == null ? 'Renews $date' : 'Renews $date at $price',
    },
  );
}

/// Under the row while the store cannot charge the renewal.
const billingIssueLine =
    "Your store couldn't take the last payment. Update it in Manage "
    'subscription.';
