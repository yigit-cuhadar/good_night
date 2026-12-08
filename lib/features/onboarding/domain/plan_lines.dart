import 'package:forge_core/forge_core.dart';

import '../../capture/domain/capture_entities.dart';
import '../../health/domain/health_averages.dart';
import '../../profile/domain/profile.dart';
import 'onboarding.dart';
import 'sleep_plan.dart';

/// How long before the bed the lights are out (Studio › P2 A: bed at
/// 11:00 PM, lights out by 10:45).
const lightsOutLead = 15;

/// One line of Building your plan (Studio › P2 A): an answer of the
/// person's own and what the plan makes of it. Minutes are after local
/// midnight.
sealed class PlanLine extends Equatable {
  const PlanLine();
}

/// The usual wake and the sleep goal, to the bed and the lights out.
final class TargetsLine extends PlanLine {
  const TargetsLine({
    required this.wakeMinute,
    required this.goalMinutes,
    required this.bedMinute,
  });

  final int wakeMinute;
  final int goalMinutes;

  /// The plan's bed: wake − smart window − goal.
  final int bedMinute;

  int get lightsOutMinute => (bedMinute - lightsOutLead) % (24 * 60);

  @override
  List<Object?> get props => [wakeMinute, goalMinutes, bedMinute];
}

/// What brings the person here and what affects their sleep, which the
/// report watches; "Understanding my sleep" is no concern, and snoring
/// picked twice is named once.
final class ConcernsLine extends PlanLine {
  const ConcernsLine({required this.reasons, required this.factors});

  /// In the questions' order.
  final List<SleepReason> reasons;
  final List<SleepFactor> factors;

  int get count => reasons.length + factors.length;

  @override
  List<Object?> get props => [reasons, factors];
}

/// The room's resting level, to the level a sound is noted from at night.
final class RoomLine extends PlanLine {
  const RoomLine(this.restDb);

  final int restDb;

  int get notedAboveDb => restDb + nightSoundsAbove;

  @override
  List<Object?> get props => [restDb];
}

/// The watch's nights in Health, to their mean time asleep and what is
/// left to the goal.
final class WatchLine extends PlanLine {
  const WatchLine({
    required this.nights,
    required this.asleepMinutes,
    required this.goalMinutes,
  });

  final int nights;
  final int asleepMinutes;
  final int goalMinutes;

  /// Minutes short of the goal; null when it is met.
  int? get toGainMinutes =>
      asleepMinutes < goalMinutes ? goalMinutes - asleepMinutes : null;

  @override
  List<Object?> get props => [nights, asleepMinutes, goalMinutes];
}

/// Sunrise where the person is on the next wake, to the smart window.
final class SunriseLine extends PlanLine {
  const SunriseLine({
    required this.sunriseMinute,
    required this.smartFromMinute,
    required this.wakeMinute,
  });

  final int sunriseMinute;

  /// Null with the smart window Off.
  final int? smartFromMinute;
  final int wakeMinute;

  @override
  List<Object?> get props => [sunriseMinute, smartFromMinute, wakeMinute];
}

/// The lines the person has, in Building your plan's order: the targets
/// always; the concerns when any were picked; the room when the listening
/// demo measured it and the microphone is not refused; the watch when
/// Health's nights come from one; the sunrise at a place found by
/// location (not the time zone's estimate) on a day the sun rises.
List<PlanLine> planLines({
  required SleepPlan plan,
  required OnboardingAnswers answers,
  HealthAverages? health,
  int? sunriseMinute,
}) {
  final reasons = [
    for (final r in SleepReason.values)
      if (answers.reasons.contains(r) && r != SleepReason.understandingSleep) r,
  ];
  final factors = [
    for (final f in SleepFactor.values)
      if (answers.factors.contains(f) &&
          !(f == SleepFactor.snoring && reasons.contains(SleepReason.snoring)))
        f,
  ];
  final rest = answers.roomRestDb;
  return [
    TargetsLine(
      wakeMinute: plan.targets.wakeTime,
      goalMinutes: plan.targets.goalMinutes,
      bedMinute: plan.bedTime,
    ),
    if (reasons.isNotEmpty || factors.isNotEmpty)
      ConcernsLine(reasons: reasons, factors: factors),
    if (rest != null && !plan.microphoneRefused) RoomLine(rest),
    if (health != null && health.watchFound)
      WatchLine(
        nights: health.nights,
        asleepMinutes: health.asleepMinutes,
        goalMinutes: plan.targets.goalMinutes,
      ),
    if (sunriseMinute != null)
      SunriseLine(
        sunriseMinute: sunriseMinute,
        smartFromMinute: plan.smart ? plan.smartFrom : null,
        wakeMinute: plan.targets.wakeTime,
      ),
  ];
}

/// The date of the next wake at [wakeMinute] after [now]: today before
/// it, else tomorrow.
DateTime nextWakeDay(DateTime now, int wakeMinute) =>
    now.hour * 60 + now.minute < wakeMinute
    ? DateTime(now.year, now.month, now.day)
    : DateTime(now.year, now.month, now.day + 1);
