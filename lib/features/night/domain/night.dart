import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart' show SleepScore;
import 'package:forge_sun/sun.dart';

import 'night_tag.dart';

/// Where a night's measurement came from: the phone, the health store (a
/// wearable), both (merged: the wearable's stages, the phone's sounds), or
/// the user's hands.
enum NightSource { phone, health, merged, manual }

/// A stage of a night's timeline. The phone measures awake, light and
/// deep; a wearable adds REM, and [asleep] where it gave no stage.
/// [unknown] was not measured (a pause, or no data) and leaves a gap.
enum NightStage { awake, light, deep, rem, asleep, unknown }

/// The day a night waking at [localWake] belongs to, as a UTC midnight:
/// the date of the wake, or the next one for a wake after 18:00, so an
/// evening nap and the night after it are one day apart (forge_health's
/// `nightWindow`). [localWake]'s own fields are read as the local clock.
DateTime nightDay(DateTime localWake) {
  final w = localWake;
  final evening =
      w.hour > 18 ||
      w.hour == 18 && (w.minute > 0 || w.second > 0 || w.millisecond > 0);
  return DateTime.utc(w.year, w.month, w.day + (evening ? 1 : 0));
}

/// Whether the spans [a] and [b] are the same sleep: they overlap for at
/// least half of the shorter one.
bool sameSleep((DateTime, DateTime) a, (DateTime, DateTime) b) {
  final (aStart, aEnd) = a;
  final (bStart, bEnd) = b;
  final from = aStart.isAfter(bStart) ? aStart : bStart;
  final to = aEnd.isBefore(bEnd) ? aEnd : bEnd;
  final overlap = to.difference(from);
  final aLength = aEnd.difference(aStart);
  final bLength = bEnd.difference(bStart);
  final shorter = aLength < bLength ? aLength : bLength;
  return overlap > Duration.zero && overlap * 2 >= shorter;
}

/// The minutes asleep from which a night stands against a session the phone
/// could not measure ([Night.lowSignal]), and a wearable's against any of the
/// same sleep ([Night.pieceOf]), however long that one ran.
const _standsFrom = 180;

/// Which of a day's two nights of other sleep ([Night.overlapsMostly])
/// stays, whole: the one with more minutes asleep, however each was
/// measured, and [held], the one the day holds, when they are as long. The
/// health store's never takes the place of one the user edited, nor a
/// session the phone could not measure, all of whose minutes count, of one
/// it did or the user added from [_standsFrom]. Nor does the health store's
/// take a day it is not of on the other's clock: it is filed by the clock
/// where it is read, which a flight moves.
Night longerNight(Night held, Night other) {
  if (held.edited && other.source == NightSource.health) return held;
  if (other.edited && held.source == NightSource.health) return other;
  if (_ofAnotherDay(other, on: held)) return held;
  if (_ofAnotherDay(held, on: other)) return other;
  if (held.lowSignal != other.lowSignal) {
    final sure = held.lowSignal ? other : held;
    if (sure.minutesAsleep >= _standsFrom) return sure;
  }
  return other.minutesAsleep > held.minutesAsleep ? other : held;
}

bool _ofAnotherDay(Night night, {required Night on}) =>
    night.source == NightSource.health &&
    nightDay(night.end.add(on.endOffset)) != on.day;

/// A stretch of one [NightStage], in UTC.
class NightSegment extends Equatable {
  const NightSegment(this.start, this.end, this.stage);

  final DateTime start;
  final DateTime end;
  final NightStage stage;

  @override
  List<Object?> get props => [start, end, stage];
}

/// What a score means, in four bands: poor under 60, fair from 60, good
/// from 80, great from 90.
enum ScoreBand {
  poor,
  fair,
  good,
  great;

  static ScoreBand of(int score) => switch (score) {
    >= 90 => great,
    >= 80 => good,
    >= 60 => fair,
    _ => poor,
  };
}

/// A tracked night's alarm: the set time, its smart window (null for
/// none), when it first rang (null when it never did) and its snoozes.
class WakeAlarm extends Equatable {
  const WakeAlarm({
    required this.at,
    this.window,
    this.rangAt,
    this.snoozes = 0,
  });

  final DateTime at;
  final Duration? window;
  final DateTime? rangAt;
  final int snoozes;

  @override
  List<Object?> get props => [at, window, rangAt, snoozes];
}

/// What a phone night heard, kept in its summary so a night restored
/// without its events still has it: minutes of snoring, coughs, stretches
/// of talking, and the mean sound level in dBFS of its epochs without the
/// app's own sounds (null without any).
class SoundSummary extends Equatable {
  const SoundSummary({
    required this.snoringMinutes,
    required this.coughs,
    required this.talking,
    this.meanNoise,
  });

