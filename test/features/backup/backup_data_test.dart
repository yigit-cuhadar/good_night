import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/alarm/data/drift_alarm_settings_repository.dart';
import 'package:good_night/features/alarm/domain/alarm_settings.dart';
import 'package:good_night/features/backup/data/cloud_night_map.dart';
import 'package:good_night/features/backup/data/drift_cloud_copy_repository.dart';
import 'package:good_night/features/backup/data/drift_synced_settings_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_night_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_settings_repository.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';

import '../night/night_fixtures.dart';
import 'backup_fixtures.dart';

void main() {
  final day = DateTime.utc(2026, 12, 6);
  final tombstone = DeletedNight(day, (
    source: NightSource.phone,
    at: DateTime.utc(2026, 12, 7, 9),
    start: DateTime.utc(2026, 12, 5, 23),
    end: DateTime.utc(2026, 12, 6, 7),
  ));

  group('CloudNightMap', () {
    test('a night with every field reads back as it was, the device\'s own '
        'flags aside', () {
      final night = fullNight(day);
      final map = CloudNightMap.toMap(LiveNight(night));
      expect(map.containsKey('reportSeen'), isFalse);
      expect(map.containsKey('restored'), isFalse);
      expect(map['civilDawn'], Timestamp.fromDate(night.civilDawn!));
      expect(map['civilDusk'], Timestamp.fromDate(night.civilDusk!));
      expect(CloudNightMap.fromMap(day, map), LiveNight(night));
      final seen = fullNight(day).withReportSeen().onDevice(null);
      expect(CloudNightMap.toMap(LiveNight(seen)), map);
    });

    test('when the sounds played goes both ways; a document from before '
        'it was backed up reads as none', () {
      final night = fullNight(day);
      final map = CloudNightMap.toMap(LiveNight(night));
      expect(map['soundsPlayed'], [
        for (final p in night.soundsPlayed)
          {'from': Timestamp.fromDate(p.from), 'to': Timestamp.fromDate(p.to)},
      ]);
      final back = CloudNightMap.fromMap(day, map)! as LiveNight;
      expect(back.night.soundsPlayed, night.soundsPlayed);
      final old = CloudNightMap.fromMap(day, {...map}..remove('soundsPlayed'));
      expect((old! as LiveNight).night.soundsPlayed, isEmpty);
    });

    test('a manual night leaves out the fields it has no value for', () {
      final night = manualNight(day);
      final map = CloudNightMap.toMap(LiveNight(night));
      for (final key in [
        'latency',
        'efficiency',
        'alarm',
        'sounds',
        'mood',
        'soundsPlayed',
      ]) {
        expect(map.containsKey(key), isFalse, reason: key);
      }
      expect((map['score']! as Map).containsKey('efficiency'), isFalse);
      expect(CloudNightMap.fromMap(day, map), LiveNight(night));
    });

    test('a tombstone keeps its source, times and deletion', () {
      final map = CloudNightMap.toMap(tombstone);
      expect(map.keys, {'source', 'start', 'end', 'updatedAt', 'deleted'});
      expect(CloudNightMap.fromMap(day, map), tombstone);
    });

    test('times are kept to the millisecond', () {
      final night = manualNight(
        day,
        updatedAt: DateTime.utc(2026, 12, 6, 9, 0, 0, 1, 999),
      );
      final back = CloudNightMap.fromMap(
        day,
        CloudNightMap.toMap(LiveNight(night)),
      )!;
      expect(back.updatedAt, DateTime.utc(2026, 12, 6, 9, 0, 0, 1));
      expect(
        CloudNightMap.fingerprint(back),
        CloudNightMap.fingerprint(LiveNight(night)),
      );
    });

    test('a document that cannot be read is none', () {
      final map = CloudNightMap.toMap(LiveNight(manualNight(day)));
      expect(CloudNightMap.fromMap(day, {...map, 'source': 'pillow'}), isNull);
      expect(CloudNightMap.fromMap(day, {...map}..remove('score')), isNull);
    });

    test('fingerprints differ when the cloud copy would', () {
      final night = manualNight(day);
      final checkedIn = night.withCheckIn(
        mood: 3,
        note: null,
        updatedAt: night.updatedAt,
      );
      expect(
        CloudNightMap.fingerprint(LiveNight(night)),
        isNot(CloudNightMap.fingerprint(LiveNight(checkedIn))),
      );
      expect(
        CloudNightMap.fingerprint(LiveNight(night)),
        CloudNightMap.fingerprint(LiveNight(night.withReportSeen())),
      );
    });
  });

  group('FirestoreCloudNightRepository', () {
    test('writes nights by day and reads them back, skipping documents it '
        'cannot read', () async {
      final firestore = FakeFirebaseFirestore();
      final cloud = FirestoreCloudNightRepository(firestore);
      final night = fullNight(DateTime.utc(2026, 12, 7));
      expect((await cloud.put('u1', LiveNight(night))).isOk, isTrue);
      expect((await cloud.put('u1', tombstone)).isOk, isTrue);
      await firestore.doc('users/u1/nights/2026-12-08').set({'score': 80});
      await firestore
          .doc('users/u1/nights/not-a-day')
          .set(CloudNightMap.toMap(LiveNight(manualNight(day))));

      final doc = await firestore.doc('users/u1/nights/2026-12-07').get();
      expect(doc.data()!['updatedAt'], isA<Timestamp>());
      final fetched = await cloud.fetch('u1');
      expect(fetched.failureOrNull, isNull);
      expect(
        fetched.valueOrNull,
        unorderedEquals([tombstone, LiveNight(night)]),
      );
      expect((await cloud.fetch('u2')).valueOrNull, isEmpty);
    });
  });

  test('FirestoreCloudSettingsRepository keeps each group\'s value', () async {
    final firestore = FakeFirebaseFirestore();
    final cloud = FirestoreCloudSettingsRepository(firestore);
    await cloud.put('u1', 'alarm', '{"snooze":9}');
    await cloud.put('u1', 'sounds', '{"saveClips":false}');
    await firestore.doc('users/u1/settings/odd').set({'value': 3});
    expect((await firestore.doc('users/u1/settings/alarm').get()).data(), {
      'value': '{"snooze":9}',
    });
    final fetched = await cloud.fetch('u1');
    expect(fetched.failureOrNull, isNull);
    expect(fetched.valueOrNull, {
      'alarm': '{"snooze":9}',
      'sounds': '{"saveClips":false}',
    });
  });

  test('FirestoreCloudSettingsRepository keeps the saved mix as fields, '
      'read back as the device wrote it', () async {
    final firestore = FakeFirebaseFirestore();
    final cloud = FirestoreCloudSettingsRepository(firestore);
    const json =
        '{"layers":[{"id":"rain","volume":0.5}],"theme":"rainy_cabin",'
        '"timerMinutes":45}';
    await cloud.put('u1', 'soundscape', json);
    expect((await firestore.doc('users/u1/settings/soundscape').get()).data(), {
      'layers': [
        {'id': 'rain', 'volume': .5},
      ],
      'theme': 'rainy_cabin',
      'timerMinutes': 45,
    });
    expect((await cloud.fetch('u1')).valueOrNull, {'soundscape': json});
    // Fields in another order read as the same string.
    await firestore.doc('users/u2/settings/soundscape').set({
      'timerMinutes': 45,
      'theme': 'rainy_cabin',
      'layers': [
        {'volume': .5, 'id': 'rain'},
      ],
    });
    expect((await cloud.fetch('u2')).valueOrNull, {'soundscape': json});
  });

  group('on the device', () {
    late AppDatabase db;

    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('DriftCloudCopyRepository agrees per user, forgetting another '
        'user\'s copies', () async {
      final copies = DriftCloudCopyRepository(db);
      final night = LiveNight(manualNight(day));
      expect((await copies.owner()).valueOrNull, isNull);

      await copies.adopt('u1');
      expect((await copies.owner()).valueOrNull, 'u1');
      expect((await copies.agreed(night)).valueOrNull, isFalse);
      await copies.agree(night);
      await copies.agreeSetting('alarm', '{}');
      expect((await copies.agreed(night)).valueOrNull, isTrue);
      final changed = LiveNight(
        night.night.withCheckIn(mood: 2, note: null, updatedAt: day),
      );
      expect((await copies.agreed(changed)).valueOrNull, isFalse);
      expect((await copies.settings()).valueOrNull, {'alarm': '{}'});

      await copies.adopt('u2');
      expect((await copies.owner()).valueOrNull, 'u2');
      expect((await copies.agreed(night)).valueOrNull, isFalse);
      expect((await copies.settings()).valueOrNull, isEmpty);
    });

    test('the rules accept the synced groups, and no other', () {
      final groups = [
        for (final g in DriftSyncedSettingsRepository.groups) "'$g'",
      ].join(', ');
      expect(
        File('firestore.rules')
            .readAsStringSync()
            .replaceAll(RegExp(r'\s+'), ' '),
        contains('return group in [$groups]'),
      );
    });

    test('DriftSyncedSettingsRepository reads and writes only the user\'s '
        'choices', () async {
      final settings = DriftSyncedSettingsRepository(db);
      await DriftAlarmSettingsRepository(db)
          .save(const AlarmSettings(snoozeLimit: 1));
      await db
          .into(db.settings)
          .insert(SettingsCompanion.insert(key: 'microphone', value: '2'));
      final read = (await settings.read()).valueOrNull!;
      expect(read.keys, ['alarm']);

      await settings.write('sounds', '{"saveClips":false}');
      await settings.write('microphone', '0');
      final rows = {
        for (final row in await db.select(db.settings).get())
          row.key: row.value,
      };
      expect(rows['sounds'], '{"saveClips":false}');
      expect(rows['microphone'], '2');
    });

    test('DriftNightRepository lists nights and tombstones by day and tells '
        'of changes', () async {
      final nights = DriftNightRepository(db);
      final changes = <void>[];
      final watching = nights.watchChanges().listen(changes.add);
      final later = DateTime.utc(2026, 12, 7);
      await nights.save(manualNight(later));
      await nights.save(manualNight(day));
      await nights.delete(later);
      await pumpEventQueue();

      final entries = (await nights.entries()).valueOrNull!;
      expect(entries.first, LiveNight(manualNight(day)));
      expect(entries.last, isA<DeletedNight>());
      expect(entries.last.day, later);
      expect(changes, isNotEmpty);
      await watching.cancel();
    });
  });
}
