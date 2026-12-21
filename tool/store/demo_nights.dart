import 'dart:math' as math;

import 'package:forge_health/domain.dart' show SleepVitals;
import 'package:forge_sleep/forge_sleep.dart'
    show SleepConstants, SleepTargets, fullScore;
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/night/domain/sleep_targets.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';

/// The demo user's targets: seven hours, up at 07:00.
const demoTargets = UserTargets(goalMinutes: 7 * 60, wakeTime: 7 * 60);

/// One demo night with its sounds and, for a watch night, its vitals.
/// [clips] pairs each event's clip name with the base clip it copies.
typedef DemoNight = ({
  Night night,
  List<SoundEvent> events,
  Map<String, String> clips,
  SleepVitals? vitals,
});

/// The store screenshots' demo: [count] nights ending on the morning of
/// [today] (a local date), on a clock [offset] ahead of UTC, at [place].
/// The same nights on every day it runs, each made from its place counted
/// back from the newest and never from its date or weekday, so only the
/// dates move: scores that vary and climb over the weeks,
/// phone stages (awake, light, deep), a watch night now and then with REM
/// and vitals, snoring, coughs and talking with clips on the latest
/// [withClips] nights, tags the factors can compare and a mood each
/// morning. Base clips are `snore1`..`snore3`, `cough1`, `cough2`,
/// `talk1` and `noise1` (`tool/store/clips.py`).
List<DemoNight> demoNights({
  required DateTime today,
  required Duration offset,
  required ({double latitude, double longitude}) place,
  int count = 36,
  int withClips = 10,
}) {
  final rng = math.Random(20261216);
  final targets = SleepTargets(
    goalMinutes: demoTargets.goalMinutes,
    bedTime: 23 * 60 + 30, // the wake, less the smart window and the goal
    wakeTime: demoTargets.wakeTime,
  );
  final nights = <DemoNight>[];
  for (var back = count - 1; back >= 0; back--) {
    // Not every night is tracked: a few gaps, never in the last week.
    if (back > 7 && back % 9 == 4) continue;
    final day = DateTime.utc(today.year, today.month, today.day - back);
    final progress = 1 - back / (count - 1); // 0 the oldest, 1 last night
    final last = back == 0;
    final watch = !last && const {3, 11, 19, 26}.contains(back);
    final tags = _tags(back);
    nights.add(
      _night(
        day: day,
        back: back,
        offset: offset,
        place: place,
        targets: targets,
        progress: progress,
        tags: tags,
        watch: watch,
        last: last,
        clips: back < withClips,
        rng: rng,
      ),
    );
  }
  return nights;
}

/// Tags the factors card can compare: each of these on at least five
/// nights and off on five, with an effect the nights below give them.
Set<NightTag> _tags(int back) {
  if (back == 0) return {NightTag.exercise};
  // A week's rhythm that ends on a Sunday whatever the newest night's
  // own weekday is.
  final weekday = 7 - back % 7;
  return {
    if (weekday == DateTime.monday ||
        weekday == DateTime.wednesday ||
        weekday == DateTime.saturday && back.isEven)
      NightTag.exercise,
    if (back % 5 == 2 || back % 7 == 6) NightTag.caffeineLate,
    if (weekday == DateTime.friday || weekday == DateTime.saturday && back > 10)
      NightTag.alcohol,
    if (back % 6 == 1 && back > 2) NightTag.stress,
    if (back % 4 == 3) NightTag.screenInBed,
  };
}