  final int snoringMinutes;
  final int coughs;
  final int talking;
  final double? meanNoise;

  @override
  List<Object?> get props => [snoringMinutes, coughs, talking, meanNoise];
}

/// A month that holds at least one night.
typedef NightMonth = ({int year, int month});

/// When the app's sounds played during a night, in UTC, as cut to it.
typedef SoundsPlayed = ({DateTime from, DateTime to});

/// One night's summary. A manual night has only its times, duration and
/// a partial score; the other values are null and its timeline is empty.
class Night extends Equatable {
  const Night({
    required this.day,
    required this.start,
    required this.startOffset,
    required this.end,
    required this.endOffset,
    required this.source,
    required this.minutesAsleep,
    this.minutesAwakeAfterOnset,
    this.latencyMinutes,
    this.awakenings,
    this.efficiency,
    this.awakeMinutes,
    this.lightMinutes,
    this.deepMinutes,
    this.remMinutes,
    this.timeline = const [],
    required this.score,
    required this.scoreVersion,
    this.edited = false,
    this.interrupted = false,
    this.lowSignal = false,
    this.alarm,
    this.sounds,
    this.mood,
    this.note,
    this.reportSeen = false,
    this.restored = false,
    this.sourceName,
    this.phoneStart,
    this.sunrise,
    this.sunset,
    this.civilDawn,
    this.civilDusk,
    this.tags = const {},
    this.soundsPlayed = const [],
    required this.updatedAt,
  });

  /// A phone night shorter than this is too short to measure: it keeps its
  /// times and has no score.
  static const shortest = Duration(minutes: 20);

  /// The local date of the final wake, as a UTC midnight. One night a day.
  final DateTime day;

  /// Start and end in UTC, with the UTC offsets in force at each: local
  /// clock time is the instant plus its offset.
  final DateTime start;
  final Duration startOffset;
  final DateTime end;
  final Duration endOffset;

  final NightSource source;
  final int minutesAsleep;
  final int? minutesAwakeAfterOnset;
  final int? latencyMinutes;
  final int? awakenings;

  /// Minutes asleep over minutes in bed, 0-1.
  final double? efficiency;
  final int? awakeMinutes;
  final int? lightMinutes;
  final int? deepMinutes;

  /// A wearable's only: the phone never sees REM.
  final int? remMinutes;
  final List<NightSegment> timeline;

  /// Its [SleepScore.partial] is the night's partial flag.
  final SleepScore score;
  final int scoreVersion;
  final bool edited;
  final bool interrupted;
  final bool lowSignal;

  /// The alarm set for a tracked night; null without one.
  final WakeAlarm? alarm;

  /// What a phone night heard; null for a night the phone did not listen
  /// to.
  final SoundSummary? sounds;

  /// The morning check-in: how the night felt, 1 (awful) to 5 (great), and
  /// a note; null until checked in.
  final int? mood;
  final String? note;

  /// The report was opened once, so it no longer replays the night.
  final bool reportSeen;

  /// The night came from the cloud backup: its sound events are not on
  /// this device, only its kept clips. Device only.
  final bool restored;

  /// What measured a health or merged night, as the health store names
  /// it ("Apple Watch"); null for the phone's and manual nights.
  final String? sourceName;

  /// When the phone's session of a merged night began, so recovery knows
  /// that night's log; null for other nights.
  final DateTime? phoneStart;

  /// The sunrise and sunset of [day] where the night was kept, in UTC;
  /// null in polar day or night or before any place was known.
  final DateTime? sunrise;
  final DateTime? sunset;

  /// The civil dawn and dusk of [day] where the night was kept, in UTC;
  /// null when the sun never gets that low or high, before any place was
  /// known, or for a night kept before they were.
  final DateTime? civilDawn;
  final DateTime? civilDusk;

  /// What the user said went with the night.
  final Set<NightTag> tags;

  /// When the app's sounds played during a tracked night, in order: the
  /// night's sounds were not listened for then.
  final List<SoundsPlayed> soundsPlayed;
  final DateTime updatedAt;

  /// When the phone's session that heard this night began, as its log
  /// has it; null for a night the phone did not hear.
  DateTime? get session => source == NightSource.phone ? start : phoneStart;

  /// Whether the night shows its score: not when the app was killed during
  /// it (its wake time is unknown) nor when a phone night was too short.
  bool get scored => !interrupted && !short;

  /// Whether the app's sounds played through the whole night, give or
  /// take a minute or, on a night under 20 minutes, a twentieth of it.
  /// The Sounds card also asks that nothing was heard.
  bool get soundsPlayedAllNight {
    final length = end.difference(start);
    final slack = length ~/ 20 < _soundsSlack ? length ~/ 20 : _soundsSlack;
    var heardFrom = start;
    for (final p in soundsPlayed) {
      if (p.from.difference(heardFrom) > slack) return false;
      if (p.to.isAfter(heardFrom)) heardFrom = p.to;
    }
    return end.difference(heardFrom) <= slack;
  }

