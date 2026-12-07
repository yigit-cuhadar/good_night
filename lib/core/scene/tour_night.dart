import '../widgets/sound_glyph.dart';
import '../widgets/stage_chart.dart';

/// The night onboarding's tour shows, Friday 23:40 to Saturday 07:05: the
/// one the night tour measures and the morning report replays (GoodNight
/// Studio › MattressCut, SoundGlyph, ReplaySky).
abstract final class TourNight {
  static const title = 'Friday night';
  static final bed = DateTime(2026, 12, 4, 23, 40);
  static final wake = DateTime(2026, 12, 5, 7, 5);
  static const score = 82;

  static const segments = [
    SleepSegment(SleepStage.awake, Duration(minutes: 14)),
    SleepSegment(SleepStage.light, Duration(minutes: 29)),
    SleepSegment(SleepStage.deep, Duration(minutes: 37)),
    SleepSegment(SleepStage.light, Duration(minutes: 39)),
    SleepSegment(SleepStage.light, Duration(minutes: 26)),
    SleepSegment(SleepStage.deep, Duration(minutes: 26)),
    SleepSegment(SleepStage.light, Duration(minutes: 37)),
    SleepSegment(SleepStage.awake, Duration(minutes: 1)),
    SleepSegment(SleepStage.light, Duration(minutes: 24)),
    SleepSegment(SleepStage.deep, Duration(minutes: 23)),
    SleepSegment(SleepStage.light, Duration(minutes: 22)),
    SleepSegment(SleepStage.light, Duration(minutes: 37)),
    SleepSegment(SleepStage.deep, Duration(minutes: 12)),
    SleepSegment(SleepStage.light, Duration(minutes: 39)),
    SleepSegment(SleepStage.awake, Duration(minutes: 1)),
    SleepSegment(SleepStage.light, Duration(minutes: 29)),
    SleepSegment(SleepStage.light, Duration(minutes: 28)),
    SleepSegment(SleepStage.light, Duration(minutes: 19)),
    SleepSegment(SleepStage.awake, Duration(minutes: 2)),
  ];

  /// Its sounds in the order they rise in the night tour, each with the
  /// minutes after bed it began at and how long it lasted.
  static const sounds = [
    (GnSound.talking, 100, Duration(seconds: 20)),
    (GnSound.snoring, 180, Duration(minutes: 12)),
    (GnSound.cough, 258, Duration(seconds: 5)),
    (GnSound.snoring, 330, Duration(minutes: 8)),
  ];

  /// Minutes from bed to wake.
  static int get minutes => wake.difference(bed).inMinutes;
}
