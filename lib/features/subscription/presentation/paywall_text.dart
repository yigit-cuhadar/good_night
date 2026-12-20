import 'package:forge_core/forge_core.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:intl/intl.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/gn_time_format.dart';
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

/// Whether the trial reminder can be promised (P1 A): unless notifications
/// are known to be refused, as most users have them on. Otherwise the words
/// send the user to Settings for the date.
bool trialRemindsWith(NotificationAccessState access) =>
    access.allowed != false;

/// [locale] where numbers can be formatted for it, else English.
String _numberLocale(String locale) => Intl.verifiedLocale(
  locale,
  NumberFormat.localeExists,
  onFailure: (_) => 'en',
)!;

/// A trial's price, zero in [plan]'s currency for [locale] without
/// decimals ("$0", "0 €"), as "Try for" shows it.
String trialZeroPrice(Plan plan, String locale) => NumberFormat.simpleCurrency(
  locale: _numberLocale(locale),
  name: plan.currencyCode,
  decimalDigits: 0,
).format(0);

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

/// A plan's free time: its win-back offer's free period, which a lapsed
/// subscriber gets in place of a trial, or its trial.
OfferPeriod? _freeOf(Plan plan) => plan.winBack?.free ?? plan.trial;

/// The paywall's words for the [plans] with [selected] picked, as the
/// studio writes them (GoodNight Studio › Paywall · timeline, shield and
/// win-back). Prices are the store's; the monthly equivalent and the
/// trial's zero are formatted for [locale] in the plan's currency. Days
/// count from [today]: a trial's as day numbers, a win-back offer's free
/// month as dates. The words are [l10n]'s.
class PaywallText {
  PaywallText({
    required this.l10n,
    required this.plans,
    required this.selected,
    required String locale,
    required DateTime today,
    required this.reminds,
  }) : _locale = _numberLocale(locale),
       _today = today,
       _free = _freeOf(selected),
       _winBack = selected.winBack?.free != null,
       _chargeDay = switch (_freeOf(selected)) {
         null => null,
         final free => trialChargeDay(free, today),
       },
       _reminderDay = switch (_freeOf(selected)) {
         null => null,
         final free => trialReminderDay(free, today),
       };

  final AppLocalizations l10n;
  final List<Plan> plans;
  final Plan selected;

  /// Whether the trial reminder can show: notifications are allowed (P1 A).
  /// Otherwise the words send the user to Settings for the date.
  final bool reminds;
  final String _locale;
  final DateTime _today;

  /// The selected plan's free time ([_freeOf]).
  final OfferPeriod? _free;

  /// Whether that is a win-back offer's.
  final bool _winBack;

  /// The day the selected plan's free time is charged; null without one.
  final int? _chargeDay;

  /// The day the selected plan's reminder comes; null without one.
  final int? _reminderDay;

  String get title =>
      _free == null ? l10n.subscriptionTitle : l10n.subscriptionTitleTrial;

  /// "Start free month" for a win-back offer, "Try for" the zero price in
  /// the plan's currency for a trial, or Subscribe.
  String get action => switch (_free) {
    null => l10n.subscriptionSubscribe,
    final free when _winBack => switch (free.unit) {
      PeriodUnit.day => l10n.subscriptionStartFreeDays(free.count),
      PeriodUnit.week => l10n.subscriptionStartFreeWeeks(free.count),
      PeriodUnit.month => l10n.subscriptionStartFreeMonths(free.count),
      PeriodUnit.year => l10n.subscriptionStartFreeYears(free.count),
    },
    _ => l10n.subscriptionTryFor(trialZeroPrice(selected, _locale)),
  };

