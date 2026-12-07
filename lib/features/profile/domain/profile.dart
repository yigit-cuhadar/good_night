import 'package:forge_core/forge_core.dart';

/// What brings the user to the app (onboarding's first question).
enum SleepReason {
  fallingAsleep,
  sleepingThrough,
  wakingRested,
  understandingSleep,
  snoring,
}

/// What the user says affects their sleep.
enum SleepFactor {
  stress,
  snoring,
  lateScreens,
  irregularSchedule,
  racingThoughts,
  temperature,
  partner,
  children,
  pet,
  noise,
  bathroomBreaks,
  caffeine,
  alcohol,
}

enum Sex { female, male }

/// The user's onboarding answers and sleep targets, kept in their own
/// cloud data. Minutes are minutes after local midnight.
class Profile extends Equatable {
  const Profile({
    required this.sleepGoalMinutes,
    required this.bedMinute,
    required this.wakeMinute,
    required this.reasons,
    required this.factors,
    required this.wearable,
    this.sex,
    this.birthYear,
  });

  final int sleepGoalMinutes;
  final int bedMinute;
  final int wakeMinute;
  final Set<SleepReason> reasons;
  final Set<SleepFactor> factors;

  /// Whether a watch or band is worn to bed.
  final bool wearable;

  /// Null: not said.
  final Sex? sex;

  /// Null: not said. Kept as the year so the age stays true.
  final int? birthYear;

  @override
  List<Object?> get props => [
    sleepGoalMinutes,
    bedMinute,
    wakeMinute,
    reasons,
    factors,
    wearable,
    sex,
    birthYear,
  ];
}
