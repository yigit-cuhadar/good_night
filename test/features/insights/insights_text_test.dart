import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/insights/domain/factors.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/insights/presentation/insights_text.dart';
import 'package:good_night/features/night/domain/night_tag.dart';

void main() {
  DateTime d(int year, int month, int day) => DateTime.utc(year, month, day);

  test('a period names its month once, both years across one', () {
    expect(
      periodLabel(InsightsPeriod(d(2026, 12, 1), d(2026, 12, 7))),
      '1 – 7 Dec',
    );
    expect(
      periodLabel(InsightsPeriod(d(2026, 11, 8), d(2026, 12, 7))),
      '8 Nov – 7 Dec',
    );
    expect(
      periodLabel(InsightsPeriod(d(2026, 12, 29), d(2027, 1, 4))),
      '29 Dec 2026 – 4 Jan 2027',
    );
  });

  test('nights still to go', () {
    expect(nightsToGoTitle(1), 'One more night');
    expect(nightsToGoTitle(2), 'Two more nights');
    expect(nightsToGoTitle(3), 'Three more nights');
  });

  test('a later period counts the nights it has', () {
    expect(fewNightsTitle(2, InsightsSpan.week), 'Only 2 nights this week');
    expect(fewNightsTitle(1, InsightsSpan.month), 'Only 1 night this month');
    expect(fewNightsTitle(0, InsightsSpan.week), 'No nights this week');
  });

  test('a score is compared with the period before', () {
    expect(
      scoreChange(76, 72, InsightsSpan.week),
      '+4 against the week before',
    );
    expect(
      scoreChange(73, 76, InsightsSpan.month),
      '−3 against the month before',
    );
    expect(scoreChange(76, 76, InsightsSpan.week), 'Same as the week before');
  });

  test('a difference carries its sign', () {
    expect(signed(4), '+4');
    expect(signed(-3), '−3');
  });

  test('the distance from the goal', () {
    expect(goalDistance(433, 480), '47\u00A0min under your 8\u00A0h goal');
    expect(
      goalDistance(552, 480),
      '1\u00A0h 12\u00A0min over your 8\u00A0h goal',
    );
    expect(goalDistance(480, 480), 'exactly your goal');
  });

  test('a lower spread is steadier', () {
    expect(spreadChange(30, 38), '8\u00A0min steadier');
    expect(spreadChange(41, 36), '5\u00A0min less steady');
    expect(spreadChange(30, 30), 'As steady as before');
  });

  group('factors', () {
    FactorResult result(
      Factor factor, {
      double score = -11.4,
      double minutes = -34.2,
    }) => FactorResult(
      factor: factor,
      nightsWith: 9,
      nightsWithout: 12,
      scoreDifference: score,
      minutesAsleepDifference: minutes,
    );

    test('a name for each tag and activity', () {
      expect(
        factorName(const TagFactor(NightTag.screenInBed)),
        'Screen in bed',
      );
      expect(factorName(ActivityFactor.activeDay), 'Active day');
      expect(factorName(ActivityFactor.lateWorkout), 'Late workout');
    });

    test('a sentence says what happened, never why', () {
      expect(
        factorSentence(
          result(const TagFactor(NightTag.alcohol)),
          healthSource: 'Apple Health',
        ),
        'On the 9 nights with alcohol, your score was 11 lower and you '
        'slept 34\u00A0min less.',
      );
      expect(
        factorSentence(
          result(ActivityFactor.workout, score: 4, minutes: 0.3),
          healthSource: 'Apple Health',
        ),
        'From Apple Health. On the 9 nights after a workout, your score was '
        '4 higher and you slept as long.',
      );
      expect(
        factorSentence(
          result(const TagFactor(NightTag.nap), score: 0.2, minutes: 75),
          healthSource: 'Health Connect',
        ),
        'On the 9 nights after a nap, your score was the same and you slept '
        '1\u00A0h 15\u00A0min more.',
      );
    });

    test('progress names the side still short', () {
      expect(
        factorProgress(
          const FactorProgress(
            factor: TagFactor(NightTag.alcohol),
            nightsWith: 4,
            nightsWithout: 9,
          ),
        ),
        '4 of 5 nights with',
      );
      expect(
        factorProgress(
          const FactorProgress(
            factor: ActivityFactor.workout,
            nightsWith: 7,
            nightsWithout: 1,
          ),
        ),
        '1 of 5 nights without',
      );
    });

    test('the gathering line names two tags, then counts the rest', () {
      expect(gatheringLine(const []), isNull);
      expect(
        gatheringLine(const [NightTag.nap]),
        'Nap is still gathering nights.',
      );
      expect(
        gatheringLine(const [NightTag.lateMeal, NightTag.stress]),
        'Late meal and stress are still gathering nights.',
      );
      expect(
        gatheringLine(const [NightTag.lateMeal, NightTag.stress, NightTag.nap]),
        'Late meal, stress and 1 more tag are still gathering nights.',
      );
      expect(
        gatheringLine(NightTag.values),
        'Late caffeine, alcohol and 6 more tags are still gathering nights.',
      );
    });
  });

  group('daylight', () {
    test('waking against sunrise rounds to 5 minutes', () {
      expect(
        wakeAgainstSunrise(-44),
        'You wake about 45\u00A0min before sunrise.',
      );
      expect(
        wakeAgainstSunrise(21),
        'You wake about 20\u00A0min after sunrise.',
      );
      expect(
        wakeAgainstSunrise(-71),
        'You wake about 1\u00A0h 10\u00A0min before sunrise.',
      );
      expect(wakeAgainstSunrise(2.4), 'You wake around sunrise.');
    });

    DaylightSummary daylight(DateTime first, int firstMinutes, int last) =>
        DaylightSummary(
          firstDay: first,
          firstMinutes: firstMinutes,
          lastDay: d(2026, 12, 5),
          lastMinutes: last,
          wakeAfterSunrise: 0,
        );

    test('the day length change names the oldest day', () {
      expect(
        dayLengthChange(daylight(d(2026, 11, 6), 622, 575)),
        'Days are 47\u00A0min shorter than on 6 November.',
      );
      expect(
        dayLengthChange(daylight(d(2026, 11, 6), 500, 575)),
        'Days are 1\u00A0h 15\u00A0min longer than on 6 November.',
      );
      expect(
        dayLengthChange(daylight(d(2026, 11, 6), 575, 575)),
        'Days are as long as on 6 November.',
      );
    });

    test('the day length change names a year left behind', () {
      expect(
        dayLengthChange(daylight(d(2025, 12, 20), 570, 575)),
        'Days are 5\u00A0min longer than on 20 December 2025.',
      );
    });

    test('one day with sun has no change', () {
      expect(dayLengthChange(daylight(d(2026, 12, 5), 575, 575)), isNull);
    });
  });
}
