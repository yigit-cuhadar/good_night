import 'package:forge_core/forge_core.dart';

import '../../night/domain/sleep_targets.dart';
import '../../profile/domain/profile.dart';

/// Every step of onboarding, in the flow's order (`spec/onboarding.md`). The paywall follows on its own route.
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
    if (!(step == OnboardingStep.watch && watchFound) &&
        !(step == OnboardingStep.bedtimeNudge && notificationsAllowed) &&
        !(step == OnboardingStep.location && locationAllowed))
      step,
];

/// The sex question's answers; [notSaid] is "Prefer not to say".
enum SexAnswer { female, male, notSaid }

/// What is worn to bed, the watch question's answers.
enum WatchAnswer { phoneOnly, appleWatch, other }

/// What onboarding has learned so far; null is not answered yet. Minutes
/// are after local midnight.
class OnboardingAnswers extends Equatable {
  const OnboardingAnswers({
    this.reasons = const {},
    this.factors = const {},
    this.sex,
    this.birthYear,
    this.bedMinute,
    this.wakeMinute,
    this.watch,
    this.watchFound = false,
    this.roomRestDb,
  });

  final Set<SleepReason> reasons;
  final Set<SleepFactor> factors;
  final SexAnswer? sex;

  /// Null: not answered, or the age not said.
  final int? birthYear;
  final int? bedMinute;
  final int? wakeMinute;
  final WatchAnswer? watch;

  /// Health gave the nights from a watch, which answers [watch].
  final bool watchFound;

  /// The room's resting level the listening demo measured, in whole dB.
  final int? roomRestDb;

  /// Whether a watch or band is worn to bed; null until known.
  bool? get wearable => watchFound
      ? true
      : switch (watch) {
          null => null,
          final watch => watch != WatchAnswer.phoneOnly,
        };

  /// The profile these answers make, once bed, wake and [wearable] are
  /// known; sex or age not said is left out of it.
  Profile? get profile {
    final (bed, wake, worn) = (bedMinute, wakeMinute, wearable);
    if (bed == null || wake == null || worn == null) return null;
    return Profile(
      sleepGoalMinutes: targetsFrom(
        bedMinute: bed,
        wakeMinute: wake,
      ).goalMinutes,
      bedMinute: bed,
      wakeMinute: wake,
      reasons: reasons,
      factors: factors,
      wearable: worn,
      sex: switch (sex) {
        SexAnswer.female => Sex.female,
        SexAnswer.male => Sex.male,
        SexAnswer.notSaid || null => null,
      },
      birthYear: birthYear,
    );
  }

  /// The answers [profile] keeps, from another install of the account. The
  /// watch answers stay while they agree with its wearable.
  OnboardingAnswers restoring(Profile profile) => OnboardingAnswers(
    reasons: profile.reasons,
    factors: profile.factors,
    sex: switch (profile.sex) {
      Sex.female => SexAnswer.female,
      Sex.male => SexAnswer.male,
      null => SexAnswer.notSaid,
    },
    birthYear: profile.birthYear,
    bedMinute: profile.bedMinute,
    wakeMinute: profile.wakeMinute,
    watch: wearable == profile.wearable
        ? watch
        : profile.wearable
        ? WatchAnswer.other
        : WatchAnswer.phoneOnly,
    watchFound: wearable == profile.wearable && watchFound,
    roomRestDb: roomRestDb,
  );

  OnboardingAnswers copyWith({
    Set<SleepReason>? reasons,
    Set<SleepFactor>? factors,
    SexAnswer? sex,
    int? Function()? birthYear,
    int? bedMinute,
    int? wakeMinute,
    WatchAnswer? watch,
    bool? watchFound,
    int? roomRestDb,
  }) => OnboardingAnswers(
    reasons: reasons ?? this.reasons,
    factors: factors ?? this.factors,
    sex: sex ?? this.sex,
    birthYear: birthYear != null ? birthYear() : this.birthYear,
    bedMinute: bedMinute ?? this.bedMinute,
    wakeMinute: wakeMinute ?? this.wakeMinute,
    watch: watch ?? this.watch,
    watchFound: watchFound ?? this.watchFound,
    roomRestDb: roomRestDb ?? this.roomRestDb,
  );

  @override
  List<Object?> get props => [
    reasons,
    factors,
    sex,
    birthYear,
    bedMinute,
    wakeMinute,
    watch,
    watchFound,
    roomRestDb,
  ];
}

/// The bed times onboarding offers (D2b A), minutes after
/// midnight: [earliestBed] in the evening to [latestBed] after midnight.
const earliestBed = 20 * 60;
const latestBed = 3 * 60;

/// The usual times the wheels start on: [defaultTargets]' wake and the bed
/// its goal gives.
int get defaultWake => defaultTargets.wakeTime;
int get defaultBed =>
    (defaultTargets.wakeTime - defaultTargets.goalMinutes) % (24 * 60);

bool offersBed(int minute) => minute >= earliestBed || minute <= latestBed;

/// [minute] when it is a bed time offered, or else the nearer end, counted
/// round the clock.
int offeredBed(int minute) {
  if (offersBed(minute)) return minute;
  int apart(int a, int b) {
    final d = (a - b).abs();
    return d < 12 * 60 ? d : 24 * 60 - d;
  }

  return apart(minute, latestBed) <= apart(minute, earliestBed)
      ? latestBed
      : earliestBed;
}

/// [minute] when it is a wake time offered, or else the nearer end.
int offeredWake(int minute) =>
    minute.clamp(UserTargets.earliestWake, UserTargets.latestWake);

/// The targets the usual bed and wake give: the goal is the time between
/// them, across midnight, held to the goals offered
/// ([UserTargets.shortestGoal] to [UserTargets.longestGoal]).
UserTargets targetsFrom({required int bedMinute, required int wakeMinute}) =>
    UserTargets(
      goalMinutes: ((wakeMinute - bedMinute) % (24 * 60)).clamp(
        UserTargets.shortestGoal,
        UserTargets.longestGoal,
      ),
      wakeTime: wakeMinute,
    );

/// The ages the wheel offers, and the one it starts on (Studio ›
/// Onboarding · Age).
const youngestAge = 16;
const oldestAge = 99;
const defaultAge = 31;

/// The birth year kept for [age] in [year], so the age stays true.
int birthYearFor(int age, int year) => year - age;

/// The age the wheel shows for [birthYear] in [year], on the wheel; the
/// default when not answered.
int ageFor(int? birthYear, int year) => birthYear == null
    ? defaultAge
    : (year - birthYear).clamp(youngestAge, oldestAge);

/// How far onboarding is: its steps, then the paywall after sign-in (with
/// the trial step before it), then done. A relaunch returns to the stage it stopped in.
enum OnboardingStage { steps, paywall, done }

/// Where the flow stands: the step to resume on, and the stage.
class OnboardingProgress extends Equatable {
  const OnboardingProgress({
    this.step = OnboardingStep.welcome,
    this.stage = OnboardingStage.steps,
    this.consentOwedBy,
    this.trialStepSeen = false,
  });

  final OnboardingStep step;
  final OnboardingStage stage;

  /// The paywall stage's trial step was passed (Continue): a relaunch
  /// opens the paywall itself.
  final bool trialStepSeen;

  /// The uid of an account signed in to in the flow that had not agreed:
  /// for it the consent is all that is left, and agreeing ends the steps.
  /// Another user ignores it.
  final String? consentOwedBy;

  @override
  List<Object?> get props => [step, stage, consentOwedBy, trialStepSeen];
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
