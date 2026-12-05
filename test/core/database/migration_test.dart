import 'package:drift/drift.dart' show Variable, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/data/drift_alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';

import '../../features/night/night_fixtures.dart';
import 'generated/schema.dart';
import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;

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
          ..remove('alarm_snoozes');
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
    await verifier.migrateAndValidate(db, 3);
    final migrated = (await DriftNightRepository(db).get(night.day))
        .valueOrNull!;
    expect(migrated, night);
    expect(migrated.reportSeen, isFalse);
    expect(migrated.mood, isNull);
    await db.close();
  });

  test('v2 to v3 keeps a night without an alarm and adds settings', () async {
    final night = manualNight(DateTime.utc(2026, 12, 6));

    // The night's v2 row: today's row without the columns v3 added.
    final today = AppDatabase(NativeDatabase.memory());
    await DriftNightRepository(today).save(night);
    final row =
        {...(await today.customSelect('SELECT * FROM nights').getSingle()).data}
          ..remove('alarm_at')
          ..remove('alarm_window')
          ..remove('alarm_rang_at')
          ..remove('alarm_snoozes');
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
    await verifier.migrateAndValidate(db, 3);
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
}
