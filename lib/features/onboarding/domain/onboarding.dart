import 'package:forge_core/forge_core.dart';

import '../../profile/domain/profile.dart';

/// Every step of onboarding, in the flow's order (SPEC › Feature notes ›
/// Onboarding). The paywall follows on its own route.
enum OnboardingStep {
  welcome,
  reasons,
  factors,
  sex,
  age,
  consent,
  health,
  sleepSoFar,
  watch,
  tourNight,
  listening,
  smartWake,
  tourMorning,
  firstMix,
  bedtimeNudge,
  // After the nudge, before the plan is built (Studio › G2 B).
  location,
  buildingPlan,
  planSummary,
  signIn,
}

/// Steps not built yet: First mix comes with the sounds (feature 13).
/// Each leaves this set when its step is built.
const _notBuilt = {OnboardingStep.firstMix};

/// The steps shown, in order: Watch is left out when Health found a watch
/// ([OnboardingAnswers.watchFound]), the bedtime nudge when notifications
/// are allowed (the reminder is then on by itself; Studio › R5 B), the
/// location ask when location is allowed already (as R5 B; the owner's
/// call).
List<OnboardingStep> onboardingSteps({
  required bool watchFound,
  required bool notificationsAllowed,
  required bool locationAllowed,
}) => [
  for (final step in OnboardingStep.values)
    if (!_notBuilt.contains(step) &&
        !(step == OnboardingStep.watch && watchFound) &&
        !(step == OnboardingStep.bedtimeNudge && notificationsAllowed) &&
        !(step == OnboardingStep.location && locationAllowed))
      step,
];

/// What onboarding has learned so far; null is not answered yet, or not
/// said where a step allows that. Minutes are after local midnight.
class OnboardingAnswers extends Equatable {
  const OnboardingAnswers({
    this.reasons = const {},
    this.factors = const {},
    this.sex,
    this.birthYear,
    this.bedMinute,
    this.wakeMinute,
    this.wearable,
    this.watchFound = false,
  });

  final Set<SleepReason> reasons;
  final Set<SleepFactor> factors;
  final Sex? sex;
  final int? birthYear;
  final int? bedMinute;
  final int? wakeMinute;

  /// Whether a watch or band is worn to bed.
  final bool? wearable;

  /// Health gave the nights from a watch, which answers [wearable].
  final bool watchFound;

  @override
  List<Object?> get props => [
    reasons,
    factors,
    sex,
    birthYear,
    bedMinute,
    wakeMinute,
    wearable,
    watchFound,
  ];
}

/// How far onboarding is: its steps, then the paywall after sign-in, then
/// done. A relaunch returns to the stage it stopped in.
enum OnboardingStage { steps, paywall, done }

/// Where the flow stands: the step to resume on, and the stage.
class OnboardingProgress extends Equatable {
  const OnboardingProgress({
    this.step = OnboardingStep.welcome,
    this.stage = OnboardingStage.steps,
  });

  final OnboardingStep step;
  final OnboardingStage stage;

  @override
  List<Object?> get props => [step, stage];
}

/// Onboarding as kept on the device. A fresh one, at Welcome in its steps,
/// is every install's start, installs that already have nights too
/// (Studio › D1 B).
class Onboarding extends Equatable {
  const Onboarding({
    this.progress = const OnboardingProgress(),
    this.answers = const OnboardingAnswers(),
  });

  final OnboardingProgress progress;
  final OnboardingAnswers answers;

  @override
  List<Object?> get props => [progress, answers];
}
