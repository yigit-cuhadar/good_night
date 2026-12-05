import 'package:flutter/foundation.dart';
import 'package:forge_sleep/forge_sleep.dart' as sleep;
import 'package:material_ui/material_ui.dart';

import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';

/// How a night reads on the screens that show it.
extension NightFigures on Night {
  /// Stages to draw: a phone night's unless it is low signal or short,
  /// otherwise only those its timeline holds.
  bool get hasStages => source == NightSource.phone
      ? !lowSignal && !short
      : timeline.any((s) => s.stage != sleep.SleepStage.unknown);

  /// Where the night came from and what it holds: "Phone · stages
  /// estimated", "Manual · times only".
  String get sourceNote => switch (source) {
    NightSource.phone when lowSignal => 'Phone · times only, no stages',
    NightSource.phone when !hasStages => 'Phone · times only',
    NightSource.phone => 'Phone · stages estimated',
    NightSource.manual => 'Manual · times only',
    NightSource.health || NightSource.merged =>
      hasStages ? healthSourceName : '$healthSourceName · times only',
  };

  /// "Friday night", from the evening it began.
  String get title => nightTitle(localStart);

  /// Good nights make Puff happy; a poor, broken or short one concerned.
  PuffState get puff => scored && ScoreBand.of(score.total) != ScoreBand.poor
      ? PuffState.happy
      : PuffState.concerned;

  /// The score's word, or Partial for a partial score.
  String get scoreWord => score.partial
      ? 'Partial'
      : switch (ScoreBand.of(score.total)) {
          ScoreBand.poor => 'Poor',
          ScoreBand.fair => 'Fair',
          ScoreBand.good => 'Good',
          ScoreBand.great => 'Great',
        };

  GnScoreRing ring(GnScoreRingSize size) => scored
      ? GnScoreRing(score: score.total, word: scoreWord, size: size)
      : GnScoreRing(
          score: null,
          emptyReason: interrupted ? 'Partial' : 'Too short',
          size: size,
        );

  List<SleepSegment> get segments => [
    for (final s in timeline)
      SleepSegment(switch (s.stage) {
        sleep.SleepStage.awake => SleepStage.awake,
        sleep.SleepStage.light => SleepStage.light,
        sleep.SleepStage.deep => SleepStage.deep,
        sleep.SleepStage.unknown => null,
      }, s.end.difference(s.start)),
  ];
}

/// The platform's health store.
String get healthSourceName => switch (defaultTargetPlatform) {
  TargetPlatform.iOS || TargetPlatform.macOS => 'Apple Health',
  _ => 'Health Connect',
};

/// "Friday night", for a night that began at [localStart].
String nightTitle(DateTime localStart) =>
    '${const ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'][localStart.weekday - 1]} night';

TimeOfDay clockOf(DateTime local) =>
    TimeOfDay(hour: local.hour, minute: local.minute);

/// "23:40" on the phone's clock.
String formatClock(BuildContext context, DateTime local) =>
    gnFormatTime(clockOf(local), use24h: gnUse24h(context));
