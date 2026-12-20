import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/subscription/presentation/paywall_text.dart';
import 'package:good_night/features/subscription/presentation/subscription_status_text.dart';

const _yearly = Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$39.99',
  priceAmount: 39.99,
  currencyCode: 'USD',
  trial: OfferPeriod(7, PeriodUnit.day),
);
const _monthly = Plan(
  id: 'm',
  period: PlanPeriod.monthly,
  price: r'$7.99',
  priceAmount: 7.99,
  currencyCode: 'USD',
);
const _yearlyNoTrial = Plan(
  id: 'y',
  period: PlanPeriod.yearly,
  price: r'$39.99',
  priceAmount: 39.99,
  currencyCode: 'USD',
);

PaywallText _text(
  Plan selected, {
  List<Plan> plans = const [_yearly, _monthly],
  bool reminds = true,
}) => PaywallText(
  l10n: currentLocalizations(),
  plans: plans,
  selected: selected,
  locale: 'en_US',
  today: DateTime(2026, 12, 7),
  reminds: reminds,
);

void main() {
  group('yearly with the trial', () {
    final text = _text(_yearly);

    test('the title, button and terms, the billed amount bold', () {
      expect(text.title, 'Try GoodNight free');
      expect(text.action, r'Try for $0');
      expect(text.terms, (
        before: '7 days free, then ',
        bold: r'$39.99/year',
        after: '. Renews yearly until cancelled.',
      ));
    });

    test('the plans: the trial chip, the monthly equivalent, no trial', () {
      expect(planName(_yearly, currentLocalizations()), 'Yearly');
      expect(text.planChip(_yearly), '7 days free');
      expect(text.planLine(_yearly), r'$39.99/year · $3.33/month');
      expect(text.planChip(_monthly), isNull);
      expect(text.planLine(_monthly), r'$7.99/month · no trial');
    });

    test('the timeline: today, the reminder two days before, the charge', () {
      expect(text.timeline, [
        (kind: TimelineKind.today, title: 'Today', line: 'Full access, free'),
        (
          kind: TimelineKind.reminder,
          title: 'Day 5',
          line: 'We remind you two days before it ends',
        ),
        (
          kind: TimelineKind.charge,
          title: 'Day 7',
          line: r'$39.99/year starts, unless you cancel',
        ),
      ]);
      expect(
        text.timelineSentence,
        'Cancel any time. Nothing is charged before day\u00a07.',
      );
      expect(text.trialElsewhere, isNull);
    });

    test('the shield', () {
      expect(text.shield, (
        title: 'Nothing charged',
        line: 'before day\u00a07',
      ));
      expect(text.shieldBelow, (
        before: 'Free until day\u00a07, then ',
        bold: r'$39.99/year',
        after: ' unless you cancel. We remind you on day\u00a05.',
      ));
    });
  });

  test('without notifications, the reminder sends the user to Settings', () {
    final text = _text(_yearly, reminds: false);
    expect(text.timeline[1], (
      kind: TimelineKind.reminder,
      title: 'Day 5',
      line: 'Check the date in Settings',
    ));
    expect(
      text.shieldBelow.after,
      ' unless you cancel. Check the date in Settings.',
    );
  });

  group('monthly beside a yearly trial', () {
    final text = _text(_monthly);

    test('subscribes, with the price bold', () {
      expect(text.title, 'Get GoodNight');
      expect(text.action, 'Subscribe');
      expect(text.terms, (
        before: '',
        bold: r'$7.99/month',
        after: '. Renews monthly until cancelled.',
      ));
    });

    test('the timeline is the payment and its renewal', () {
      expect(text.timeline, [
        (kind: TimelineKind.today, title: 'Today', line: r'$7.99, full access'),
        (
          kind: TimelineKind.charge,
          title: 'Every month',
          line: r'$7.99 renews, until you cancel',
        ),
      ]);
      expect(text.timelineSentence, 'Cancel any time in Settings.');
    });

    test('says where the free week is', () {
      expect(
        text.trialElsewhere,
        r'The free week comes with Yearly. Monthly starts today at $7.99.',
      );
    });

    test('the shield only says it can be cancelled', () {
      expect(text.shield, (title: 'Cancel', line: 'any time'));
      expect(text.shieldBelow, (
        before: '',
        bold: r'$7.99',
        after: ' today, then every month until you cancel.',
      ));
    });
  });

  test('without any trial (one used already), nothing names one', () {
    final text = _text(_yearlyNoTrial, plans: [_yearlyNoTrial, _monthly]);
    expect(text.title, 'Get GoodNight');
    expect(text.action, 'Subscribe');
    expect(text.planChip(_yearlyNoTrial), isNull);
    expect(text.planLine(_monthly), r'$7.99/month');
    expect(text.trialElsewhere, isNull);
    expect(text.timeline.last.title, 'Every year');
  });

  test('a 3-day trial has its own words and a one-day trial no reminder', () {
    const short = Plan(
      id: 'y',
      period: PlanPeriod.yearly,
      price: r'$39.99',
      priceAmount: 39.99,
      currencyCode: 'USD',
      trial: OfferPeriod(3, PeriodUnit.day),
    );
    expect(
      _text(_monthly, plans: [short, _monthly]).trialElsewhere,
      startsWith('The 3-day free trial comes with Yearly.'),
    );
    const oneDay = Plan(
      id: 'y',
      period: PlanPeriod.yearly,
      price: r'$39.99',
      priceAmount: 39.99,
      currencyCode: 'USD',
      trial: OfferPeriod(1, PeriodUnit.day),
    );
    final text = _text(oneDay, plans: [oneDay]);
    expect(text.timeline.map((n) => n.kind), [
      TimelineKind.today,
      TimelineKind.charge,
    ]);
    expect(text.shieldBelow.after, ' unless you cancel.');
  });

  group('yearly with the win-back offer (W1 A, W2 A)', () {
    // The store gives a lapsed subscriber no trial: the offer replaces it.
    const winBack = Plan(
      id: 'y',
      period: PlanPeriod.yearly,
      price: r'$39.99',
      priceAmount: 39.99,
      currencyCode: 'USD',
      winBack: WinBackOffer.free('wb', OfferPeriod(1, PeriodUnit.month)),
    );
    PaywallText text(Plan selected, {bool reminds = true}) => PaywallText(
      l10n: currentLocalizations(),
      plans: const [winBack, _monthly],
      selected: selected,
      locale: 'en_US',
      today: DateTime(2026, 12, 12),
      reminds: reminds,
    );

    test('the title stays, the chip, button and terms name the free month', () {
      final yearly = text(winBack);
      expect(yearly.title, 'Try GoodNight free');
      expect(yearly.planChip(winBack), 'Welcome back · 1 month free');
      expect(yearly.planLine(winBack), r'$39.99/year · $3.33/month');
      expect(yearly.planLine(_monthly), r'$7.99/month · no trial');
      expect(yearly.planChip(_monthly), isNull);
      expect(yearly.action, 'Start free month');
      expect(yearly.terms, (
        before: '1 month free, then ',
        bold: r'$39.99/year',
        after: '. Renews yearly until cancelled.',
      ));
    });

    test("paywall A's three steps, with dates", () {
      final yearly = text(winBack);
      expect(yearly.timeline, [
        (
          kind: TimelineKind.today,
          title: 'Today',
          line: 'Full access, free for a month',
        ),
        (
          kind: TimelineKind.reminder,
          title: '10 Jan',
          line: 'We remind you two days before it ends',
        ),
        (
          kind: TimelineKind.charge,
          title: '12 Jan',
          line: r'$39.99/year starts, unless you cancel',
        ),
      ]);
      expect(
        yearly.timelineSentence,
        'Cancel any time. Nothing is charged before 12 Jan.',
      );
      expect(yearly.trialElsewhere, isNull);
    });

    test("paywall C's shield, with dates", () {
      final yearly = text(winBack);
      expect(yearly.shield, (title: 'Nothing charged', line: 'before 12 Jan'));
      expect(yearly.shieldBelow, (
        before: 'Free until 12 Jan, then ',
        bold: r'$39.99/year',
        after: ' unless you cancel. We remind you on 10 Jan.',
      ));
      expect(
        text(winBack, reminds: false).shieldBelow.after,
        ' unless you cancel. Check the date in Settings.',
      );
    });

    test('no sentence ends in a short date and its period, in any '
        'language', () async {
      addTearDown(() => pickedLanguage.value = null);
      // Each month once: de, fr and pt shorten most with a period.
      for (final locale in AppLocalizations.supportedLocales) {
        pickedLanguage.value = locale.languageCode;
        for (var month = 1; month <= 12; month++) {
          final yearly = PaywallText(
            l10n: currentLocalizations(),
            plans: const [winBack, _monthly],
            selected: winBack,
            locale: locale.languageCode,
            today: DateTime(2026, month, 1),
            reminds: true,
          );
          for (final sentence in [
            yearly.timelineSentence,
            yearly.shieldBelow.after,
          ]) {
            expect(sentence, isNot(contains('..')), reason: '$locale');
          }
        }
      }
    });

    test('monthly shows as before, pointing at the free month', () {
      final monthly = text(_monthly);
      expect(monthly.title, 'Get GoodNight');
      expect(monthly.action, 'Subscribe');
      expect(
        monthly.trialElsewhere,
        r'Yearly comes with 1 month free. Monthly starts today at $7.99.',
      );
    });

    test('no language calls the free month a trial', () {
      // Each language's noun for a trial, as its "no trial" line has it.
      // Case matters: "Prueba", "Prova", "Teste" and "Dùng thử" open the
      // title as the verb, like "Try".
      const trial = {
        'ar': 'تجرب',
        'ca': 'prova',
        'cs': 'zkušeb',
        'da': 'prøve',
        'de': 'Test',
        'el': 'δοκιμ',
        'en': 'trial',
        'es': 'prueba',
        'fi': 'kokeil',
        'fr': 'essai',
        'he': 'ניסיון',
        'hi': 'ट्रायल',
        'hr': 'probn',
        'hu': 'próba',
        'id': 'uji coba',
        'it': 'prova',
        'ja': '体験',
        'ko': '체험',
        'ms': 'percubaan',
        'nb': 'prøve',
        'nl': 'proef',
        'pl': 'próbn',
        'pt': 'teste',
        'ro': 'probă',
        'ru': 'пробн',
        'sk': 'skúšob',
        'sv': 'prov',
        'th': 'ทดลอง',
        'tr': 'deneme',
        'uk': 'пробн',
        'vi': 'dùng thử',
        'zh': '試用',
        'zh_Hans': '试用',
      };
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = lookupAppLocalizations(locale);
        final word =
            trial[locale.scriptCode == 'Hans'
                ? 'zh_Hans'
                : locale.languageCode]!;
        expect(l10n.subscriptionNoTrial, contains(word), reason: '$locale');
        PaywallText paywall(Plan selected) => PaywallText(
          l10n: l10n,
          plans: const [winBack, _monthly],
          selected: selected,
          locale: locale.toString(),
          today: DateTime(2026, 12, 12),
          reminds: true,
        );
        final yearly = paywall(winBack);
        final monthly = paywall(_monthly);
        final row = subscriptionRow(
          Entitlement(
            isActive: true,
            isInTrial: true,
            willRenew: true,
            expiresAt: DateTime(2027, 1, 12),
          ),
          winBack,
          l10n,
          now: DateTime(2026, 12, 12),
        );
        for (final words in [
          yearly.title,
          yearly.action,
          yearly.terms.before + yearly.terms.after,
          yearly.planChip(winBack)!,
          yearly.planLine(winBack),
          for (final node in yearly.timeline) '${node.title} ${node.line}',
          yearly.timelineSentence,
          '${yearly.shield.title} ${yearly.shield.line}',
          yearly.shieldBelow.before + yearly.shieldBelow.after,
          monthly.trialElsewhere!,
          row.line!,
          l10n.subscriptionReminderChannel,
          l10n.subscriptionReminderChannelInfo,
          l10n.subscriptionReminderTitle,
          l10n.subscriptionReminderBody,
        ]) {
          expect(words, isNot(contains(word)), reason: '$locale: $words');
        }
      }
    });
  });

  test('prices the store gives in another currency keep it', () {
    const euro = Plan(
      id: 'y',
      period: PlanPeriod.yearly,
      price: '39,99 €',
      priceAmount: 39.99,
      currencyCode: 'EUR',
      trial: OfferPeriod(7, PeriodUnit.day),
    );
    final text = PaywallText(
      l10n: currentLocalizations(),
      plans: const [euro],
      selected: euro,
      locale: 'de_DE',
      today: DateTime(2026, 12, 7),
      reminds: true,
    );
    // The locale's own spacing: a no-break space before the sign.
    expect(text.action, 'Try for 0\u00a0€');
    expect(text.planLine(euro), '39,99 €/year · 3,33\u00a0€/month');
  });

  group('outcomes', () {
    String? message(PaywallOutcome outcome, [Failure? failure]) =>
        paywallOutcomeMessage(outcome, failure, currentLocalizations());

    test('a cancelled, bought or restored one says nothing', () {
      for (final outcome in [
        PaywallOutcome.cancelled,
        PaywallOutcome.purchased,
        PaywallOutcome.restored,
      ]) {
        expect(message(outcome), isNull);
      }
    });

    test('the others say what happened', () {
      expect(
        message(PaywallOutcome.nothingToRestore),
        'No subscription found to restore.',
      );
      expect(
        message(PaywallOutcome.failed, const NetworkFailure()),
        "You're offline. Connect and try again.",
      );
      expect(
        message(
          PaywallOutcome.failed,
          const PurchaseFailure(PurchaseFailureReason.alreadyOwned),
        ),
        'You already have this plan. Try Restore.',
      );
      expect(message(PaywallOutcome.pending), contains('approval'));
    });
  });
}
