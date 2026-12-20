import 'package:flutter_test/flutter_test.dart';
import 'package:forge_notifications/forge_notifications.dart';
import 'package:forge_purchases/forge_purchases.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/features/onboarding/domain/onboarding_moments.dart';
import 'package:good_night/features/onboarding/presentation/trial_story.dart';
import 'package:good_night/features/subscription/presentation/paywall_text.dart';

class _Moments implements OnboardingMoments {
  final played = <OnboardingMoment>[];

  @override
  void play(OnboardingMoment moment) => played.add(moment);
}

TrialStoryText _text(int nights, {int? reminderNight, bool reminds = true}) =>
    TrialStoryText(
      l10n: currentLocalizations(),
      nights: nights,
      reminderNight: reminderNight,
      reminds: reminds,
    );

void main() {
  group('the words', () {
    test('a week: seven nights, the reminder on the sixth', () {
      final text = _text(7, reminderNight: 6);
      expect(text.title, 'Your first 7 nights are free');
      expect(
        [text.first, text.bell, text.last],
        ['Tonight', 'Night 6', 'Night 7'],
      );
      expect(text.rows, [
        (
          night: 1,
          title: 'Tonight: everything opens',
          line: 'You pay nothing today.',
        ),
        (
          night: 6,
          title: 'Night 6: we remind you',
          line: 'A note two days before it ends.',
        ),
        (
          night: 7,
          title: 'After night 7: your plan starts',
          line: 'Cancel any time before and nothing is charged.',
        ),
      ]);
    });

    test('the numbers follow the trial', () {
      final text = _text(3, reminderNight: 2);
      expect(text.title, 'Your first 3 nights are free');
      expect([text.bell, text.last], ['Night 2', 'Night 3']);
      expect(text.rows.map((r) => r.night), [1, 2, 3]);
      expect(
        text.nightsLabel,
        '3 free nights, starting tonight, with a reminder on night 2.',
      );
    });

    test('too short for a reminder: no bell, no reminder row', () {
      final text = _text(2);
      expect(text.bell, isNull);
      expect(text.rows.map((r) => r.night), [1, 2]);
      expect(text.nightsLabel, '2 free nights, starting tonight.');
    });

    test('notifications refused: the reminder row sends to Settings', () {
      expect(_text(7, reminderNight: 6, reminds: false).rows[1], (
        night: 6,
        title: 'Night 6',
        line: 'Check the date in Settings.',
      ));
    });

    test('which line applies is the paywall\'s rule: only a known refusal '
        'drops the reminder', () {
      expect(trialRemindsWith(const NotificationAccessState()), isTrue);
      expect(
        trialRemindsWith(const NotificationAccessState(allowed: true)),
        isTrue,
      );
      expect(
        trialRemindsWith(const NotificationAccessState(allowed: false)),
        isFalse,
      );
    });

    test("the button's zero is the paywall's, in the plan's currency", () {
      const plan = Plan(
        id: 'y',
        period: PlanPeriod.yearly,
        price: '39,99 €',
        priceAmount: 39.99,
        currencyCode: 'EUR',
      );
      expect(trialZeroPrice(plan, 'de_DE'), '0\u00a0€');
      expect(
        currentLocalizations().onboardingTrialTryFor(
          trialZeroPrice(plan, 'en_US'),
        ),
        'Try for €0',
      );
    });
  });

  group('the timing', () {
    test('a week lights in about four seconds, Continue last', () {
      final timing = TrialStoryTiming(7);
      expect(timing.moonAt(0), .4);
      expect(timing.moonAt(6), closeTo(2.92, 1e-9));
      expect(timing.done, closeTo(3.94, 1e-9));
      expect(timing.litAt(0), 0);
      expect(timing.litAt(timing.moonAt(3)), closeTo(3, 1e-9));
      expect(timing.litAt(10), 7);
      expect(timing.actionShown(timing.moonAt(6)), 0);
      expect(timing.actionShown(timing.done), closeTo(1, 1e-9));
    });

    test('each row rises in with its moon', () {
      final timing = TrialStoryTiming(7);
      expect(timing.rowShown(6, timing.moonAt(5)), 0);
      expect(
        timing.rowShown(6, timing.moonAt(5) + TrialStoryTiming.row),
        closeTo(1, 1e-9),
      );
      expect(timing.rowShown(7, timing.moonAt(6)), 0);
    });

    test('a long trial shares the same time', () {
      final timing = TrialStoryTiming(31);
      expect(timing.moonAt(30), closeTo(timing.moonAt(0) + 2.52, 1e-9));
    });

    test('a light haptic as each moon starts to light, once', () {
      final moments = _Moments();
      final ticks = TrialNightTicks(moments, TrialStoryTiming(7));
      ticks
        ..at(0)
        ..at(.4)
        ..at(1.3)
        ..at(1.3)
        ..at(10);
      expect(moments.played, List.filled(7, OnboardingMoment.trialNight));
      ticks.at(.4);
      expect(moments.played, hasLength(7));
    });
  });
}
