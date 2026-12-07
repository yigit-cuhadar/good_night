import '../../profile/domain/profile.dart';

/// What the user says about a night, in the order Night setup shows them.
enum NightTag {
  caffeineLate,
  alcohol,
  lateMeal,
  exercise,
  stress,
  screenInBed,
  nap,
  unwell,
}

/// The tag an answer to onboarding's "What affects your sleep" stands for;
/// null for the answers no tag matches.
NightTag? tagOf(SleepFactor factor) => switch (factor) {
  SleepFactor.caffeine => NightTag.caffeineLate,
  SleepFactor.alcohol => NightTag.alcohol,
  SleepFactor.stress => NightTag.stress,
  SleepFactor.lateScreens => NightTag.screenInBed,
  _ => null,
};

/// Every tag, the [picked] ones first, each part in [NightTag]'s order.
List<NightTag> tagOrder(Set<NightTag> picked) => [
  ...NightTag.values.where(picked.contains),
  ...NightTag.values.where((t) => !picked.contains(t)),
];
