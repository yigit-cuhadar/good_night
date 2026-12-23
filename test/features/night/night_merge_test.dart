import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/features/tracked_night/domain/ended_night.dart';
import 'package:good_night/features/health/domain/health_usecases.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/tracked_night/domain/tracked_night_usecases.dart';

import '../tracked_night/night_logs.dart';
import 'night_fixtures.dart';

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final now = DateTime.utc(2026, 12, 6, 8);

  /// A night of [source] from [from] to [to] hours after [day]'s midnight
  /// (negative: the evening before), all of it asleep; with [lowSignal] of a
  /// phone that felt no mattress.
  Night night(
    NightSource source,
    double from,
    double to, {
    bool lowSignal = false,
  }) {
    final manual = manualNight(day);
    Duration hours(double h) => Duration(minutes: (h * 60).round());
    return Night(
      day: day,
      start: day.add(hours(from)),
      startOffset: Duration.zero,
      end: day.add(hours(to)),
      endOffset: Duration.zero,
      source: source,
      minutesAsleep: ((to - from) * 60).round(),
      score: manual.score,
      scoreVersion: manual.scoreVersion,
      sounds: source == NightSource.phone
          ? const SoundSummary(snoringMinutes: 2, coughs: 0, talking: 0)
          : null,
      sourceName: source == NightSource.health ? 'Apple Watch' : null,
      lowSignal: lowSignal,
      updatedAt: manual.updatedAt,
    );
  }

  final watch = night(NightSource.health, -1, 7);

  group('nightDay', () {
    test('is the date of the wake, the next one after 18:00', () {
      expect(nightDay(DateTime.utc(2026, 12, 6, 7)), day);
      expect(nightDay(DateTime(2026, 12, 6, 7)), day);
      expect(
        nightDay(DateTime.utc(2026, 12, 5, 18)),
        DateTime.utc(2026, 12, 5),
      );
      expect(nightDay(DateTime.utc(2026, 12, 5, 18, 0, 1)), day);
      expect(nightDay(DateTime.utc(2026, 12, 5, 19, 30)), day);
    });

    test('a phone night waking after 18:00 is filed on the next day', () {
      // From 23:00 on the 5th, 20 hours: a wake at 19:00 on the 6th.
      expect(phoneNight(epochs: 2400).day, DateTime.utc(2026, 12, 7));
      expect(phoneNight().day, day);
    });
  });

  test("a day sleeper's phone night is filed by its last sleep, on the "
      "watch's day", () {
    final log = nightLog();
    final measured = analyseNight(log, scoredTargets);
    // Asleep 09:00 to 17:50 on the 6th, Stop at 18:05.
    final analysis = NightAnalysis(
      start: DateTime.utc(2026, 12, 6, 9),
      end: DateTime.utc(2026, 12, 6, 18, 5),
      offset: Duration.zero,
      wakeOffset: Duration.zero,
      day: DateTime.utc(2026, 12, 6),
      lowSignal: false,
      interrupted: false,
      timeline: [
        StageSegment(
          DateTime.utc(2026, 12, 6, 9),
          DateTime.utc(2026, 12, 6, 17, 50),
          SleepStage.light,
        ),
        StageSegment(
          DateTime.utc(2026, 12, 6, 17, 50),
          DateTime.utc(2026, 12, 6, 18, 5),
          SleepStage.awake,
        ),
      ],
      metrics: null,
      score: measured.score,
    );
    final tracked = trackedNight(log, analysis, now);
    expect(tracked.day, day);
    // Without stages the Stop files it.
    final unstaged = trackedNight(
      log,
      NightAnalysis(
        start: analysis.start,
        end: analysis.end,
        offset: Duration.zero,
        wakeOffset: Duration.zero,
        day: day,
        lowSignal: true,
        interrupted: false,
        timeline: const [],
        metrics: null,
        score: measured.score,
      ),
      now,
    );
    expect(unstaged.day, DateTime.utc(2026, 12, 7));

    final dayWatch = night(NightSource.health, 9, 17 + 55 / 60);
    expect(nightDay(dayWatch.end), tracked.day);
    expect(keepOver(tracked, dayWatch, null, now)?.source, NightSource.merged);
  });

  group('overlapsMostly', () {
    test('needs half of the shorter night', () {
      expect(watch.overlapsMostly(night(NightSource.phone, -0.5, 7.5)), isTrue);
      expect(watch.overlapsMostly(night(NightSource.phone, 6.5, 7.5)), isTrue);
      expect(
        watch.overlapsMostly(night(NightSource.phone, 6.75, 7.5)),
        isFalse,
      );
    });
  });

  group('a phone night and a watch night of one day', () {
    final tracked = night(NightSource.phone, -0.5, 7.5);

    test('merge when they are the same sleep, either way round', () {
      final kept = keepOver(tracked, watch, null, now)!;
      expect(kept.source, NightSource.merged);
      expect(kept.start, watch.start);
      expect(kept.sounds, tracked.sounds);
      expect(kept.phoneStart, tracked.start);
      expect(importOver(watch, tracked, null, now), kept);
    });

    test("a merged night keeps the phone night's sun", () {
      final sunny = tracked.withSun(
        SunDay(
          sunrise: DateTime.utc(2026, 12, 6, 7, 39),
          sunset: DateTime.utc(2026, 12, 6, 17, 14),
          civilDawn: DateTime.utc(2026, 12, 6, 7, 8),
          civilDusk: DateTime.utc(2026, 12, 6, 17, 45),
        ),
      );
      final kept = keepOver(sunny, watch, null, now)!;
      expect((kept.sunrise, kept.sunset), (sunny.sunrise, sunny.sunset));
      expect(
        (kept.civilDawn, kept.civilDusk),
        (sunny.civilDawn, sunny.civilDusk),
      );
      expect(importOver(watch, sunny, null, now), kept);
    });

    test('a nap or a mistaken Start of other sleep leaves the watch night, '
        'which takes its day', () {
      final said = watch.withCheckIn(mood: 4, note: null, updatedAt: now);
      for (final short in [
        night(NightSource.phone, 13, 14),
        night(NightSource.phone, 7, 7 + 1 / 6),
      ]) {
        expect(keepOver(short, watch, null, now), isNull);
        expect(keepOver(short, said, null, now), isNull);
        // Whole: nothing the user said of the nap, nor what it heard.
        final nap = short
            .withTags({NightTag.nap}, updatedAt: now)
            .withCheckIn(mood: 1, note: 'Groggy', updatedAt: now);
        expect(importOver(watch, nap, null, now), same(watch));
      }
    });

    test('a merged night keeps when the sounds played', () {
      final played = [
        (
          from: tracked.start,
          to: tracked.start.add(const Duration(minutes: 30)),
        ),
      ];
      final kept = keepOver(
        tracked.withSoundsPlayed(played),
        watch,
        null,
        now,
      )!;
      expect(kept.soundsPlayed, played);
    });

    test('sounds played all night, give or take a minute', () {
      final night = phoneNight();
      expect(night.soundsPlayedAllNight, isFalse);
      final m = const Duration(minutes: 1);
      final mid = night.start.add(const Duration(hours: 3));
      expect(
        night.withSoundsPlayed([
          (from: night.start.add(m), to: mid),
          (from: mid, to: night.end.subtract(m)),
        ]).soundsPlayedAllNight,
        isTrue,
      );
      expect(
        night.withSoundsPlayed([
          (from: night.start, to: mid),
          (from: mid.add(m * 5), to: night.end),
        ]).soundsPlayedAllNight,
        isFalse,
      );
      expect(
        night.withSoundsPlayed([
          (from: night.start, to: night.end.subtract(m * 5)),
        ]).soundsPlayedAllNight,
        isFalse,
      );
    });

    test('on a short night the slack is a twentieth of it', () {
      final night = phoneNight();
      final short = Night(
        day: night.day,
        start: night.start,
        startOffset: night.startOffset,
        end: night.start.add(const Duration(minutes: 2)),
        endOffset: night.endOffset,
        source: night.source,
        minutesAsleep: 0,
        score: night.score,
        scoreVersion: night.scoreVersion,
        updatedAt: night.updatedAt,
      );
      SoundsPlayed until(int seconds) =>
          (from: short.start, to: short.start.add(Duration(seconds: seconds)));
      expect(short.withSoundsPlayed([until(52)]).soundsPlayedAllNight, isFalse);
      expect(
        short.withSoundsPlayed([until(100)]).soundsPlayedAllNight,
        isFalse,
      );
      expect(short.withSoundsPlayed([until(115)]).soundsPlayedAllNight, isTrue);
    });

    test(
      'past maxSoundsPlayed spans of sounds played, the closest two join',
      () {
        final night = phoneNight();
        final m = const Duration(minutes: 1);
        SoundsPlayed span(int minute) => (
          from: night.start.add(m * minute),
          to: night.start.add(m * (minute + 5)),
        );
        final spans = [
          for (var i = 0; i <= Night.maxSoundsPlayed; i++) span(i * 20),
        ];
        // Spans 4 and 5 are 1 minute apart, the others 15.
        spans[4] = (from: spans[4].from, to: spans[5].from.subtract(m));
        final kept = night.withSoundsPlayed(spans).soundsPlayed;
        expect(kept, hasLength(Night.maxSoundsPlayed));
        expect(kept[4], (from: spans[4].from, to: spans[5].to));
        expect(kept.sublist(5), spans.sublist(6));
      },
    );

    test('a merged night has the tags of both', () {
      final kept = keepOver(
        tracked.withTags({NightTag.alcohol}, updatedAt: now),
        watch.withTags({NightTag.nap}, updatedAt: now),
        null,
        now,
      )!;
      expect(kept.tags, {NightTag.alcohol, NightTag.nap});
    });

    test("a manual night's tags stay when it is replaced", () {
      final manual = manualNight(day)
          .withTags({NightTag.stress}, updatedAt: now);
      expect(keepOver(tracked, manual, null, now)!.tags, {NightTag.stress});
      expect(importOver(watch, manual, null, now)!.tags, {NightTag.stress});
    });

    test('a tracked night replaces a manual one of the same sleep, never a '
        'tracked one', () {
      final short = night(NightSource.manual, 0, 9);
      expect(keepOver(tracked, short, null, now), tracked);
      expect(keepOver(tracked, tracked, null, now), isNull);
    });
  });

  group('of two nights of other sleep on one day', () {
    final real = night(NightSource.phone, -0.5, 7);
    final mistake = night(NightSource.phone, -1, -1 + 9 / 3600);
    final nap = night(NightSource.phone, 13, 14);

    /// [of] with a tag and a check-in of its own.
    Night said(Night of) => of
        .withTags({NightTag.nap}, updatedAt: now)
        .withCheckIn(mood: 1, note: 'Groggy', updatedAt: now);

    test('the longer asleep stays, whole, whatever the first was', () {
      for (final source in NightSource.values) {
        for (final held in [
          night(source, 13, 14),
          said(night(source, 13, 14)),
        ]) {
          expect(
            keepOver(real, held, null, now),
            same(real),
            reason: '$source',
          );
        }
        final long = said(night(source, -1, 6));
        expect(keepOver(nap, long, null, now), isNull, reason: '$source');
      }
      expect(keepOver(real, mistake, null, now), same(real));
      expect(keepOver(mistake, real, null, now), isNull);
    });

    test('of as long ones the first stays', () {
      for (final source in NightSource.values) {
        final held = night(source, 13, 14);
        expect(
          keepOver(night(NightSource.phone, 16, 17), held, null, now),
          isNull,
        );
        expect(
          importOver(night(NightSource.health, 16, 17), held, null, now),
          isNull,
        );
      }
    });

    test('a watch night takes the day of a shorter one, whole, and leaves '
        'a longer one', () {
      final brief = night(NightSource.health, 16, 16.5);
      for (final source in NightSource.values) {
        final held = said(night(source, 13, 14));
        final before =
            source == NightSource.health || source == NightSource.merged
            ? null
            : watch;
        if (before != null) {
          expect(
            importOver(watch, held, null, now),
            same(watch),
            reason: '$source',
          );
        }
        expect(importOver(brief, held, null, now), isNull, reason: '$source');
      }
    });

    test('a session the phone could not measure never takes the place of a '
        'night of three hours or more', () {
      final desk = night(NightSource.phone, 8, 17, lowSignal: true);
      for (final source in NightSource.values) {
        for (final measured in [
          said(night(source, -1, 6)),
          night(source, 0, 3),
        ]) {
          expect(
            keepOver(desk, measured, null, now),
            isNull,
            reason: '$source',
          );
          expect(longerNight(desk, measured), same(measured));
        }
        // Of a shorter one, a nap, the longer stays as ever.
        final nap = night(source, 0, 2.9);
        expect(keepOver(desk, nap, null, now), same(desk), reason: '$source');
        expect(longerNight(desk, nap), same(desk));
      }
      expect(keepOver(real, desk, null, now), same(real));
      expect(recoverOver(real, desk, null, now), same(real));
      expect(importOver(watch, desk, null, now), same(watch));
      expect(
        importOver(night(NightSource.health, 0, 2.9), desk, null, now),
        isNull,
      );
    });

    test('of two sessions the phone could not measure the longer stays', () {
      final desk = night(NightSource.phone, 8, 17, lowSignal: true);
      final bedside = night(NightSource.phone, -1, 7, lowSignal: true);
      expect(keepOver(desk, bedside, null, now), same(desk));
      expect(keepOver(bedside, desk, null, now), isNull);
    });

    test("the health store's never takes the place of one on whose clock it "
        'is of another day', () {
      Night on(Night of, int offset) => Night(
        day: of.day,
        start: of.start,
        startOffset: Duration(hours: offset),
        end: of.end,
        endOffset: Duration(hours: offset),
        source: of.source,
        minutesAsleep: of.minutesAsleep,
        score: of.score,
        scoreVersion: of.scoreVersion,
        updatedAt: of.updatedAt,
      );
      // Asleep 08:00 to 17:00 where it is read; on the nap's clock the wake
      // is at 02:00 the day after.
      final store = night(NightSource.health, 8, 17);
      final heard = on(night(NightSource.phone, 1, 2), 9);
      expect(longerNight(heard, store), same(heard));
      expect(longerNight(store, heard), same(heard));
      expect(keepOver(heard, store, null, now), same(heard));
      // An hour's difference moves no day.
      expect(longerNight(on(heard, 1), store), same(store));
    });

    test("the health store's never takes the place of an edited "
        'one', () {
      final nap = night(NightSource.manual, 13, 14);
      final edited = Night(
        day: day,
        start: nap.start,
        startOffset: nap.startOffset,
        end: nap.end,
        endOffset: nap.endOffset,
        source: NightSource.manual,
        minutesAsleep: nap.minutesAsleep,
        score: nap.score,
        scoreVersion: nap.scoreVersion,
        edited: true,
        updatedAt: nap.updatedAt,
      );
      expect(longerNight(edited, watch), same(edited));
      expect(longerNight(watch, edited), same(edited));
      expect(longerNight(nap, watch), same(watch));
      // One the phone measured does.
      expect(keepOver(real, edited, null, now), same(real));
    });

    test("a watch's night merged with a mistaken Start in it takes the "
        "phone's longer session after it, not a shorter one", () {
      final merged = watch.keeping(
        night(NightSource.phone, -.5, -.4),
        updatedAt: now,
      );
      expect(merged.source, NightSource.merged);
      final session = night(NightSource.phone, 0, 7);
      final kept = keepOver(session, merged, null, now)!;
      expect((kept.source, kept.end), (NightSource.merged, watch.end));
      expect(kept.phoneStart, session.start);

      // The first may have lasted until this one began.
      expect(
        keepOver(night(NightSource.phone, 4, 7), merged, null, now),
        isNull,
      );
      // Its own session, read again, changes nothing, nor one before it.
      expect(keepOver(session, kept, null, now), isNull);
      expect(
        keepOver(night(NightSource.phone, -.5, 7), kept, null, now),
        isNull,
      );
    });

    test("a watch's piece of a night, under half of the phone's session, "
        'never merges with it', () {
      final session = night(NightSource.phone, -1, 7);
      final piece = night(NightSource.health, -1, -.25);
      expect(importOver(piece, session, null, now), isNull);
      expect(importOver(piece, said(session), null, now), isNull);
      expect(keepOver(session, piece, null, now), same(session));
      // With what the user said of the piece.
      final kept = keepOver(session, said(piece), null, now)!;
      expect((kept.source, kept.end), (NightSource.phone, session.end));
      expect((kept.sounds, kept.phoneStart), (session.sounds, null));
      expect((kept.mood, kept.note), (1, 'Groggy'));
      expect(kept.tags, {NightTag.nap});
      expect(kept.updatedAt, session.updatedAt);

      // Half of it does, and so does the rest of the night, both ways round.
      final half = night(NightSource.health, -1, 3);
      expect(importOver(half, session, null, now)?.source, NightSource.merged);
      expect(keepOver(session, half, null, now)?.source, NightSource.merged);
      final whole = importOver(watch, kept, null, now)!;
      expect((whole.source, whole.mood), (NightSource.merged, 1));
      expect(whole.phoneStart, session.start);
    });

    test("nor does a watch's piece merged with a mistaken Start, with the "
        'session after it', () {
      final merged = night(
        NightSource.health,
        -1,
        -.25,
      ).keeping(said(night(NightSource.phone, -1, -.9)), updatedAt: now);
      expect(merged.source, NightSource.merged);
      final session = night(NightSource.phone, -.8, 7);
      final kept = keepOver(session, merged, null, now)!;
      expect((kept.source, kept.end), (NightSource.phone, session.end));
      expect((kept.session, kept.mood), (session.start, 1));
    });

    test("a watch's night of three hours or more merges with a session of over "
        'twice its length, Stop forgotten', () {
      for (final lowSignal in [false, true]) {
        // Capture ends by itself after 14 hours.
        final session = night(NightSource.phone, -1, 13, lowSignal: lowSignal);
        for (final slept in [
          night(NightSource.health, -1, 5),
          night(NightSource.health, -1, 2),
        ]) {
          for (final kept in [
            importOver(slept, session, null, now)!,
            keepOver(session, slept, null, now)!,
          ]) {
            expect(
              (kept.source, kept.minutesAsleep),
              (NightSource.merged, slept.minutesAsleep),
            );
          }
        }
        final brief = night(NightSource.health, -1, 1.9);
        expect(importOver(brief, session, null, now), isNull);
        expect(keepOver(session, brief, null, now), same(session));
      }
    });

    test('a recovered night follows the same rule', () {
      expect(recoverOver(real, mistake, null, now), same(real));
      expect(recoverOver(nap, real, null, now), isNull);
      expect(recoverOver(real, real, null, now), isNull);
      final manual = night(NightSource.manual, 13, 14);
      expect(recoverOver(real, manual, null, now), same(real));
    });
  });

  group('a night deleted after it ended', () {
    // Deleted at 09:00, after the watch night's 07:00 wake.
    NightDeletion deleted(NightSource source, double from, double to) {
      final gone = night(source, from, to);
      return (
        source: source,
        at: day.add(const Duration(hours: 9)),
        start: gone.start,
        end: gone.end,
      );
    }

    test("keeps a wearable's or merged night out", () {
      for (final source in [NightSource.health, NightSource.merged]) {
        expect(importOver(watch, null, deleted(source, -1, 7), now), isNull);
      }
    });

    test('keeps out a watch night of the same sleep as a deleted phone '
        'night', () {
      expect(
        importOver(watch, null, deleted(NightSource.phone, -0.5, 7.5), now),
        isNull,
      );
    });

    test('lets in the watch night of a day whose mistaken Start was '
        'deleted', () {
      final mistake = deleted(NightSource.phone, 10, 10 + 1 / 3);
      expect(importOver(watch, null, mistake, now), watch);
    });

    test('lets in a night over a deleted manual night, or one that ended '
        'after the deletion', () {
      expect(
        importOver(watch, null, deleted(NightSource.manual, -1, 7), now),
        watch,
      );
      final early = (
        source: NightSource.health,
        at: day.add(const Duration(hours: 6)),
        start: watch.start,
        end: watch.end,
      );
      expect(importOver(watch, null, early, now), watch);
    });

    test('keeps a tracked night out after a measured night was deleted', () {
      final tracked = night(NightSource.phone, -0.5, 7.5);
      expect(
        keepOver(tracked, null, deleted(NightSource.health, -1, 7), now),
        isNull,
      );
      expect(
        keepOver(tracked, null, deleted(NightSource.manual, -1, 7), now),
        tracked,
      );
    });

    test('keeps a tracked night that ended before a deleted tracked night '
        'began: its save failed', () {
      final failed = night(NightSource.phone, -0.5, 5);
      for (final source in [NightSource.phone, NightSource.merged]) {
        expect(keepOver(failed, null, deleted(source, 6, 8), now), failed);
      }
      expect(
        keepOver(failed, null, deleted(NightSource.health, 6, 8), now),
        isNull,
      );
    });
  });

  group('recoverOver', () {
    final tracked = night(NightSource.phone, -0.5, 7.5);

    test('keeps a manual night written after the tracked night ended', () {
      final later = manualNight(
        day,
        updatedAt: day.add(const Duration(hours: 9)),
      );
      expect(recoverOver(tracked, later, null, now), isNull);
    });

    test('otherwise keeps as keepOver does', () {
      expect(recoverOver(tracked, manualNight(day), null, now), tracked);
      expect(recoverOver(tracked, null, null, now), tracked);
      expect(recoverOver(tracked, tracked, null, now), isNull);
    });
  });
}
