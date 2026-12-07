import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/insights/domain/period_summary.dart';
import 'package:good_night/features/insights/presentation/insights_text.dart';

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
    expect(fewNightsTitle(2, 'week'), 'Only 2 nights this week');
    expect(fewNightsTitle(1, 'month'), 'Only 1 night this month');
    expect(fewNightsTitle(0, 'week'), 'No nights this week');
  });

  test('a score is compared with the period before', () {
    expect(scoreChange(76, 72, 'week'), '+4 against the week before');
    expect(scoreChange(73, 76, 'month'), '−3 against the month before');
    expect(scoreChange(76, 76, 'week'), 'Same as the week before');
  });

  test('a difference carries its sign', () {
    expect(signed(4), '+4');
    expect(signed(-3), '−3');
  });

  test('the distance from the goal', () {
    expect(goalDistance(433, 480), '47 min under your 8 h goal');
    expect(goalDistance(552, 480), '1 h 12 min over your 8 h goal');
    expect(goalDistance(480, 480), 'exactly your goal');
  });

  test('a lower spread is steadier', () {
    expect(spreadChange(30, 38), '8 min steadier');
    expect(spreadChange(41, 36), '5 min less steady');
    expect(spreadChange(30, 30), 'As steady as before');
  });
}
