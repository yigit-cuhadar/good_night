import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import '../../night/domain/night.dart';

/// How a night reads on the screens that show it.
extension NightFigures on Night {
  /// Stages to draw: a phone night's unless it is low signal or short,
  /// otherwise a wearable's when it gave light, deep or REM.
  bool get hasStages => source == NightSource.phone
      ? !lowSignal && !short
      : timeline.any(
          (s) => const {
            NightStage.light,
            NightStage.deep,
            NightStage.rem,
          }.contains(s.stage),
        );

  /// A wearable measured it: a health or merged night.
  bool get fromWearable =>
      source == NightSource.health || source == NightSource.merged;

  /// What measured a wearable's night: "Apple Watch", or the health store
  /// when it named nothing.
  String get wearableName => sourceName ?? healthSourceName;

  /// Where the night came from and what it holds: "Phone · stages
  /// estimated", "Manual · times only", "Apple Watch · via Apple Health".
  String get sourceNote => switch (source) {
    NightSource.phone when lowSignal => 'Phone · times only, no stages',
    NightSource.phone when !hasStages => 'Phone · times only',
    NightSource.phone => 'Phone · stages estimated',
    NightSource.manual => 'Manual · times only',
    NightSource.health || NightSource.merged =>
      '${sourceName == null ? healthSourceName : '$sourceName · via $healthSourceName'}'
          '${hasStages ? '' : ' · times only'}',
  };

  /// "Friday night", from the evening it began.
  String get title => nightTitle(localStart);

  /// [title] for a night begun in the six days before [now] or on its
  /// day; "Tuesday 24 Nov" for an older one, whose weekday alone would
  /// not say which.
  String titleOn(DateTime now) {
    final began = localStart;
    final daysAgo = DateTime.utc(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime.utc(began.year, began.month, began.day)).inDays;
    return daysAgo < 7
        ? title
        : '${_weekdays[began.weekday - 1]} ${gnFormatShortDate(began)}';
  }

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
      // A wearable's unstaged sleep has no lane: it leaves a gap.
      SleepSegment(switch (s.stage) {
        NightStage.awake => SleepStage.awake,
        NightStage.light => SleepStage.light,
        NightStage.deep => SleepStage.deep,
        NightStage.rem => SleepStage.rem,
        NightStage.asleep || NightStage.unknown => null,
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
    '${_weekdays[localStart.weekday - 1]} night';

const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

TimeOfDay clockOf(DateTime local) =>
    TimeOfDay(hour: local.hour, minute: local.minute);

/// "23:40" on the phone's clock.
String formatClock(BuildContext context, DateTime local) =>
    gnFormatTime(clockOf(local), use24h: gnUse24h(context));
