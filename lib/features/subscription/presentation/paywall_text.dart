import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/subscription_usecases.dart';

String planName(Plan plan, AppLocalizations l10n) => switch (plan.period) {
  PlanPeriod.monthly => l10n.subscriptionPlanMonthly,
  PlanPeriod.yearly => l10n.subscriptionPlanYearly,
  PlanPeriod.lifetime => l10n.subscriptionPlanLifetime,
};

/// `$39.99/year`.
String perPeriod(Plan plan, AppLocalizations l10n) => switch (plan.period) {
  PlanPeriod.monthly => l10n.subscriptionPerMonth(plan.price),
  PlanPeriod.yearly => l10n.subscriptionPerYear(plan.price),
  PlanPeriod.lifetime => plan.price,
};

/// Text with one bold run: [before], [bold], [after].
typedef BoldText = ({String before, String bold, String after});

/// The sentence [sentence] makes with [bold] in its place, split around it.
BoldText _boldIn(String Function(String bold) sentence, String bold) {
  const marker = '\u0000';
  final [before, after] = sentence(marker).split(marker);
  return (before: before, bold: bold, after: after);
}

/// A node of the trial timeline, without its icon: [kind] picks that.
typedef TimelineNode = ({TimelineKind kind, String title, String line});

enum TimelineKind { today, reminder, charge }

/// The paywall's words for the [plans] with [selected] picked, as the
/// studio writes them (GoodNight Studio › Paywall · timeline and shield).
/// Prices are the store's; the monthly equivalent and the trial's zero are
/// formatted for [locale] in the plan's currency. Days count from [today].
/// The words are [l10n]'s.
class PaywallText {
  PaywallText({
    required this.l10n,
    required this.plans,
    required this.selected,
    required String locale,
    required DateTime today,
    required this.reminds,
  }) : _locale = Intl.verifiedLocale(
         locale,
         NumberFormat.localeExists,
         onFailure: (_) => 'en',
       )!,
       _chargeDay = switch (selected.trial) {
         null => null,
         final trial => trialChargeDay(trial, today),
       };

  final AppLocalizations l10n;
  final List<Plan> plans;
  final Plan selected;

  /// Whether the trial reminder can show: notifications are allowed (P1 A).
  /// Otherwise the words send the user to Settings for the date.
  final bool reminds;
  final String _locale;

  /// The day the selected plan's trial is charged; null without a trial.
  final int? _chargeDay;

  String get title => selected.trial == null
      ? l10n.subscriptionTitle
      : l10n.subscriptionTitleTrial;

  /// "Try for" the zero price in the plan's currency, or Subscribe.
  String get action => selected.trial == null
      ? l10n.subscriptionSubscribe
      : l10n.subscriptionTryFor(_money(selected, 0, digits: 0));

  /// Under the button: what is billed and how it renews, the billed amount
  /// bold, the page's most prominent price (App Review 3.1.2).
  BoldText get terms {
    final monthly = selected.period == PlanPeriod.monthly;
    return _boldIn(switch (selected.trial) {
      null when monthly => l10n.subscriptionTermsMonthly,
      null => l10n.subscriptionTermsYearly,
      final trial when monthly => (price) => l10n.subscriptionTermsTrialMonthly(
        _length(trial),
        price,
      ),
      final trial => (price) => l10n.subscriptionTermsTrialYearly(
        _length(trial),
        price,
      ),
    }, perPeriod(selected, l10n));
  }

  /// The plan's chip: its free trial.
  String? planChip(Plan plan) => switch (plan.trial) {
    null => null,
    final trial => l10n.subscriptionTrialChip(_length(trial)),
  };

  /// A plan's price line: Yearly with what it is a month, a plan without a
  /// trial saying so beside one that has.
  String planLine(Plan plan) => [
    perPeriod(plan, l10n),
    if (plan.period == PlanPeriod.yearly)
      l10n.subscriptionPerMonth(_money(plan, plan.priceAmount / 12))
    else if (plan.trial == null && plans.any((p) => p.trial != null))
      l10n.subscriptionNoTrial,
  ].join(' · ');

  /// Paywall A's story of the selected plan: today, the reminder the day
  /// before the charge, the charge; without a trial, today's payment and
  /// the renewal.
  List<TimelineNode> get timeline => switch (_chargeDay) {
    final day? => [
      (
        kind: TimelineKind.today,
        title: l10n.subscriptionToday,
        line: l10n.subscriptionTodayFree,
      ),
      if (day > 1)
        (
          kind: TimelineKind.reminder,
          title: l10n.subscriptionDay(day - 1),
          line: reminds
              ? l10n.subscriptionReminderLine
              : l10n.subscriptionCheckDate,
        ),
      (
        kind: TimelineKind.charge,
        title: l10n.subscriptionDay(day),
        line: l10n.subscriptionChargeLine(perPeriod(selected, l10n)),
      ),
    ],
    null => [
      (
        kind: TimelineKind.today,
        title: l10n.subscriptionToday,
        line: l10n.subscriptionTodayPaid(selected.price),
      ),
      (
        kind: TimelineKind.charge,
        title: _monthly(selected)
            ? l10n.subscriptionEveryMonth
            : l10n.subscriptionEveryYear,
        line: l10n.subscriptionRenewsLine(selected.price),
      ),
    ],
  };

