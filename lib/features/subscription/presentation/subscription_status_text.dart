import 'package:forge_purchases/forge_purchases.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/gn_time_format.dart';
import 'paywall_text.dart';

/// Settings' Subscription row for an active [entitlement] (GoodNight
/// Studio › Settings, P2 A): the plan by name when the store's [plan] is
/// known, and its status: the end of its free time and the price after
/// it, the renewal and its price, or the end of one that will not renew.
/// Dates carry their year only when it is not [now]'s. The words are
/// [l10n]'s.
({String title, String? line}) subscriptionRow(
  Entitlement entitlement,
  Plan? plan,
  AppLocalizations l10n, {
  required DateTime now,
}) {
  final end = entitlement.expiresAt?.toLocal();
  final date = switch (end) {
    null => null,
    _ when end.year == now.year => gnFormatShortDate(end),
    _ => gnFormatShortDateWithYear(end),
  };
  final price = plan == null ? null : perPeriod(plan, l10n);
  return (
    // The app's name is not translated.
    title: plan == null
        ? 'GoodNight'
        : l10n.subscriptionRowTitle(planName(plan, l10n)),
    line: switch ((date, entitlement.willRenew, entitlement.isInTrial)) {
      (null, _, _) => null,
      (final date?, false, _) => l10n.subscriptionEnds(date),
      (final date?, true, true) =>
        price == null
            ? l10n.subscriptionFreeUntil(date)
            : l10n.subscriptionFreeUntilThen(date, price),
      (final date?, true, false) =>
        price == null
            ? l10n.subscriptionRenews(date)
            : l10n.subscriptionRenewsAt(date, price),
    },
  );
}
