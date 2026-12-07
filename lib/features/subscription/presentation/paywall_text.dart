import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:intl/intl.dart';

import '../domain/subscription_usecases.dart';

String planName(Plan plan) => switch (plan.period) {
  PlanPeriod.monthly => 'Monthly',
  PlanPeriod.yearly => 'Yearly',
  PlanPeriod.lifetime => 'Lifetime',
};

/// `$39.99/year`.
String perPeriod(Plan plan) => switch (plan.period) {
  PlanPeriod.monthly => '${plan.price}/month',
  PlanPeriod.yearly => '${plan.price}/year',
  PlanPeriod.lifetime => plan.price,
};

/// Text with one bold run: [before], [bold], [after].
typedef BoldText = ({String before, String bold, String after});

/// A node of the trial timeline, without its icon: [kind] picks that.
typedef TimelineNode = ({TimelineKind kind, String title, String line});

enum TimelineKind { today, reminder, charge }

/// The paywall's words for the [plans] with [selected] picked, as the
/// studio writes them (GoodNight Studio › Paywall · timeline and shield).
/// Prices are the store's; the monthly equivalent and the trial's zero are
/// formatted for [locale] in the plan's currency. Days count from [today].
class PaywallText {
  PaywallText({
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

  final List<Plan> plans;
  final Plan selected;

  /// Whether the trial reminder can show: notifications are allowed (P1 A).
  /// Otherwise the words send the user to Settings for the date.
  final bool reminds;
  final String _locale;

  /// The day the selected plan's trial is charged; null without a trial.
  final int? _chargeDay;

  String get title =>
      selected.trial == null ? 'Get GoodNight' : 'Try GoodNight free';

  /// "Try for" the zero price in the plan's currency, or Subscribe.
  String get action => selected.trial == null
      ? 'Subscribe'
      : 'Try for ${_money(selected, 0, digits: 0)}';

  /// Under the button: what is billed and how it renews, the billed amount
  /// bold, the page's most prominent price (App Review 3.1.2).
  BoldText get terms {
    final renews = 'Renews ${_adverb(selected)} until cancelled.';
    return switch (selected.trial) {
      null => (before: '', bold: perPeriod(selected), after: '. $renews'),
      final trial => (
        before: '${_length(trial)} free, then ',
        bold: perPeriod(selected),
        after: '. $renews',
      ),
    };
  }

  /// The plan's chip: its free trial.
  String? planChip(Plan plan) => switch (plan.trial) {
    null => null,
    final trial => '${_length(trial)} free',
  };

  /// A plan's price line: Yearly with what it is a month, a plan without a
  /// trial saying so beside one that has.
  String planLine(Plan plan) => [
    perPeriod(plan),
    if (plan.period == PlanPeriod.yearly)
      '${_money(plan, plan.priceAmount / 12)}/month'
    else if (plan.trial == null && plans.any((p) => p.trial != null))
      'no trial',
  ].join(' · ');

  /// Paywall A's story of the selected plan: today, the reminder the day
  /// before the charge, the charge; without a trial, today's payment and
  /// the renewal.
  List<TimelineNode> get timeline => switch (_chargeDay) {
    final day? => [
      (kind: TimelineKind.today, title: 'Today', line: 'Full access, free'),
      if (day > 1)
        (
          kind: TimelineKind.reminder,
          title: 'Day ${day - 1}',
          line: reminds
              ? 'We remind you it ends tomorrow'
              : 'Check the date in Settings',
        ),
      (
        kind: TimelineKind.charge,
        title: 'Day $day',
        line: '${perPeriod(selected)} starts, unless you cancel',
      ),
    ],
    null => [
      (
        kind: TimelineKind.today,
        title: 'Today',
        line: '${selected.price}, full access',
      ),
      (
        kind: TimelineKind.charge,
        title: 'Every ${_unit(selected)}',
        line: '${selected.price} renews, until you cancel',
      ),
    ],
  };

  /// The timeline's underlined sentence.
  String get timelineSentence => switch (_chargeDay) {
    final day? => 'Cancel any time. Nothing is charged before day\u00a0$day.',
    null => 'Cancel any time in Settings.',
  };

  /// Paywall A's note when the picked plan has no trial and another has:
  /// where the free trial is.
  String? get trialElsewhere {
    if (selected.trial != null) return null;
    final other = plans.where((p) => p.trial != null).firstOrNull;
    if (other == null) return null;
    return 'The ${_freeTrial(other.trial!)} comes with ${planName(other)}. '
        '${planName(selected)} starts today at ${selected.price}.';
  }

  /// Paywall C's shield: its two lines.
  ({String title, String line}) get shield => switch (_chargeDay) {
    final day? => (title: 'Nothing charged', line: 'before day\u00a0$day'),
    null => (title: 'Cancel', line: 'any time'),
  };

  /// Paywall C's line under the shield.
  BoldText get shieldBelow => switch (_chargeDay) {
    final day? => (
      before: 'Free until day\u00a0$day, then ',
      bold: perPeriod(selected),
      after: switch ((day > 1, reminds)) {
        (true, true) =>
          ' unless you cancel. We remind you on day\u00a0${day - 1}.',
        (true, false) => ' unless you cancel. Check the date in Settings.',
        (false, _) => ' unless you cancel.',
      },
    ),
    null => (
      before: '',
      bold: selected.price,
      after: ' today, then every ${_unit(selected)} until you cancel.',
    ),
  };

  String _money(Plan plan, double amount, {int? digits}) =>
      NumberFormat.simpleCurrency(
        locale: _locale,
        name: plan.currencyCode,
        decimalDigits: digits,
      ).format(amount);

  String _unit(Plan plan) => switch (plan.period) {
    PlanPeriod.monthly => 'month',
    PlanPeriod.yearly || PlanPeriod.lifetime => 'year',
  };

  String _adverb(Plan plan) => switch (plan.period) {
    PlanPeriod.monthly => 'monthly',
    PlanPeriod.yearly || PlanPeriod.lifetime => 'yearly',
  };

  /// `7 days`, `1 month`.
  static String _length(OfferPeriod period) {
    final unit = period.unit.name;
    return '${period.count} ${period.count == 1 ? unit : '${unit}s'}';
  }

  /// `free week`, `free month`, `3-day free trial`.
  static String _freeTrial(OfferPeriod period) => switch (period) {
    OfferPeriod(count: 7, unit: PeriodUnit.day) ||
    OfferPeriod(count: 1, unit: PeriodUnit.week) => 'free week',
    OfferPeriod(count: 1, :final unit) => 'free ${unit.name}',
    OfferPeriod(:final count, :final unit) => '$count-${unit.name} free trial',
  };
}

/// What a purchase or restore that did not go through says; null for one
/// the user cancelled, which says nothing.
String? paywallOutcomeMessage(PaywallOutcome outcome, Failure? failure) =>
    switch (outcome) {
      PaywallOutcome.purchased || PaywallOutcome.restored => null,
      PaywallOutcome.cancelled => null,
      PaywallOutcome.nothingToRestore => 'No subscription found to restore.',
      PaywallOutcome.notEntitled =>
        'Your purchase went through but is not active yet. Try Restore.',
      PaywallOutcome.pending =>
        'Waiting for approval. GoodNight opens once it is approved.',
      PaywallOutcome.failed => switch (failure) {
        NetworkFailure() => "You're offline. Connect and try again.",
        PurchaseFailure(reason: PurchaseFailureReason.storeUnavailable) =>
          "Purchases aren't available on this device.",
        PurchaseFailure(reason: PurchaseFailureReason.productNotAvailable) =>
          "This plan isn't available right now.",
        PurchaseFailure(reason: PurchaseFailureReason.alreadyOwned) =>
          'You already have this plan. Try Restore.',
        _ => 'Something went wrong. Try again.',
      },
    };
