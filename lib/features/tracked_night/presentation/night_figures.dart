import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart' show toBeginningOfSentenceCase;

import '../../../core/l10n/l10n.dart';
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
  String get sourceNote {
    final l10n = currentLocalizations();
    return switch (source) {
      NightSource.phone when lowSignal => l10n.trackedNightSourcePhoneLowSignal,
      NightSource.phone when !hasStages => l10n.trackedNightSourcePhoneTimes,
      NightSource.phone => l10n.trackedNightSourcePhoneStages,
      NightSource.manual => l10n.trackedNightSourceManual,
      NightSource.health || NightSource.merged => switch ((
        sourceName,
        hasStages,
      )) {
        (null, true) => healthSourceName,
        (null, false) => l10n.trackedNightSourceHealthTimes(healthSourceName),
        (final watch?, true) => l10n.trackedNightSourceWatch(
          watch,
          healthSourceName,
        ),
        (final watch?, false) => l10n.trackedNightSourceWatchTimes(
          watch,
          healthSourceName,
        ),
      },
    };
  }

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
        : currentLocalizations().trackedNightOlderTitle(
            gnFormatWeekday(began),
            gnFormatShortDate(began),
          );
  }

  /// Good nights make Puff happy; a poor, broken or short one concerned.
  PuffState get puff => scored && ScoreBand.of(score.total) != ScoreBand.poor
      ? PuffState.happy
      : PuffState.concerned;

  /// The score's word, or Partial for a partial score.
  String get scoreWord {
    final l10n = currentLocalizations();
    return score.partial
        ? l10n.trackedNightScorePartial
        : switch (ScoreBand.of(score.total)) {
            ScoreBand.poor => l10n.trackedNightScorePoor,
            ScoreBand.fair => l10n.trackedNightScoreFair,
            ScoreBand.good => l10n.trackedNightScoreGood,
            ScoreBand.great => l10n.trackedNightScoreGreat,
          };
  }

  GnScoreRing ring(GnScoreRingSize size) => scored
      ? GnScoreRing(score: score.total, word: scoreWord, size: size)
      : GnScoreRing(
          score: null,
          emptyReason: interrupted
              ? currentLocalizations().trackedNightScorePartial
              : currentLocalizations().trackedNightScoreTooShort,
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

/// "Friday night", for a night that began at [localStart]; capitalized,
/// as a title is, where the language writes its weekdays lowercase
/// ("fredagsnatt").
String nightTitle(DateTime localStart) {
  final l10n = currentLocalizations();
  return toBeginningOfSentenceCase(
    l10n.trackedNightTitle(gnFormatWeekday(localStart)),
    l10n.localeName,
  );
}

TimeOfDay clockOf(DateTime local) =>
    TimeOfDay(hour: local.hour, minute: local.minute);

/// "23:40" on the phone's clock.
String formatClock(BuildContext context, DateTime local) =>
    gnFormatTime(clockOf(local), use24h: gnUse24h(context));