  /// The timeline's underlined sentence.
  String get timelineSentence => switch (_chargeDay) {
    final day? => l10n.subscriptionNothingBefore(day),
    null => l10n.subscriptionCancelInSettings,
  };

  /// Paywall A's note when the picked plan has no trial and another has:
  /// where the free trial is.
  String? get trialElsewhere {
    if (selected.trial != null) return null;
    final other = plans.where((p) => p.trial != null).firstOrNull;
    if (other == null) return null;
    return l10n.subscriptionTrialElsewhere(
      _freeTrial(other.trial!),
      planName(other, l10n),
      planName(selected, l10n),
      selected.price,
    );
  }

  /// Paywall C's shield: its two lines.
  ({String title, String line}) get shield => switch (_chargeDay) {
    final day? => (
      title: l10n.subscriptionShieldTitle,
      line: l10n.subscriptionShieldLine(day),
    ),
    null => (
      title: l10n.subscriptionShieldCancelTitle,
      line: l10n.subscriptionShieldCancelLine,
    ),
  };

  /// Paywall C's line under the shield.
  BoldText get shieldBelow => switch (_chargeDay) {
    final day? => _boldIn(switch ((day > 1, reminds)) {
      (true, true) => (price) => l10n.subscriptionShieldRemind(
        day,
        price,
        day - 1,
      ),
      (true, false) => (price) => l10n.subscriptionShieldCheckDate(day, price),
      (false, _) => (price) => l10n.subscriptionShieldFree(day, price),
    }, perPeriod(selected, l10n)),
    null => _boldIn(
      _monthly(selected)
          ? l10n.subscriptionShieldMonthly
          : l10n.subscriptionShieldYearly,
      selected.price,
    ),
  };

  String _money(Plan plan, double amount, {int? digits}) =>
      NumberFormat.simpleCurrency(
        locale: _locale,
        name: plan.currencyCode,
        decimalDigits: digits,
      ).format(amount);

  static bool _monthly(Plan plan) => plan.period == PlanPeriod.monthly;

  /// `7 days`, `1 month`.
  String _length(OfferPeriod period) => switch (period.unit) {
    PeriodUnit.day => l10n.subscriptionDays(period.count),
    PeriodUnit.week => l10n.subscriptionWeeks(period.count),
    PeriodUnit.month => l10n.subscriptionMonths(period.count),
    PeriodUnit.year => l10n.subscriptionYears(period.count),
  };

  /// `free week`, `free month`, `3-day free trial`.
  String _freeTrial(OfferPeriod period) => switch (period) {
    OfferPeriod(count: 7, unit: PeriodUnit.day) => l10n.subscriptionFreeWeeks(
      1,
    ),
    OfferPeriod(:final count, unit: PeriodUnit.day) =>
      l10n.subscriptionFreeDays(count),
    OfferPeriod(:final count, unit: PeriodUnit.week) =>
      l10n.subscriptionFreeWeeks(count),
    OfferPeriod(:final count, unit: PeriodUnit.month) =>
      l10n.subscriptionFreeMonths(count),
    OfferPeriod(:final count, unit: PeriodUnit.year) =>
      l10n.subscriptionFreeYears(count),
  };
}

/// What a purchase or restore that did not go through says; null for one
/// the user cancelled, which says nothing.
String? paywallOutcomeMessage(
  PaywallOutcome outcome,
  Failure? failure,
  AppLocalizations l10n,
) => switch (outcome) {
  PaywallOutcome.purchased || PaywallOutcome.restored => null,
  PaywallOutcome.cancelled => null,
  PaywallOutcome.nothingToRestore => l10n.subscriptionNothingToRestore,
  PaywallOutcome.notEntitled => l10n.subscriptionNotEntitled,
  PaywallOutcome.pending => l10n.subscriptionPending,
  PaywallOutcome.failed => switch (failure) {
    NetworkFailure() => l10n.subscriptionOffline,
    PurchaseFailure(reason: PurchaseFailureReason.storeUnavailable) =>
      l10n.subscriptionStoreUnavailable,
    PurchaseFailure(reason: PurchaseFailureReason.productNotAvailable) =>
      l10n.subscriptionPlanUnavailable,
    PurchaseFailure(reason: PurchaseFailureReason.alreadyOwned) =>
      l10n.subscriptionAlreadyOwned,
    _ => l10n.subscriptionFailed,
  },
};