  /// Under the button: what is billed and how it renews, the billed amount
  /// bold, the page's most prominent price (App Review 3.1.2).
  BoldText get terms {
    final monthly = selected.period == PlanPeriod.monthly;
    return _boldIn(switch (_free) {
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

  /// The plan's chip: its win-back offer or its free trial.
  String? planChip(Plan plan) => switch ((plan.winBack?.free, plan.trial)) {
    (final free?, _) => l10n.subscriptionWinBackChip(_length(free)),
    (null, final trial?) => l10n.subscriptionTrialChip(_length(trial)),
    (null, null) => null,
  };

  /// A plan's price line: Yearly with what it is a month, a plan without
  /// free time saying so beside one that has.
  String planLine(Plan plan) => [
    perPeriod(plan, l10n),
    if (plan.period == PlanPeriod.yearly)
      l10n.subscriptionPerMonth(_money(plan, plan.priceAmount / 12))
    else if (_freeOf(plan) == null && plans.any((p) => _freeOf(p) != null))
      l10n.subscriptionNoTrial,
  ].join(' · ');

  /// Paywall A's story of the selected plan: today, the reminder
  /// ([trialReminderDay]) when there is one, the charge; without a trial, today's payment and
  /// the renewal.
  List<TimelineNode> get timeline => switch (_chargeDay) {
    final day? => [
      (
        kind: TimelineKind.today,
        title: l10n.subscriptionToday,
        line: _winBack ? _todayFreeFor(_free!) : l10n.subscriptionTodayFree,
      ),
      if (_reminderDay case final reminder?)
        (
          kind: TimelineKind.reminder,
          title: _dayTitle(reminder),
          line: reminds
              ? l10n.subscriptionReminderLine
              : l10n.subscriptionCheckDate,
        ),
      (
        kind: TimelineKind.charge,
        title: _dayTitle(day),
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
    final day? when _winBack => l10n.subscriptionNothingBeforeDate(_date(day)),
    final day? => l10n.subscriptionNothingBefore(day),
    null => l10n.subscriptionCancelInSettings,
  };

  /// Paywall A's note when the picked plan has no free time and another
  /// has: where it is, a win-back offer's without the word trial.
  String? get trialElsewhere {
    if (_free != null) return null;
    final other = plans.where((p) => _freeOf(p) != null).firstOrNull;
    if (other == null) return null;
    return switch (other.winBack?.free) {
      final free? => l10n.subscriptionWinBackElsewhere(
        planName(other, l10n),
        _length(free),
        planName(selected, l10n),
        selected.price,
      ),
      null => l10n.subscriptionTrialElsewhere(
        _freeTrial(other.trial!),
        planName(other, l10n),
        planName(selected, l10n),
        selected.price,
      ),
    };
  }

  /// Paywall C's shield: its two lines.
  ({String title, String line}) get shield => switch (_chargeDay) {
    final day? when _winBack => (
      title: l10n.subscriptionShieldTitle,
      line: l10n.subscriptionShieldLineDate(_date(day)),
    ),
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
    final day? when _winBack => _boldIn(switch ((_reminderDay, reminds)) {
      (final reminder?, true) => (price) => l10n.subscriptionShieldRemindDate(
        _date(day),
        price,
        _date(reminder),
      ),
      (_?, false) => (price) => l10n.subscriptionShieldCheckSettingsDate(
        _date(day),
        price,
      ),
      (null, _) => (price) => l10n.subscriptionShieldFreeDate(
        _date(day),
        price,
      ),
    }, perPeriod(selected, l10n)),
    final day? => _boldIn(switch ((_reminderDay, reminds)) {
      (final reminder?, true) => (price) => l10n.subscriptionShieldRemind(
        day,
        price,
        reminder,
      ),
      (_?, false) => (price) => l10n.subscriptionShieldCheckDate(day, price),
      (null, _) => (price) => l10n.subscriptionShieldFree(day, price),
    }, perPeriod(selected, l10n)),
    null => _boldIn(
      _monthly(selected)
          ? l10n.subscriptionShieldMonthly
          : l10n.subscriptionShieldYearly,
      selected.price,
    ),
  };

  String _money(Plan plan, double amount) => NumberFormat.simpleCurrency(
    locale: _locale,
    name: plan.currencyCode,
  ).format(amount);

  static bool _monthly(Plan plan) => plan.period == PlanPeriod.monthly;

  /// The [day]th day from today: "12 Jan".
  String _date(int day) =>
      gnFormatShortDate(DateTime(_today.year, _today.month, _today.day + day));

  /// A timeline node's day: a date for a win-back offer, else "Day 7".
  String _dayTitle(int day) =>
      _winBack ? _date(day) : l10n.subscriptionDay(day);

  /// "Full access, free for a month".
  String _todayFreeFor(OfferPeriod period) => switch (period.unit) {
    PeriodUnit.day => l10n.subscriptionTodayFreeDays(period.count),
    PeriodUnit.week => l10n.subscriptionTodayFreeWeeks(period.count),
    PeriodUnit.month => l10n.subscriptionTodayFreeMonths(period.count),
    PeriodUnit.year => l10n.subscriptionTodayFreeYears(period.count),
  };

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
