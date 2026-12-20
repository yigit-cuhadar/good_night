import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/onboarding/presentation/paywall_stage_cubit.dart';
import 'package:good_night/features/subscription/domain/subscription_repositories.dart';
import 'package:good_night/features/subscription/domain/subscription_usecases.dart';
import 'package:good_night/features/subscription/presentation/paywall_text.dart';

class _Reminder implements TrialReminderRepository {
  DateTime? at;

  @override
  Future<Result<void>> schedule(DateTime at) async {
    this.at = at;
    return const Ok(null);
  }

  @override
  Future<Result<void>> cancel() async => const Ok(null);
}

/// The trial step's reminder night, both paywalls' reminder day and the
/// moment the reminder is set, for a trial of [days] started at [start].
Future<({int? night, String? timeline, String shield, DateTime? at})> _all(
  int days,
  DateTime start,
) async {
  final plan = Plan(
    id: 'y',
    period: PlanPeriod.yearly,
    price: r'$39.99',
    priceAmount: 39.99,
    currencyCode: 'USD',
    trial: OfferPeriod(days, PeriodUnit.day),
  );
  final text = PaywallText(
    l10n: currentLocalizations(),
    plans: [plan],
    selected: plan,
    locale: 'en_US',
    today: start,
    reminds: true,
  );
  final reminder = _Reminder();
  await SyncTrialReminder(reminder, now: () => start)(
    Entitlement(
      isActive: true,
      isInTrial: true,
      willRenew: true,
      expiresAt: start.add(Duration(days: days)),
    ),
  );
  return (
    night: trialStory(
      onboarding: true,
      seen: false,
      selected: plan,
      today: start,
    )?.reminderNight,
    timeline: text.timeline
        .where((node) => node.kind == TimelineKind.reminder)
        .firstOrNull
        ?.title,
    shield: text.shieldBelow.after,
    at: reminder.at,
  );
}

void main() {
  final start = DateTime(2026, 12, 20, 21);

  test('a week: the step reminds on night 6, both paywalls on day 5, and the '
      'reminder is set five days in, two before the end', () async {
    final all = await _all(7, start);
    expect(all.night, 6);
    expect(all.timeline, 'Day 5');
    expect(all.shield, contains('We remind you on day\u00a05.'));
    expect(all.at, DateTime(2026, 12, 25, 21));
  });

  test('three days: night 2, day 1, set a day in', () async {
    final all = await _all(3, start);
    expect(all.night, 2);
    expect(all.timeline, 'Day 1');
    expect(all.shield, contains('We remind you on day\u00a01.'));
    expect(all.at, DateTime(2026, 12, 21, 21));
  });

  test('two days is too short: no reminder set, none promised', () async {
    final all = await _all(2, start);
    expect(all.night, isNull);
    expect(all.timeline, isNull);
    expect(all.shield, isNot(contains('remind')));
    expect(all.at, isNull);
  });

  test('the rule: two days before the end, from day 1 on', () {
    expect(
      trialReminderAt(DateTime(2026, 12, 27, 21)),
      start.add(const Duration(days: 5)),
    );
    expect(trialReminderDay(const OfferPeriod(7, PeriodUnit.day), start), 5);
    expect(trialReminderDay(const OfferPeriod(1, PeriodUnit.week), start), 5);
    expect(trialReminderDay(const OfferPeriod(2, PeriodUnit.day), start), null);
  });
}