DemoNight _night({
  required DateTime day,
  required int back,
  required Duration offset,
  required ({double latitude, double longitude}) place,
  required SleepTargets targets,
  required double progress,
  required Set<NightTag> tags,
  required bool watch,
  required bool last,
  required bool clips,
  required math.Random rng,
}) {
  double jitter(double spread) => (rng.nextDouble() * 2 - 1) * spread;
  final caffeine = tags.contains(NightTag.caffeineLate);
  final alcohol = tags.contains(NightTag.alcohol);
  final exercise = tags.contains(NightTag.exercise);
  final stress = tags.contains(NightTag.stress);
  final screen = tags.contains(NightTag.screenInBed);

  // Bed drifts from about 00:05 to 22:50 over the weeks; the alarm's smart
  // window ends at 07:00 and it rings in its lightest moment.
  var bed = (23 * 60 + 50 - 55 * progress + jitter(18)).round();
  if (screen) bed += 20;
  if (alcohol) bed += 25;
  if (last) bed = 22 * 60 + 58;
  var latency = (28 - 10 * progress + jitter(6)).round();
  if (caffeine) latency += 18;
  if (stress) latency += 14;
  if (screen) latency += 8;
  if (last) latency = 19;
  latency = latency.clamp(4, 70);
  var rang = (7 * 60 - 3 - rng.nextInt(26)).round();
  if (last) rang = 6 * 60 + 41;
  final wakeUp = rang + 2 + rng.nextInt(4); // out of bed a few minutes later
  final bedLocal = DateTime.utc(
    day.year,
    day.month,
    day.day,
  ).add(Duration(minutes: bed - 24 * 60));
  final wakeLocal = DateTime.utc(
    day.year,
    day.month,
    day.day,
  ).add(Duration(minutes: wakeUp));
  final inBed = wakeLocal.difference(bedLocal).inMinutes;

  // Minute by minute: awake until onset, then cycles of light and deep
  // (and REM on a watch night), broken by a few awakenings.
  final minutes = List.filled(inBed, NightStage.light);
  for (var m = 0; m < latency; m++) {
    minutes[m] = NightStage.awake;
  }
  var deepFactor = 0.75 + 0.3 * progress + jitter(.12);
  if (exercise) deepFactor += .25;
  if (alcohol) deepFactor -= .3;
  var at = latency;
  var cycle = 0;
  while (at < inBed - 8) {
    final length = 85 + rng.nextInt(20);
    final deep = (math.max(0, 30 - 8 * cycle) * deepFactor + jitter(5))
        .round()
        .clamp(0, 60);
    final rem = watch ? (12 + 7 * cycle + jitter(4)).round().clamp(6, 40) : 0;
    final deepFrom = at + 14 + rng.nextInt(10);
    for (var m = deepFrom; m < deepFrom + deep && m < inBed; m++) {
      minutes[m] = NightStage.deep;
    }
    for (var m = at + length - rem; m < at + length && m < inBed; m++) {
      if (m > deepFrom + deep) minutes[m] = NightStage.rem;
    }
    at += length;
    cycle++;
  }
  var wakes = (4.6 - 1.6 * progress + jitter(.8)).round();
  if (alcohol) wakes += 2;
  if (stress) wakes += 1;
  if (last) wakes = 3;
  for (var i = 0; i < wakes; i++) {
    final from = latency + 30 + rng.nextInt(math.max(1, inBed - latency - 60));
    final length = last ? 7 : 4 + rng.nextInt(alcohol ? 10 : 7);
    for (var m = from; m < from + length && m < inBed; m++) {
      minutes[m] = NightStage.awake;
    }
  }
  final finalAwake = wakeUp - rang + 1;
  for (var m = inBed - finalAwake; m < inBed; m++) {
    minutes[m] = NightStage.awake;
  }

  final start = bedLocal.subtract(offset);
  final end = wakeLocal.subtract(offset);
  final timeline = <NightSegment>[];
  var from = 0;
  for (var m = 1; m <= inBed; m++) {
    if (m == inBed || minutes[m] != minutes[from]) {
      timeline.add(
        NightSegment(
          start.add(Duration(minutes: from)),
          start.add(Duration(minutes: m)),
          minutes[from],
        ),
      );
      from = m;
    }
  }
  int count(NightStage s) => minutes.where((m) => m == s).length;
  final awake = count(NightStage.awake);
  final light = count(NightStage.light);
  final deep = count(NightStage.deep);
  final rem = count(NightStage.rem);
  final asleep = light + deep + rem;
  final afterOnset = awake - latency - finalAwake;
  final awakenings = timeline
      .skip(1)
      .take(timeline.length - 2)
      .where(
        (s) =>
            s.stage == NightStage.awake &&
            s.end.difference(s.start).inMinutes >= 2,
      )
      .length;
  final efficiency = asleep / inBed;
  final score = fullScore(
    minutesAsleep: asleep.toDouble(),
    efficiency: efficiency,
    minutesAwakeAfterOnset: afterOnset.toDouble(),
    latency: latency.toDouble(),
    bedClock: (bed % (24 * 60)).toDouble(),
    wakeClock: wakeUp.toDouble(),
    targets: targets,
  );

  // The sun of one winter's nights, moved to this night's date: the
  // daylight the app shows does not follow the season of the run.
  final winter = DateTime.utc(2026, 12, 20 - back);
  final moved = day.difference(winter);
  final sun = SunDay.on(
    winter,
    latitude: place.latitude,
    longitude: place.longitude,
    utcOffset: offset,
  );
  final events = _events(
    day: day,
    start: start,
    minutes: minutes,
    alcohol: alcohol,
    last: last,
    clips: clips,
    rng: rng,
  );
  final snoringMinutes =
      (events.$1
                  .where((e) => e.kind == SoundKind.snoring)
                  .fold(Duration.zero, (sum, e) => sum + e.length)
                  .inSeconds /
              60)
          .round();
  final mood =
      (score.total >= 85
              ? 4 + rng.nextInt(2)
              : score.total >= 72
              ? 3 + rng.nextInt(2)
              : 2 + rng.nextInt(2))
          .clamp(1, 5);
  final night = Night(
    day: day,
    start: start,
    startOffset: offset,
    end: end,
    endOffset: offset,
    source: watch ? NightSource.merged : NightSource.phone,
    sourceName: watch ? 'Apple Watch' : null,
    phoneStart: watch ? start : null,
    minutesAsleep: asleep,
    minutesAwakeAfterOnset: afterOnset,
    latencyMinutes: latency,
    awakenings: awakenings,
    efficiency: efficiency,
    awakeMinutes: awake,
    lightMinutes: light,
    deepMinutes: deep,
    remMinutes: watch ? rem : null,
    timeline: timeline,
    score: score,
    scoreVersion: SleepConstants.scoreVersion,
    alarm: WakeAlarm(
      at: DateTime.utc(day.year, day.month, day.day, 7).subtract(offset),
      window: const Duration(minutes: 30),
      rangAt: start.add(Duration(minutes: inBed - finalAwake)),
    ),
    sounds: SoundSummary(
      snoringMinutes: snoringMinutes,
      coughs: events.$1.where((e) => e.kind == SoundKind.cough).length,
      talking: events.$1.where((e) => e.kind == SoundKind.speech).length,
      meanNoise: -54 + jitter(3),
    ),
    mood: mood,
    reportSeen: true,
    sunrise: sun.sunrise?.add(moved),
    sunset: sun.sunset?.add(moved),
    civilDawn: sun.civilDawn?.add(moved),
    civilDusk: sun.civilDusk?.add(moved),
    tags: tags,
    updatedAt: end.add(const Duration(minutes: 5)),
  );
  return (
    night: night,
    events: events.$1,
    clips: events.$2,
    vitals: watch
        ? SleepVitals(
            lowestHeartRate: 50 + rng.nextInt(5),
            averageHeartRate: 57 + rng.nextInt(5),
            hrvSdnn: 44 + jitter(6),
            respiratoryRate: 14 + jitter(.8),
            oxygenSaturation: 96.5 + jitter(1),
            wristTemperatureCelsius: 35.4 + jitter(.3),
          )
        : null,
  );
}

