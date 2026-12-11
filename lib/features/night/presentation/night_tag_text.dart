import '../../../core/l10n/l10n.dart';
import '../domain/night_tag.dart';

/// "Late caffeine", as the tag's chip reads.
String tagLabel(NightTag tag) {
  final l10n = currentLocalizations();
  return switch (tag) {
    NightTag.caffeineLate => l10n.nightTagCaffeineLate,
    NightTag.alcohol => l10n.nightTagAlcohol,
    NightTag.lateMeal => l10n.nightTagLateMeal,
    NightTag.exercise => l10n.nightTagExercise,
    NightTag.stress => l10n.nightTagStress,
    NightTag.screenInBed => l10n.nightTagScreenInBed,
    NightTag.nap => l10n.nightTagNap,
    NightTag.unwell => l10n.nightTagUnwell,
  };
}
