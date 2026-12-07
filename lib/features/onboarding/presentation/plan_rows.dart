import 'package:material_ui/material_ui.dart';

import '../../../core/scene/star_field.dart';
import '../domain/onboarding_moments.dart';

/// Building your plan's rows: targets, smart window, sounds.
const planRows = 3;

/// Seconds after the plan starts gathering that [row] is ticked: half a
/// second after the card has formed, then every 0.8 s (Studio ›
/// Onboarding · Building your plan).
double planRowTickAt(int row) => starGatherFormed + .5 + .8 * row;

/// Seconds a tick takes to land.
const _landing = .48;

/// How far [row]'s tick has landed [seconds] in, 0 to 1.
double planRowTicked(int row, double seconds) => Curves.easeOut.transform(
  ((seconds - planRowTickAt(row)) / _landing).clamp(0, 1),
);

/// Seconds until the last row is ticked.
final planRowsDone = planRowTickAt(planRows - 1) + _landing;

/// Plays each row's moment as its tick lands, once (H7 C).
class PlanRowTicks {
  PlanRowTicks(this._moments);

  final OnboardingMoments _moments;
  var _played = 0;

  void at(double seconds) {
    while (_played < planRows && seconds >= planRowTickAt(_played)) {
      _moments.planRow(_played++);
    }
  }
}
