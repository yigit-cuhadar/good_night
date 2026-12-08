import 'package:drift/drift.dart' show Value, Variable, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/data/drift_alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/sounds/data/drift_sound_event_repository.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:forge_sun/sun.dart';
import 'package:good_night/features/training/data/drift_training_queue_repository.dart';

import '../../features/night/night_fixtures.dart';
import 'generated/schema.dart';
import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;
import 'generated/schema_v4.dart' as v4;
import 'generated/schema_v5.dart' as v5;
import 'generated/schema_v6.dart' as v6;
import 'generated/schema_v7.dart' as v7;
import 'generated/schema_v8.dart' as v8;
import 'generated/schema_v9.dart' as v9;
import 'generated/schema_v10.dart' as v10;
import 'generated/schema_v11.dart' as v11;
import 'generated/schema_v12.dart' as v12;
import 'generated/schema_v13.dart' as v13;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('v1 to now keeps a night and adds an empty check-in', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));

    // The night's v1 row: today's row without the columns v2 and v3 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('mood')
          ..remove('note')
          ..remove('report_seen')
          ..remove('alarm_at')
          ..remove('alarm_window')
          ..remove('alarm_rang_at')
          ..remove('alarm_snoozes')
          ..remove('snoring_minutes')
          ..remove('coughs')
          ..remove('talking')
          ..remove('mean_noise')
          ..remove('rem_minutes')
          ..remove('source_name')
          ..remove('phone_start')
          ..remove('sunrise_at')
          ..remove('sunset_at')
          ..remove('tags')
          ..remove('civil_dawn_at')
          ..remove('civil_dusk_at')
          ..remove('restored')
          ..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(1);
    final old = v1.DatabaseAtV1(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.reportSeen, isFalse);
    expect(migrated.mood, isNull);
    await db.close();
  });

  test('v2 to now keeps a night without an alarm and adds settings', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));

    // The night's v2 row: today's row without the columns v3 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('alarm_at')
          ..remove('alarm_window')
          ..remove('alarm_rang_at')
          ..remove('alarm_snoozes')
          ..remove('snoring_minutes')
          ..remove('coughs')
          ..remove('talking')
          ..remove('mean_noise')
          ..remove('rem_minutes')
          ..remove('source_name')
          ..remove('phone_start')
          ..remove('sunrise_at')
          ..remove('sunset_at')
          ..remove('tags')
          ..remove('civil_dawn_at')
          ..remove('civil_dusk_at')
          ..remove('restored')
          ..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(2);
    final old = v2.DatabaseAtV2(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.alarm, isNull);
    expect(
      (await DriftAlarmSettingsRepository(db).get()).valueOrNull,
      const AlarmSettings(),
    );
    await db.close();
  });

  test('v3 to now keeps a night without sounds and adds their table', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6))
        .withAlarm(WakeAlarm(at: DateTime.utc(2026, 12, 6, 7)));

    // The night's v3 row: today's row without the columns v4 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('snoring_minutes')
          ..remove('coughs')
          ..remove('talking')
          ..remove('mean_noise')
          ..remove('rem_minutes')
          ..remove('source_name')
          ..remove('phone_start')
          ..remove('sunrise_at')
          ..remove('sunset_at')
          ..remove('tags')
          ..remove('civil_dawn_at')
          ..remove('civil_dusk_at')
          ..remove('restored')
          ..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(3);
    final old = v3.DatabaseAtV3(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.sounds, isNull);
    final events = DriftSoundEventRepository(
      db,
      folder: () async => '/none',
    ).watchNight(night.day);
    expect(await events.first, isEmpty);
    await db.close();
  });

  test('v4 to now keeps the sounds, without a confidence', () async {
    final schema = await verifier.schemaAt(4);
    final old = v4.DatabaseAtV4(schema.newConnection());
    await old
        .into(old.soundEvents)
        .insert(
          v4.SoundEventsCompanion.insert(
            day: '2026-12-06',
            id: 'e000',
            at: DateTime.utc(2026, 12, 6, 1).toIso8601String(),
            lengthMs: 3000,
            kind: 'snoring',
            peak: -40,
          ),
        );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final events = await DriftSoundEventRepository(
      db,
      folder: () async => '/none',
    ).watchNight(DateTime.utc(2026, 12, 6)).first;
    expect(events.single.kind, SoundKind.snoring);
    expect(events.single.confidence, isNull);
    await db.close();
  });

  test('v5 to v6 keeps the sounds, none of a deleted night', () async {
    final schema = await verifier.schemaAt(5);
    final old = v5.DatabaseAtV5(schema.newConnection());
    await old
        .into(old.soundEvents)
        .insert(
          v5.SoundEventsCompanion.insert(
            day: '2026-12-06',
            id: 'e000',
            at: DateTime.utc(2026, 12, 6, 1).toIso8601String(),
            lengthMs: 3000,
            kind: 'snoring',
            peak: -40,
          ),
        );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final events = await DriftSoundEventRepository(
      db,
      folder: () async => '/none',
    ).watchNight(DateTime.utc(2026, 12, 6)).first;
    expect(events.single.id, 'e000');
    await db.close();
  });

  test(
    'v6 to now keeps a night, without REM, source, phone start, vitals or sun',
    () async {
      final night = manualNight(DateTime.utc(2026, 12, 6));

      // The night's v6 row: today's row without the columns v7 added.
      final today = AppDatabase(NativeDatabase.memory());
      await DriftNightRepository(today).save(night);
      final row =
          {
              ...(await today.customSelect('SELECT * FROM nights').getSingle())
                  .data,
            }
            ..remove('rem_minutes')
            ..remove('source_name')
            ..remove('phone_start')
            ..remove('sunrise_at')
            ..remove('sunset_at')
            ..remove('tags')
            ..remove('civil_dawn_at')
            ..remove('civil_dusk_at')
            ..remove('restored')
            ..remove('sounds_played');
      await today.close();

      final schema = await verifier.schemaAt(6);
      final old = v6.DatabaseAtV6(schema.newConnection());
      await old.customInsert(
        'INSERT INTO nights (${row.keys.join(', ')}) '
        'VALUES (${List.filled(row.length, '?').join(', ')})',
        variables: [for (final value in row.values) Variable(value)],
      );
      await old.close();

      final db = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(db, 14);
      final nights = DriftNightRepository(db);
      final migrated = (await nights.get(night.day)).valueOrNull!;
      expect(migrated, night);
      expect(
        (
          migrated.remMinutes,
          migrated.sourceName,
          migrated.phoneStart,
          migrated.sunrise,
        ),
        (null, null, null, null),
      );
      expect((await nights.vitals(night.day)).valueOrNull, isNull);
      await db.close();
    },
  );

  test('v7 to now keeps a night and adds no sun to it', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));

    // The night's v7 row: today's row without the columns v8 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('sunrise_at')
          ..remove('sunset_at')
          ..remove('tags')
          ..remove('civil_dawn_at')
          ..remove('civil_dusk_at')
          ..remove('restored')
          ..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(7);
    final old = v7.DatabaseAtV7(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect((migrated.sunrise, migrated.sunset), (null, null));
    await db.close();
  });

  test('v8 to now keeps a night and adds no tags to it', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));

    // The night's v8 row: today's row without the column v9 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('tags')
          ..remove('civil_dawn_at')
          ..remove('civil_dusk_at')
          ..remove('restored')
          ..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(8);
    final old = v8.DatabaseAtV8(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.tags, isEmpty);
    await db.close();
  });

  test('v9 to now keeps a night with its sun and adds no twilight', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6)).withSun(
      SunDay(
        sunrise: DateTime.utc(2026, 12, 6, 7, 39),
        sunset: DateTime.utc(2026, 12, 6, 17, 14),
      ),
    );

    // The night's v9 row: today's row without the columns v10 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('civil_dawn_at')
          ..remove('civil_dusk_at')
          ..remove('restored')
          ..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(9);
    final old = v9.DatabaseAtV9(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.sunrise, DateTime.utc(2026, 12, 6, 7, 39));
    expect((migrated.civilDawn, migrated.civilDusk), (null, null));
    await db.close();
  });

  test(
    'v10 to now keeps a night, not restored, and adds the cloud copies',
    () async {
      final night = manualNight(DateTime.utc(2026, 12, 6));

      // The night's v10 row: today's row without the column v11 added.
      final today = AppDatabase(NativeDatabase.memory());
      await DriftNightRepository(today).save(night);
      final row =
          {
              ...(await today.customSelect('SELECT * FROM nights').getSingle())
                  .data,
            }
            ..remove('restored')
            ..remove('sounds_played');
      await today.close();

      final schema = await verifier.schemaAt(10);
      final old = v10.DatabaseAtV10(schema.newConnection());
      await old.customInsert(
        'INSERT INTO nights (${row.keys.join(', ')}) '
        'VALUES (${List.filled(row.length, '?').join(', ')})',
        variables: [for (final value in row.values) Variable(value)],
      );
      await old.close();

      final db = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(db, 14);
      final migrated = (await DriftNightRepository(db).get(night.day))
          .valueOrNull!;
      expect(migrated, night);
      expect(migrated.restored, isFalse);
      expect(await db.select(db.cloudCopies).get(), isEmpty);
      await db.close();
    },
  );

  test('v11 to v12 keeps the sounds, without a model or a label', () async {
    final schema = await verifier.schemaAt(11);
    final old = v11.DatabaseAtV11(schema.newConnection());
    await old
        .into(old.soundEvents)
        .insert(
          v11.SoundEventsCompanion.insert(
            day: '2026-12-06',
            id: 'e000',
            at: DateTime.utc(2026, 12, 6, 1).toIso8601String(),
            lengthMs: 3000,
            kind: 'snoring',
            peak: -40,
            confidence: const Value(0.7),
          ),
        );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final event = (await DriftSoundEventRepository(
      db,
      folder: () async => '/none',
    ).watchNight(DateTime.utc(2026, 12, 6)).first).single;
    expect((event.kind, event.confidence), (SoundKind.snoring, 0.7));
    expect((event.model, event.label), (null, null));
    await db.close();
  });

  test('v12 to v13 keeps a night and adds an empty training queue', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row = {
      ...(await today.customSelect('SELECT * FROM nights').getSingle()).data,
    }..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(12);
    final old = v12.DatabaseAtV12(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    expect((await DriftNightRepository(db).get(night.day)).valueOrNull, night);
    expect((await DriftTrainingQueueRepository(db).all()).valueOrNull, isEmpty);
    await db.close();
  });

  test('v13 to v14 keeps a night and adds no sounds played', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));

    // The night's v13 row: today's row without the column v14 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row = {
      ...(await today.customSelect('SELECT * FROM nights').getSingle()).data,
    }..remove('sounds_played');
    await today.close();

    final schema = await verifier.schemaAt(13);
    final old = v13.DatabaseAtV13(schema.newConnection());
    await old.customInsert(
      'INSERT INTO nights (${row.keys.join(', ')}) '
      'VALUES (${List.filled(row.length, '?').join(', ')})',
      variables: [for (final value in row.values) Variable(value)],
    );
    await old.close();

    final db = AppDatabase(schema.newConnection());
    await verifier.migrateAndValidate(db, 14);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.soundsPlayed, isEmpty);
    await db.close();
  });
}