  static const _soundsSlack = Duration(minutes: 1);

  /// A phone night under [shortest]: kept only by its times.
  bool get short =>
      source == NightSource.phone && end.difference(start) < shortest;

  /// [start] and [end] on the local clock, as UTC values whose fields are
  /// the wall-clock time.
  DateTime get localStart => start.add(startOffset);
  DateTime get localEnd => end.add(endOffset);

  /// This night with the morning check-in; an empty [note] is none.
  Night withCheckIn({
    required int mood,
    required String? note,
    required DateTime updatedAt,
  }) => _copy(
    mood: mood,
    note: note == null || note.trim().isEmpty ? null : note.trim(),
    reportSeen: reportSeen,
    updatedAt: updatedAt,
  );

  Night withTags(Set<NightTag> tags, {required DateTime updatedAt}) => _copy(
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    updatedAt: updatedAt,
    tags: tags,
  );

  /// The longest note the backup takes, in UTF-16 units ([String.length]),
  /// as `firestore.rules` counts.
  static const maxNote = 2000;

  /// [note] cut to [maxNote], never through a surrogate pair.
  static String cutNote(String note) {
    if (note.length <= maxNote) return note;
    final splits = note.codeUnitAt(maxNote - 1) & 0xFC00 == 0xD800;
    return note.substring(0, splits ? maxNote - 1 : maxNote);
  }

  /// This night with what the user said of its day's [other] night: its
  /// tags, and its check-in when this one has none. This very night when
  /// that adds nothing.
  Night withSaidOf(Night other, {required DateTime updatedAt}) {
    final checkIn = mood == null && other.mood != null;
    if (!checkIn && tags.containsAll(other.tags)) return this;
    return _copy(
      mood: checkIn ? other.mood : mood,
      note: checkIn ? other.note : note,
      reportSeen: reportSeen,
      tags: {...tags, ...other.tags},
      updatedAt: updatedAt,
    );
  }

  /// This night with when the app's sounds played, cut to it. Past
  /// [maxSoundsPlayed] spans, the two with the shortest gap between them
  /// join, as `firestore.rules` allows no more.
  Night withSoundsPlayed(List<SoundsPlayed> played) {
    final kept = [
      for (final p in played)
        if (p.to.isAfter(start) && p.from.isBefore(end))
          (
            from: p.from.isBefore(start) ? start : p.from,
            to: p.to.isAfter(end) ? end : p.to,
          ),
    ];
    while (kept.length > maxSoundsPlayed) {
      var join = 0;
      for (var i = 1; i < kept.length - 1; i++) {
        if (kept[i + 1].from.difference(kept[i].to) <
            kept[join + 1].from.difference(kept[join].to)) {
          join = i;
        }
      }
      kept.replaceRange(join, join + 2, [
        (from: kept[join].from, to: kept[join + 1].to),
      ]);
    }
    return _copy(
      mood: mood,
      note: note,
      reportSeen: reportSeen,
      updatedAt: updatedAt,
      soundsPlayed: kept,
    );
  }

  /// The most [soundsPlayed] spans a night keeps; `firestore.rules` checks
  /// as many.
  static const maxSoundsPlayed = 8;

  Night withReportSeen() =>
      _copy(mood: mood, note: note, reportSeen: true, updatedAt: updatedAt);

  /// This night, as the cloud backup gave it, with what only the device
  /// knows of its day's night [local]: the report's flag and whether it
  /// was restored. Without one of the same sleep, or with sounds it did not
  /// hear, it is a restored night.
  Night onDevice(Night? local) {
    final same = local != null && overlapsMostly(local) ? local : null;
    return _copy(
      mood: mood,
      note: note,
      reportSeen: same?.reportSeen ?? false,
      restored:
          same == null ||
          same.restored ||
          sounds != null && same.sounds == null,
      updatedAt: updatedAt,
    );
  }

