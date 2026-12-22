import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/backup/domain/night_that_stays.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/night_tag.dart';

import '../night/night_fixtures.dart';
import '../training/training_fixtures.dart';
import 'backup_fixtures.dart';

void main() {
  final day = DateTime.utc(2026, 12, 7);
  final early = DateTime.utc(2026, 12, 7, 9);
  final late = DateTime.utc(2026, 12, 20);

  /// A night of [source] written at [at], with nothing the user said.
  LiveNight night(NightSource source, DateTime at) =>
      LiveNight(switch (source) {
        NightSource.manual => manualNight(day, updatedAt: at),
        NightSource.health => importedNight(day, updatedAt: at),
        _ => Night(
          day: day,
          start: day.subtract(const Duration(hours: 1)),
          startOffset: Duration.zero,
          end: day.add(const Duration(hours: 6)),
          endOffset: Duration.zero,
          source: source,
          minutesAsleep: 400,
          score: manualNight(day).score,
          scoreVersion: 1,
          updatedAt: at,
        ),
      });

  DeletedNight tombstone(NightSource source, DateTime at) => DeletedNight(day, (
    source: source,
    at: at,
    start: importedNight(day).start,
    end: importedNight(day).end,
  ));

  /// An afternoon on the same day, tracked at [at].
  LiveNight nap(DateTime at, {int minutesAsleep = 35}) => LiveNight(
    Night(
      day: day,
      start: day.add(const Duration(hours: 13)),
      startOffset: Duration.zero,
      end: day.add(const Duration(hours: 13, minutes: 40)),
      endOffset: Duration.zero,
      source: NightSource.phone,
      minutesAsleep: minutesAsleep,
      score: manualNight(day).score,
      scoreVersion: 1,
      updatedAt: at,
    ),
  );

  DeletedNight napDeleted(NightSource source, DateTime at) =>
      DeletedNight(day, (
        source: source,
        at: at,
        start: nap(at).night.start,
        end: nap(at).night.end,
      ));

  LiveNight tagged(LiveNight entry, [NightTag tag = NightTag.stress]) =>
      LiveNight(entry.night.withTags({tag}, updatedAt: entry.night.updatedAt));

  LiveNight checkedIn(LiveNight entry) => LiveNight(
    entry.night.withCheckIn(
      mood: 2,
      note: 'Late tea',
      updatedAt: entry.night.updatedAt,
    ),
  );

  NightEntry? stays(
    NightEntry device,
    NightEntry cloud, {
    bool agreed = false,
  }) => nightThatStays(device: device, cloud: cloud, agreed: agreed);

  /// [entry] written again after a later one, so other phones take it.
  final after = late.add(const Duration(milliseconds: 1));
  LiveNight written(LiveNight entry) =>
      LiveNight(entry.night.withTags(entry.night.tags, updatedAt: after));

  test('the same write is no change, to the millisecond', () {
    final a = night(NightSource.manual, early);
    final b = night(
      NightSource.phone,
      early.add(const Duration(microseconds: 900)),
    );
    expect(stays(a, b), isNull);
    expect(stays(a, b, agreed: true), isNull);
  });

  test('once agreed on the day, the later stays, whatever it is', () {
    for (final older in [
      LiveNight(fullNight(day)),
      tombstone(NightSource.phone, early),
      night(NightSource.phone, early),
    ]) {
      for (final later in [
        night(NightSource.health, late),
        tombstone(NightSource.manual, late),
      ]) {
        expect(stays(later, older, agreed: true), same(later));
        expect(stays(older, later, agreed: true), same(later));
      }
    }
  });

  group('never agreed on the day', () {
    test('what is lost for good stays over what is not, however late, on '
        'either side', () {
      List<LiveNight> rising(DateTime at) => [
        night(NightSource.manual, at),
        night(NightSource.health, at),
        checkedIn(night(NightSource.health, at)),
        night(NightSource.phone, at),
      ];
      final (less, more) = (rising(late), rising(early));
      for (var l = 0; l < less.length; l++) {
        for (var m = l + 1; m < more.length; m++) {
          for (final kept in [
            stays(less[l], more[m])! as LiveNight,
            stays(more[m], less[l])! as LiveNight,
          ]) {
            expect(kept.night.source, more[m].night.source, reason: '$l $m');
            expect(kept.night.sameMeasurement(more[m].night), isTrue);
            expect(kept.night.mood, l == 2 || m == 2 ? 2 : null);
          }
        }
      }
    });

    test("a merged or an edited night stays over a wearable's", () {
      final import = night(NightSource.health, late);
      for (final kept in [
        LiveNight(fullNight(day)),
        night(NightSource.merged, early),
      ]) {
        expect(stays(import, kept), same(kept));
        expect(stays(kept, import), written(kept));
      }
    });

    test('the one that goes leaves its tags, and its check-in when the other '
        'has none', () {
      final import = checkedIn(tagged(night(NightSource.health, late)));
      final phone = tagged(night(NightSource.phone, early), NightTag.exercise);
      final kept = (stays(import, phone)! as LiveNight).night;
      expect(kept.source, NightSource.phone);
      expect(kept.tags, {NightTag.stress, NightTag.exercise});
      expect((kept.mood, kept.note), (2, 'Late tea'));
      expect(kept.updatedAt, after);

      // The account's own check-in stays; the tag was there already.
      final full = LiveNight(fullNight(day));
      expect(stays(import, full), same(full));
    });

    test("of two imports of one measurement the account's stays; of others "
        'the later', () {
      final device = night(NightSource.health, late);
      final twin = night(NightSource.health, early);
      expect(stays(device, twin), same(twin));
      final watch = measuredNight(day, NightSource.health);
      final other = LiveNight(
        Night(
          day: day,
          start: watch.start,
          startOffset: Duration.zero,
          end: watch.end,
          endOffset: Duration.zero,
          source: NightSource.health,
          minutesAsleep: 400,
          score: watch.score,
          scoreVersion: 1,
          updatedAt: early,
        ),
      );
      expect(stays(device, other), same(device));
      expect(stays(other, device), same(device));
    });

    test('of two manual nights the later stays', () {
      final older = night(NightSource.manual, early);
      final later = night(NightSource.manual, late);
      expect(stays(later, older), same(later));
      expect(stays(older, later), same(later));
    });

    test('of two nights the phone measured of one sleep the later stays '
        'whole', () {
      final older = checkedIn(night(NightSource.phone, early));
      final later = night(NightSource.merged, late);
      expect(stays(older, later), same(later));
      expect(stays(later, older), same(later));
    });

    test('of two of other sleep, as a nap or a mistaken Start, the one with '
        'more minutes asleep stays whole', () {
      final tracked = night(NightSource.phone, early);
      final said = checkedIn(tagged(nap(late)));
      expect(stays(said, tracked), same(tracked));
      expect(stays(tracked, said), written(tracked));
      final edited = LiveNight(fullNight(day));
      expect(stays(nap(late), edited), same(edited));

      // As long, both phones end at the backup's.
      final asLong = nap(late, minutesAsleep: 400);
      expect(stays(asLong, tracked), same(tracked));
      expect(stays(tracked, asLong), same(asLong));
    });

    test('however each was measured: as on one phone, only the minutes '
        'asleep count', () {
      final short = checkedIn(tagged(nap(late)));
      for (final source in [NightSource.health, NightSource.manual]) {
        final long = night(source, early);
        expect(stays(short, long), same(long), reason: '$source');
        expect(stays(long, short), written(long), reason: '$source');
      }
      final tracked = nap(early, minutesAsleep: 800);
      final watch = night(NightSource.health, late);
      expect(stays(watch, tracked), same(tracked));
      expect(stays(tracked, watch), written(tracked));
    });

    test("a deleted nap takes no other night of its day with it, a watch's "
        'or a manual one included', () {
      for (final source in [NightSource.phone, NightSource.merged]) {
        final deleted = napDeleted(source, late);
        for (final kept in [
          night(NightSource.phone, early),
          night(NightSource.health, early),
          night(NightSource.manual, early),
        ]) {
          expect(stays(deleted, kept), same(kept));
          expect(stays(kept, deleted), written(kept));
        }
        // Nor does it keep an import away.
        final import = night(NightSource.health, late);
        expect(stays(import, napDeleted(source, early)), same(import));
      }
      // The nap itself stays deleted.
      final deleted = napDeleted(NightSource.phone, late);
      expect(stays(nap(early), deleted), same(deleted));
      expect(stays(deleted, nap(early)), same(deleted));
    });

    test('a tombstone keeps an import of the deleted night away, not one the '
        'user said something of', () {
      final import = night(NightSource.health, late);
      for (final source in [
        NightSource.health,
        NightSource.merged,
        NightSource.phone,
      ]) {
        final deleted = tombstone(source, early);
        expect(stays(import, deleted), same(deleted));
      }
      expect(stays(import, tombstone(NightSource.manual, early)), same(import));
      final said = tagged(import);
      expect(stays(said, tombstone(NightSource.health, early)), same(said));
    });

    test('a deleted import or manual night does not take a night the phone '
        'measured with it; a deleted tracked night does', () {
      final tracked = night(NightSource.merged, early);
      for (final source in [NightSource.health, NightSource.manual]) {
        final deleted = tombstone(source, late);
        expect(stays(deleted, tracked), same(tracked));
        expect(stays(tracked, deleted), written(tracked));
      }
      final deleted = tombstone(NightSource.phone, late);
      expect(stays(deleted, tracked), same(deleted));
      expect(stays(tracked, deleted), same(deleted));
    });
  });
}
