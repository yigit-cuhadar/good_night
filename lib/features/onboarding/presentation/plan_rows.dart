import 'package:material_ui/material_ui.dart';

import '../domain/onboarding_moments.dart';

/// Building your plan's timing (Studio › P2 A): each line arrives, works
/// for [planRowWork] (its numbers roll in, its bar fills), is ticked, and
/// the next arrives; five lines take about 5.7 s.
abstract final class PlanRowTiming {
  /// Seconds before the first line arrives.
  static const first = .4;

  /// Seconds from one line's arrival to the next's.
  static const spacing = 1.05;

  /// Seconds a line takes to slide in.
  static const arriving = .3;

  /// Seconds a tick takes to land.
  static const landing = .25;
}

/// Seconds a line works before it is ticked.
const planRowWork = .8;

/// Seconds into the step that [row] arrives.
double planRowArrivesAt(int row) =>
    PlanRowTiming.first + PlanRowTiming.spacing * row;

/// Seconds into the step that [row] is ticked.
double planRowTickAt(int row) => planRowArrivesAt(row) + planRowWork;

double _eased(double from, double length, double seconds) =>
    Curves.easeOut.transform(((seconds - from) / length).clamp(0, 1));

/// How far [row] has slid in [seconds] in, 0 to 1.
double planRowArrived(int row, double seconds) =>
    _eased(planRowArrivesAt(row), PlanRowTiming.arriving, seconds);

/// How far [row]'s work is [seconds] in, 0 to 1, evenly.
double planRowWorked(int row, double seconds) =>
    ((seconds - planRowArrivesAt(row)) / planRowWork).clamp(0, 1);

/// How far [row]'s tick has landed [seconds] in, 0 to 1.
double planRowTicked(int row, double seconds) =>
    _eased(planRowTickAt(row), PlanRowTiming.landing, seconds);

/// Seconds until the last of [rows] lines is ticked.
double planRowsDone(int rows) =>
    planRowTickAt(rows - 1) + PlanRowTiming.landing;

/// Plays [OnboardingMoment.planRow] as each of [rows] lines is ticked,
/// once (P2 A).
class PlanRowTicks {
  PlanRowTicks(this._moments, this.rows);

  final OnboardingMoments _moments;
  final int rows;
  var _played = 0;

  void at(double seconds) {
    while (_played < rows && seconds >= planRowTickAt(_played)) {
      _played++;
      _moments.play(OnboardingMoment.planRow);
    }
  }
}

const _rollSteps = 19;

/// [text] with its digits rolling into place as [progress] goes from 0 to
/// 1: each digit counts up through nearly two turns to its own, the later
/// ones settling later.
String rollingDigits(String text, double progress) {
  if (progress >= 1) return text;
  final digits = RegExp(r'\d').allMatches(text).length;
  var seen = 0;
  return text.replaceAllMapped(RegExp(r'\d'), (match) {
    final digit = int.parse(match[0]!);
    final settles = (seen++ + 1) / digits;
    final left = ((settles - progress) / settles).clamp(0.0, 1.0);
    return '${(digit - (left * _rollSteps).ceil()) % 10}';
  });
}
