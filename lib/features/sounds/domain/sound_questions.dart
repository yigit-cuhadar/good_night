import 'sound_event.dart';
import 'sound_groups.dart';

/// How many of a night's sounds the report asks about, at most.
const soundQuestionCount = 3;

/// The sounds of a night's [events] (night order) the report asks about,
/// least sure first: of each row of the list ([groupSounds]) with a named
/// kind, its playable sound the classifier was least sure of; of those, the
/// [soundQuestionCount] least sure, and of them the ones not answered yet.
/// Answered ones still count, so a night asks at most that many, ever.
/// Noise records no confidence, so it is never asked about.
List<SoundEvent> soundQuestions(List<SoundEvent> events) {
  final candidates = [
    for (final group in groupSounds(events))
      if (group.kind != SoundKind.noise) ?_leastSure(group),
  ]..sort((a, b) => a.confidence!.compareTo(b.confidence!));
  return [
    for (final e in candidates.take(soundQuestionCount))
      if (e.label == null) e,
  ];
}

SoundEvent? _leastSure(SoundGroup group) {
  SoundEvent? least;
  for (final e in group.clips) {
    if (e.confidence == null) continue;
    if (least == null || e.confidence! < least.confidence!) least = e;
  }
  return least;
}