/// The night's sounds: snoring in a few bouts (more after alcohol), a
/// cough or two, now and then some talking and a loud noise; on [clips]
/// nights each one keeps a clip.
(List<SoundEvent>, Map<String, String>) _events({
  required DateTime day,
  required DateTime start,
  required List<NightStage> minutes,
  required bool alcohol,
  required bool last,
  required bool clips,
  required math.Random rng,
}) {
  final found = <(int, SoundKind, Duration)>[];
  final bouts = last ? 2 : rng.nextInt(3) + (alcohol ? 2 : 0);
  for (var b = 0; b < bouts; b++) {
    // Steady snoring is cut into a clip every breath or two.
    var at = 60 + rng.nextInt(math.max(1, minutes.length - 140)) * 60;
    final shots = 12 + rng.nextInt(alcohol ? 24 : 14);
    for (var s = 0; s < shots; s++) {
      found.add((at, SoundKind.snoring, Duration(seconds: 9 + rng.nextInt(4))));
      at += 13 + rng.nextInt(12);
    }
  }
  final coughs = last ? 2 : rng.nextInt(3);
  for (var c = 0; c < coughs; c++) {
    found.add((
      rng.nextInt(minutes.length) * 60,
      SoundKind.cough,
      Duration(seconds: 1 + rng.nextInt(2)),
    ));
  }
  if (last || rng.nextInt(4) == 0) {
    found.add((
      (minutes.length * (last ? .58 : .3 + rng.nextDouble() * .5)).round() * 60,
      SoundKind.speech,
      Duration(seconds: 4 + rng.nextInt(3)),
    ));
  }
  if (last || rng.nextInt(3) == 0) {
    found.add((
      (minutes.length * (.4 + rng.nextDouble() * .5)).round() * 60,
      SoundKind.noise,
      const Duration(seconds: 2),
    ));
  }
  found.sort((a, b) => a.$1.compareTo(b.$1));
  final events = <SoundEvent>[];
  final files = <String, String>{};
  // Named by the day alone, so a reseed in another time zone (each
  // language's launch has its own) finds the clips already there.
  final stamp = '${day.year}${_two(day.month)}${_two(day.day)}';
  for (final (i, (second, kind, length)) in found.indexed) {
    final base = switch (kind) {
      SoundKind.snoring => 'snore${1 + i % 3}',
      SoundKind.cough => 'cough${1 + i % 2}',
      SoundKind.speech => 'talk1',
      SoundKind.noise => 'noise1',
    };
    final clip = clips
        ? 'demo-$stamp-s${i.toString().padLeft(4, '0')}.m4a'
        : null;
    if (clip != null) files[clip] = base;
    events.add(
      SoundEvent(
        day: day,
        id: 'e${i.toString().padLeft(3, '0')}',
        at: start.add(Duration(seconds: second)),
        length: length,
        kind: kind,
        peak: switch (kind) {
          SoundKind.snoring => -34 + rng.nextDouble() * 8,
          SoundKind.cough => -24 + rng.nextDouble() * 6,
          SoundKind.speech => -30 + rng.nextDouble() * 6,
          SoundKind.noise => -22 + rng.nextDouble() * 5,
        },
        // A few unsure ones, for Puff's questions.
        confidence: kind == SoundKind.noise
            ? null
            : i % 7 == 3
            ? .52 + rng.nextDouble() * .1
            : .78 + rng.nextDouble() * .2,
        model: 'apple-sound-v1',
        clip: clip,
      ),
    );
  }
  return (events, files);
}

String _two(int n) => n.toString().padLeft(2, '0');
