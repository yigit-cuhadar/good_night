import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_sun/sun.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;
import 'package:forge_sleep/forge_sleep.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/night_tag.dart';

import '../insights/insights_fixtures.dart';
import '../tracked_night/night_logs.dart';
import 'night_fixtures.dart';

void main() {
  late AppDatabase db;
  late DriftNightRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = DriftNightRepository(db);
  });

  tearDown(() => db.close());

  test('a saved night reads back as it was', () async {
    final tracked = Night(
      day: DateTime.utc(2026, 12, 4),
      start: DateTime.utc(2026, 12, 3, 21, 30),
      startOffset: const Duration(hours: 3),
      end: DateTime.utc(2026, 12, 4, 4, 15, 30, 250),
      endOffset: const Duration(hours: 3),
      source: NightSource.phone,
      minutesAsleep: 380,
      minutesAwakeAfterOnset: 12,
      latencyMinutes: 9,
      awakenings: 2,
      efficiency: 0.94,
      awakeMinutes: 25,
      lightMinutes: 290,
      deepMinutes: 90,
      timeline: [
        NightSegment(
          DateTime.utc(2026, 12, 3, 21, 30),
          DateTime.utc(2026, 12, 3, 21, 39),
          NightStage.awake,
        ),
        NightSegment(
          DateTime.utc(2026, 12, 3, 21, 39),
          DateTime.utc(2026, 12, 4, 4, 15, 30, 250),
          NightStage.deep,
        ),
      ],
      score: const SleepScore(
        total: 81,
        partial: false,
        duration: 30.5,
        efficiency: 20,
        continuity: 14.6,
        latency: 10,
        regularity: 6.25,
      ),
      scoreVersion: 1,
      interrupted: true,
      alarm: WakeAlarm(
        at: DateTime.utc(2026, 12, 4, 4),
        window: const Duration(minutes: 30),
        rangAt: DateTime.utc(2026, 12, 4, 3, 41, 12),
        snoozes: 2,
      ),
      sounds: const SoundSummary(
        snoringMinutes: 3,
        coughs: 2,
        talking: 1,
        meanNoise: -58.5,
      ),
      mood: 4,
      note: 'Coffee late',
      reportSeen: true,
      sunrise: DateTime.utc(2026, 12, 4, 5, 12, 41, 500),
      sunset: DateTime.utc(2026, 12, 4, 14, 36, 2),
      civilDawn: DateTime.utc(2026, 12, 4, 4, 25, 10),
      civilDusk: DateTime.utc(2026, 12, 4, 15, 23, 40),
      tags: const {NightTag.screenInBed, NightTag.caffeineLate},
      updatedAt: DateTime.utc(2026, 12, 4, 6, 0, 0, 123),
    );
    expect((await repository.save(tracked)).isOk, isTrue);

    final read = await repository.get(DateTime.utc(2026, 12, 4));
    expect(read.valueOrNull, tracked);
    expect(
      read.valueOrNull!.localEnd,
      DateTime.utc(2026, 12, 4, 7, 15, 30, 250),
    );
  });

  test('a check-in keeps the sun the night was kept with', () async {
    final night = manualNight(DateTime.utc(2026, 12, 4)).withSun(
      SunDay(
        sunrise: DateTime.utc(2026, 12, 4, 5, 12),
        sunset: DateTime.utc(2026, 12, 4, 14, 36),
        civilDawn: DateTime.utc(2026, 12, 4, 4, 25),
        civilDusk: DateTime.utc(2026, 12, 4, 15, 23),
      ),
    );
    final checkedIn = night.withCheckIn(
      mood: 3,
      note: null,
      updatedAt: DateTime.utc(2026, 12, 4, 8),
    );
    expect(checkedIn.sunrise, night.sunrise);
    expect(checkedIn.civilDusk, night.civilDusk);
    await repository.save(checkedIn.withSun(const SunDay(polar: Polar.night)));
    final read = (await repository.get(night.day)).valueOrNull!;
    expect(read.sunrise, isNull);
    expect(read.sunset, isNull);
    expect((read.civilDawn, read.civilDusk), (null, null));
  });

  test('an alarm without a window or a ring reads back', () async {
    final night = manualNight(DateTime.utc(2026, 12, 4))
        .withAlarm(WakeAlarm(at: DateTime.utc(2026, 12, 4, 7)));
    await repository.save(night);
    expect((await repository.get(night.day)).valueOrNull, night);
    await repository.save(night.withAlarm(null));
    expect((await repository.get(night.day)).valueOrNull?.alarm, isNull);
  });

  test('when sounds played reads back, cut to the night', () async {
    // 23:00 to 07:00 UTC.
    final night = phoneNight().withSoundsPlayed([
      (
        from: DateTime.utc(2026, 12, 5, 22),
        to: DateTime.utc(2026, 12, 5, 23, 45),
      ),
      (
        from: DateTime.utc(2026, 12, 6, 6, 40),
        to: DateTime.utc(2026, 12, 6, 8),
      ),
      (from: DateTime.utc(2026, 12, 6, 9), to: DateTime.utc(2026, 12, 6, 10)),
    ]);
    expect(night.soundsPlayed, [
      (
        from: DateTime.utc(2026, 12, 5, 23),
        to: DateTime.utc(2026, 12, 5, 23, 45),
      ),
      (
        from: DateTime.utc(2026, 12, 6, 6, 40),
        to: DateTime.utc(2026, 12, 6, 7),
      ),
    ]);
    await repository.save(night);
    expect((await repository.get(night.day)).valueOrNull, night);
  });

  test('watchSince gives the nights from a day on, newest first', () async {
    for (final day in [3, 4, 5]) {
      await repository.save(manualNight(DateTime.utc(2026, 12, day)));
    }
    await repository.delete(DateTime.utc(2026, 12, 5));
    expect(
      (await repository.watchSince(DateTime.utc(2026, 12, 4)).first).map(
        (n) => n.day,
      ),
      [DateTime.utc(2026, 12, 4)],
    );
  });

  test("a wearable's night keeps its REM, source and vitals until it is "
      'deleted', () async {
    final day = DateTime.utc(2026, 12, 4);
    final manual = manualNight(day);
    final wearable = Night(
      day: day,
      start: manual.start,
      startOffset: manual.startOffset,
      end: manual.end,
      endOffset: manual.endOffset,
      source: NightSource.health,
      minutesAsleep: 420,
      remMinutes: 80,
      timeline: [
        NightSegment(manual.start, manual.end, NightStage.rem),
        NightSegment(manual.end, manual.end, NightStage.asleep),
      ],
      score: manual.score,
      scoreVersion: manual.scoreVersion,
      sourceName: 'Apple Watch',
      updatedAt: manual.updatedAt,
    );
    const vitals = SleepVitals(
      lowestHeartRate: 52,
      averageHeartRate: 58,
      hrvSdnn: 46.5,
      respiratoryRate: 14.2,
      oxygenSaturation: 96,
      wristTemperatureCelsius: 35.1,
    );
    expect(
      (await repository.upsert(
        day,
        (_, _) => wearable,
        vitals: vitals,
      )).valueOrNull,
      wearable,
    );
    expect((await repository.get(day)).valueOrNull, wearable);
    expect((await repository.vitals(day)).valueOrNull, vitals);

    await repository.delete(day);
    expect((await repository.vitals(day)).valueOrNull, isNull);
  });

  test("a night of other sleep takes its day without the day's "
      'vitals', () async {
    final day = DateTime.utc(2026, 12, 4);
    final held = manualNight(day);
    const vitals = SleepVitals(lowestHeartRate: 52);
    Future<void> hold() =>
        repository.upsert(day, (_, _) => held, vitals: vitals);

    await hold();
    await repository.upsert(
      day,
      (night, _) => night!.withCheckIn(
        mood: 3,
        note: null,
        updatedAt: DateTime.utc(2026, 12, 4, 8),
      ),
    );
    expect((await repository.vitals(day)).valueOrNull, vitals);

    final nap = Night(
      day: day,
      start: held.end.add(const Duration(hours: 1)),
      startOffset: held.startOffset,
      end: held.end.add(const Duration(hours: 2)),
      endOffset: held.endOffset,
      source: NightSource.phone,
      minutesAsleep: 60,
      score: held.score,
      scoreVersion: held.scoreVersion,
      updatedAt: held.updatedAt,
    );
    await repository.upsert(day, (_, _) => nap);
    expect((await repository.vitals(day)).valueOrNull, isNull);
  });

  test("a phone's night over a wearable's piece of it has none of its "
      'vitals', () async {
    final tracked = phoneNight();
    final piece = Night(
      day: tracked.day,
      start: tracked.start,
      startOffset: tracked.startOffset,
      end: tracked.start.add(const Duration(minutes: 45)),
      endOffset: tracked.endOffset,
      source: NightSource.health,
      minutesAsleep: 45,
      score: tracked.score,
      scoreVersion: tracked.scoreVersion,
      updatedAt: tracked.updatedAt,
    );
    await repository.upsert(
      tracked.day,
      (_, _) => piece,
      vitals: const SleepVitals(lowestHeartRate: 52),
    );
    await repository.upsert(tracked.day, (_, _) => tracked);
    expect((await repository.get(tracked.day)).valueOrNull, tracked);
    expect((await repository.vitals(tracked.day)).valueOrNull, isNull);
  });

  test('upsert changes what the day holds, or writes nothing', () async {
    final day = DateTime.utc(2026, 12, 4);
    Night? seen;
    final none = await repository.upsert(day, (existing, _) {
      seen = existing;
      return null;
    });
    expect((none.valueOrNull, seen), (null, null));
    expect((await repository.get(day)).failureOrNull, isA<NotFoundFailure>());

    await repository.save(manualNight(day));
    final checkedIn = await repository.upsert(
      day,
      (existing, _) => existing!.withCheckIn(
        mood: 3,
        note: null,
        updatedAt: DateTime.utc(2026, 12, 4, 8),
      ),
    );
    expect(checkedIn.valueOrNull?.mood, 3);
    expect((await repository.get(day)).valueOrNull?.mood, 3);
    expect((await repository.vitals(day)).valueOrNull, isNull);
  });

  test(
    'the first scored day skips short, interrupted and deleted nights',
    () async {
      DateTime d(int day) => DateTime.utc(2026, 12, day);
      final first = repository.watchFirstScoredDay();
      expect(await first.first, isNull);

      await repository.save(insightsNight(d(1), bed: 6 * 60 + 50));
      await repository.save(insightsNight(d(2), interrupted: true));
      await repository.save(insightsNight(d(3)));
      await repository.delete(d(3));
      await repository.save(insightsNight(d(4)));
      expect(await first.first, d(4));

      await repository.save(manualNight(DateTime.utc(2026, 11, 30)));
      expect(await first.first, DateTime.utc(2026, 11, 30));
    },
  );

  test('a night half a second short of 20 minutes is too short', () async {
    // A phone night of [length] waking on [day].
    Night lasting(DateTime day, Duration length) {
      final base = insightsNight(day);
      return Night(
        day: day,
        start: base.end.subtract(length),
        startOffset: base.startOffset,
        end: base.end,
        endOffset: base.endOffset,
        source: NightSource.phone,
        minutesAsleep: length.inMinutes,
        score: base.score,
        scoreVersion: base.scoreVersion,
        updatedAt: base.updatedAt,
      );
    }

    final almost = lasting(
      DateTime.utc(2026, 12, 1),
      Night.shortest - const Duration(milliseconds: 500),
    );
    final enough = lasting(DateTime.utc(2026, 12, 2), Night.shortest);
    expect((almost.short, enough.short), (true, false));
    await repository.save(almost);
    await repository.save(enough);

    expect(
      await repository.watchFirstScoredDay().first,
      DateTime.utc(2026, 12, 2),
    );
  });

  test('a missing day is NotFound', () async {
    final read = await repository.get(DateTime.utc(2026, 12, 4));
    expect(read.failureOrNull, isA<NotFoundFailure>());
  });

  test('one row per day: saving a day again overwrites it', () async {
    final day = DateTime.utc(2026, 12, 4);
    await repository.save(manualNight(day));
    final second = manualNight(day, updatedAt: DateTime.utc(2026, 12, 5, 10));
    await repository.save(second);

    expect((await repository.get(day)).valueOrNull, second);
    expect(await db.select(db.nights).get(), hasLength(1));
  });

  test('watchMonth gives that month newest first', () async {
    for (final day in [
      DateTime.utc(2026, 11, 30),
      DateTime.utc(2026, 12, 1),
      DateTime.utc(2026, 12, 31),
      DateTime.utc(2026, 12, 15),
      DateTime.utc(2027, 1, 1),
    ]) {
      await repository.save(manualNight(day));
    }

    final nights = await repository.watchMonth(2026, 12).first;
    expect(nights.map((n) => n.day), [
      DateTime.utc(2026, 12, 31),
      DateTime.utc(2026, 12, 15),
      DateTime.utc(2026, 12, 1),
    ]);
  });

  test('watchMonth emits again when a night is saved', () async {
    final counts = <int>[];
    final subscription = repository
        .watchMonth(2026, 12)
        .listen((nights) => counts.add(nights.length));
    await pumpEventQueue();
    await repository.save(manualNight(DateTime.utc(2026, 12, 4)));
    await pumpEventQueue();
    await subscription.cancel();

    expect(counts, [0, 1]);
  });

  test('watchMonthsWithNights lists months newest first', () async {
    for (final day in [
      DateTime.utc(2026, 11, 3),
      DateTime.utc(2026, 11, 20),
      DateTime.utc(2027, 1, 2),
      DateTime.utc(2026, 9, 9),
    ]) {
      await repository.save(manualNight(day));
    }

    expect(await repository.watchMonthsWithNights().first, [
      (year: 2027, month: 1),
      (year: 2026, month: 11),
      (year: 2026, month: 9),
    ]);
  });

  test('delete leaves a tombstone that no read returns', () async {
    final day = DateTime.utc(2026, 12, 4);
    await repository.save(manualNight(day));
    await repository.save(manualNight(DateTime.utc(2026, 11, 4)));

    expect((await repository.delete(day)).isOk, isTrue);

    expect((await repository.get(day)).failureOrNull, isA<NotFoundFailure>());
    expect(await repository.watchMonth(2026, 12).first, isEmpty);
    expect(await repository.watchMonthsWithNights().first, [
      (year: 2026, month: 11),
    ]);
    final row = await (db.select(
      db.nights,
    )..where((n) => n.day.equals('2026-12-04'))).getSingle();
    expect(row.deleted, isTrue);
    expect(row.updatedAt.isAfter(DateTime.utc(2026, 12, 5, 9)), isTrue);
  });

  test('a tombstone keeps only the day, times and source', () async {
    final tracked = phoneNight()
        .withAlarm(WakeAlarm(at: DateTime.utc(2026, 12, 6, 7)))
        .withCheckIn(
          mood: 4,
          note: 'Coffee late',
          updatedAt: DateTime.utc(2026),
        )
        .withReportSeen()
        .withTags({NightTag.alcohol}, updatedAt: DateTime.utc(2026));
    expect(tracked.lightMinutes, isNotNull);
    expect(tracked.sounds, isNotNull);
    await repository.save(tracked);

    await repository.delete(tracked.day);

    final row = await (db.select(db.nights)).getSingle();
    expect(row.deleted, isTrue);
    expect(
      (row.startAt, row.endAt, row.source),
      (tracked.start, tracked.end, NightSource.phone),
    );
    expect(row.minutesAsleep, 0);
    expect(row.timeline, '[]');
    expect(row.tags, '[]');
    expect((row.scoreTotal, row.scoreParts), (0, '{}'));
    expect([
      row.minutesAwakeAfterOnset,
      row.latency,
      row.awakenings,
      row.efficiency,
      row.awakeMinutes,
      row.lightMinutes,
      row.deepMinutes,
      row.mood,
      row.note,
      row.alarmAt,
      row.alarmWindow,
      row.alarmRangAt,
      row.alarmSnoozes,
      row.snoringMinutes,
      row.coughs,
      row.talking,
      row.meanNoise,
    ], everyElement(isNull));
    expect([
      row.partial,
      row.edited,
      row.interrupted,
      row.lowSignal,
      row.reportSeen,
    ], everyElement(isFalse));
  });

  test('deletedPhoneStarts gives the starts of deleted phone nights', () async {
    final tracked = phoneNight();
    final manual = manualNight(DateTime.utc(2026, 12, 4));
    final kept = manualNight(DateTime.utc(2026, 12, 3));
    for (final night in [tracked, manual, kept]) {
      await repository.save(night);
    }
    expect((await repository.deletedPhoneStarts()).valueOrNull, isEmpty);

    await repository.delete(tracked.day);
    await repository.delete(manual.day);

    expect((await repository.deletedPhoneStarts()).valueOrNull, [
      tracked.start,
    ]);
  });

  test('upsert gives a tombstone as the deletion, not as a night', () async {
    final tracked = phoneNight();
    await repository.save(tracked);
    await repository.delete(tracked.day);
    final deletion = (await repository.deletion(tracked.day)).valueOrNull;
    (Night?, NightDeletion?)? seen;
    final none = await repository.upsert(tracked.day, (existing, deleted) {
      seen = (existing, deleted);
      return null;
    });
    expect(none.valueOrNull, isNull);
    expect(seen, (null, deletion));
    expect(deletion, isNotNull);
  });

  test('deletion gives a tombstone\'s source, times and time', () async {
    final tracked = phoneNight();
    await repository.save(tracked);
    expect((await repository.deletion(tracked.day)).valueOrNull, isNull);

    // Stored to the second.
    final before = DateTime.now().toUtc().subtract(const Duration(seconds: 1));
    await repository.delete(tracked.day);

    final deletion = (await repository.deletion(tracked.day)).valueOrNull!;
    expect(deletion.source, NightSource.phone);
    expect((deletion.start, deletion.end), (tracked.start, tracked.end));
    expect(deletion.at.isBefore(before), isFalse);
    expect(
      (await repository.deletion(DateTime.utc(2026, 12, 1))).valueOrNull,
      isNull,
    );
  });

  test('saving over a tombstone brings the day back', () async {
    final day = DateTime.utc(2026, 12, 4);
    await repository.save(manualNight(day));
    await repository.delete(day);
    await repository.save(manualNight(day));

    expect((await repository.get(day)).isOk, isTrue);
  });

  test('replace tombstones the old day and writes the new one', () async {
    final oldDay = DateTime.utc(2026, 12, 3);
    final moved = manualNight(DateTime.utc(2026, 12, 4));
    await repository.save(manualNight(oldDay));

    expect((await repository.replace(oldDay, moved)).isOk, isTrue);

    expect(
      (await repository.get(oldDay)).failureOrNull,
      isA<NotFoundFailure>(),
    );
    expect((await repository.get(moved.day)).valueOrNull, moved);
    final tombstone = await (db.select(
      db.nights,
    )..where((n) => n.day.equals('2026-12-03'))).getSingle();
    expect(tombstone.updatedAt, moved.updatedAt);
  });

  test('a tag no longer known reads as no tag', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));
    await repository.save(
      night.withTags({NightTag.nap}, updatedAt: night.updatedAt),
    );
    await db.customStatement('UPDATE nights SET tags = \'["nap","coffee"]\'');
    expect((await repository.get(night.day)).valueOrNull!.tags, {NightTag.nap});
  });
}