  /// This wearable night (source health) with what [kept], the night its
  /// day held, adds to a measurement: the alarm, sounds, check-in and
  /// report flag, its day's sun and its tags, with this night's. Merged
  /// when [kept] heard the night, health otherwise.
  Night keeping(Night kept, {required DateTime updatedAt}) => Night(
    day: day,
    start: start,
    startOffset: startOffset,
    end: end,
    endOffset: endOffset,
    source: kept.sounds == null ? NightSource.health : NightSource.merged,
    minutesAsleep: minutesAsleep,
    minutesAwakeAfterOnset: minutesAwakeAfterOnset,
    latencyMinutes: latencyMinutes,
    awakenings: awakenings,
    efficiency: efficiency,
    awakeMinutes: awakeMinutes,
    lightMinutes: lightMinutes,
    deepMinutes: deepMinutes,
    remMinutes: remMinutes,
    timeline: timeline,
    score: score,
    scoreVersion: scoreVersion,
    alarm: kept.alarm,
    sounds: kept.sounds,
    mood: kept.mood ?? mood,
    note: kept.mood == null ? note : kept.note,
    reportSeen: kept.reportSeen || reportSeen,
    restored: kept.restored,
    sourceName: sourceName,
    phoneStart: kept.session,
    sunrise: kept.sunrise ?? sunrise,
    sunset: kept.sunset ?? sunset,
    civilDawn: kept.sunrise == null ? civilDawn : kept.civilDawn,
    civilDusk: kept.sunrise == null ? civilDusk : kept.civilDusk,
    tags: {...tags, ...kept.tags},
    soundsPlayed: kept.soundsPlayed,
    updatedAt: updatedAt,
  );

  /// Whether this night and [other] are the same sleep: they overlap for at
  /// least half of the shorter one. A nap or a mistaken Start on a day
  /// whose night was measured elsewhere is not.
  bool overlapsMostly(Night other) =>
      sameSleep((start, end), (other.start, other.end));

  /// Whether this wearable's night is only a piece of the phone's [session]
  /// of the same sleep: under half of it, as the watch was taken off or has
  /// not given the rest yet. One of three hours or more asleep is a night:
  /// the session went on without it, Stop forgotten.
  bool pieceOf(Night session) =>
      minutesAsleep < _standsFrom &&
      end.difference(start) * 2 < session.end.difference(session.start);

  /// Whether [other] holds the same measurement: its times, timeline and
  /// source.
  bool sameMeasurement(Night other) =>
      start == other.start &&
      end == other.end &&
      sourceName == other.sourceName &&
      timeline.length == other.timeline.length &&
      [
        for (var i = 0; i < timeline.length; i++)
          timeline[i] == other.timeline[i],
      ].every((same) => same);

  Night withAlarm(WakeAlarm? alarm) => _copy(
    alarm: () => alarm,
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    updatedAt: updatedAt,
  );

  /// This night with [sun]'s sunrise, sunset, civil dawn and civil dusk.
  Night withSun(SunDay? sun) => _copy(
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    updatedAt: updatedAt,
    sun: () => sun,
  );

  Night _copy({
    WakeAlarm? Function()? alarm,
    SunDay? Function()? sun,
    Set<NightTag>? tags,
    List<SoundsPlayed>? soundsPlayed,
    required int? mood,
    required String? note,
    required bool reportSeen,
    bool? restored,
    required DateTime updatedAt,
  }) => Night(
    day: day,
    start: start,
    startOffset: startOffset,
    end: end,
    endOffset: endOffset,
    source: source,
    minutesAsleep: minutesAsleep,
    minutesAwakeAfterOnset: minutesAwakeAfterOnset,
    latencyMinutes: latencyMinutes,
    awakenings: awakenings,
    efficiency: efficiency,
    awakeMinutes: awakeMinutes,
    lightMinutes: lightMinutes,
    deepMinutes: deepMinutes,
    remMinutes: remMinutes,
    timeline: timeline,
    score: score,
    scoreVersion: scoreVersion,
    edited: edited,
    interrupted: interrupted,
    lowSignal: lowSignal,
    alarm: alarm == null ? this.alarm : alarm(),
    sounds: sounds,
    mood: mood,
    note: note,
    reportSeen: reportSeen,
    restored: restored ?? this.restored,
    sourceName: sourceName,
    phoneStart: phoneStart,
    sunrise: sun == null ? sunrise : sun()?.sunrise,
    sunset: sun == null ? sunset : sun()?.sunset,
    civilDawn: sun == null ? civilDawn : sun()?.civilDawn,
    civilDusk: sun == null ? civilDusk : sun()?.civilDusk,
    tags: tags ?? this.tags,
    soundsPlayed: soundsPlayed ?? this.soundsPlayed,
    updatedAt: updatedAt,
  );

  @override
  List<Object?> get props => [
    day,
    start,
    startOffset,
    end,
    endOffset,
    source,
    minutesAsleep,
    minutesAwakeAfterOnset,
    latencyMinutes,
    awakenings,
    efficiency,
    awakeMinutes,
    lightMinutes,
    deepMinutes,
    remMinutes,
    timeline,
    score,
    scoreVersion,
    edited,
    interrupted,
    lowSignal,
    alarm,
    sounds,
    mood,
    note,
    reportSeen,
    restored,
    sourceName,
    phoneStart,
    sunrise,
    sunset,
    civilDawn,
    civilDusk,
    tags,
    soundsPlayed,
    updatedAt,
  ];
}
