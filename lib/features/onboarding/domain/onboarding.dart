import 'package:forge_core/forge_core.dart';

import '../../profile/domain/profile.dart';

/// The worlds the flow walks through (Studio › O1″ B).
enum OnboardingChapter {
  /// The panorama at dusk: the questions.
  dusk,

  /// The starry sky: the tour, the demos and building the plan.
  stars,

  /// The panorama at dawn: the plan, sign-in and the paywall.
  dawn,
}

/// Every step of onboarding, in the flow's order (SPEC › Feature notes ›
/// Onboarding). The paywall follows on its own route.
enum OnboardingStep {
  welcome(OnboardingChapter.dusk),
  reasons(OnboardingChapter.dusk),
  factors(OnboardingChapter.dusk),
  sex(OnboardingChapter.dusk),
  age(OnboardingChapter.dusk),
  consent(OnboardingChapter.dusk),
  health(OnboardingChapter.dusk),
  sleepSoFar(OnboardingChapter.dusk),
  watch(OnboardingChapter.dusk),
  tourNight(OnboardingChapter.stars),
  listening(OnboardingChapter.stars),
  smartWake(OnboardingChapter.stars),
  tourMorning(OnboardingChapter.stars),
  firstMix(OnboardingChapter.stars),
  bedtimeNudge(OnboardingChapter.stars),
  // After the nudge, before the plan is built (Studio › G2 B).
  location(OnboardingChapter.stars),
  buildingPlan(OnboardingChapter.stars),
  planSummary(OnboardingChapter.dawn),
  signIn(OnboardingChapter.dawn);

  const OnboardingStep(this.chapter);

  final OnboardingChapter chapter;
}

/// Steps whose feature is not built yet: First mix comes with the sounds
/// (feature 13), the location ask with sun times (feature 22). Each leaves
/// this set when its feature lands.
const _notBuilt = {OnboardingStep.firstMix, OnboardingStep.location};

/// The steps shown, in order: Watch is left out when Health found a watch
/// ([OnboardingAnswers.watchFound]), the bedtime nudge when notifications
/// are allowed (the reminder is then on by itself; Studio › R5 B).
List<OnboardingStep> onboardingSteps({
  required bool watchFound,
  required bool notificationsAllowed,
}) => [
  for (final step in OnboardingStep.values)
    if (!_notBuilt.contains(step) &&
        !(step == OnboardingStep.watch && watchFound) &&
        !(step == OnboardingStep.bedtimeNudge && notificationsAllowed))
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

/// Where the flow stands: the step to resume on, and whether it is done.
class OnboardingProgress extends Equatable {
  const OnboardingProgress({
    this.step = OnboardingStep.welcome,
    this.done = false,
  });

  final OnboardingStep step;
  final bool done;

  @override
  List<Object?> get props => [step, done];
}

/// Onboarding as kept on the device. A fresh one, at Welcome and not done,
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
