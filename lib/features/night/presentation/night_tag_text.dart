import '../domain/night_tag.dart';

/// "Late caffeine", as the tag's chip reads.
String tagLabel(NightTag tag) => switch (tag) {
  NightTag.caffeineLate => 'Late caffeine',
  NightTag.alcohol => 'Alcohol',
  NightTag.lateMeal => 'Late meal',
  NightTag.exercise => 'Exercise',
  NightTag.stress => 'Stress',
  NightTag.screenInBed => 'Screen in bed',
  NightTag.nap => 'Nap',
  NightTag.unwell => 'Unwell',
};
