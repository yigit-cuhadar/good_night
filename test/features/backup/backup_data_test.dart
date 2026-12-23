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
import 'package:good_night/features/backup/data/firestore_cloud_mix_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_night_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_settings_repository.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'backup_fixtures.dart';

class _MockFirestore extends Mock implements FirebaseFirestore {}

// Mocked only here, to see what is asked of it.
// ignore: subtype_of_sealed_class
class _MockCollection extends Mock
    implements CollectionReference<Map<String, dynamic>> {}

class _MockSnapshot extends Mock
    implements QuerySnapshot<Map<String, dynamic>> {}

// ignore: subtype_of_sealed_class
class _MockDocument extends Mock
    implements DocumentReference<Map<String, dynamic>> {}

// ignore: subtype_of_sealed_class
class _MockDocumentSnapshot extends Mock
    implements DocumentSnapshot<Map<String, dynamic>> {}

void main() {
  setUpAll(() => registerFallbackValue(const GetOptions()));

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

    test('a note is cut to what the rules take, never through an '
        'emoji', () {
      Object? sent(String note) => CloudNightMap.toMap(
        LiveNight(
          manualNight(day).withCheckIn(mood: 3, note: note, updatedAt: day),
        ),
      )['note'];
      final longest = 'x' * Night.maxNote;
      expect(sent(longest), longest);
      expect(sent('$longest and more'), longest);
      expect(sent('x${'\u{1F634}' * 1000}'), 'x${'\u{1F634}' * 999}');
      expect(
        File('firestore.rules').readAsStringSync(),
        contains("data.get('note', '').size() <= ${Night.maxNote}"),
      );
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
    test('writes nights by day and reads them back, telling the days it '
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
      final fetched = await cloud.fetch('u1', fromServer: true);
      expect(fetched.failureOrNull, isNull);
      expect(
        fetched.valueOrNull!.nights,
        unorderedEquals([tombstone, LiveNight(night)]),
      );
      expect(fetched.valueOrNull!.unreadable, {DateTime.utc(2026, 12, 8)});
      final other = (await cloud.fetch('u2', fromServer: true)).valueOrNull!;
      expect(other.nights, isEmpty);
      expect(other.unreadable, isEmpty);

      final some = await cloud.fetchDays('u1', {
        night.day,
        DateTime.utc(2026, 12, 8),
        DateTime.utc(2026, 12, 9),
      });
      expect(some.valueOrNull?.nights, [LiveNight(night)]);
      expect(some.valueOrNull?.unreadable, {DateTime.utc(2026, 12, 8)});
    });
  });

  test('from the server, nights, settings and mixes are never read from the '
      'cache', () async {
    // The fake Firestore ignores which one was asked for.
    final firestore = _MockFirestore();
    final collection = _MockCollection();
    final snapshot = _MockSnapshot();
    when(() => firestore.collection(any())).thenReturn(collection);
    when(() => collection.get(any())).thenAnswer((_) async => snapshot);
    when(() => snapshot.docs).thenReturn([]);
    for (final fetch in [
      FirestoreCloudNightRepository(firestore).fetch,
      FirestoreCloudSettingsRepository(firestore).fetch,
      FirestoreCloudMixRepository(firestore).fetch,
    ]) {
      for (final (fromServer, source) in [
        (true, Source.server),
        (false, Source.serverAndCache),
      ]) {
        expect((await fetch('u1', fromServer: fromServer)).isOk, isTrue);
        final asked = verify(() => collection.get(captureAny())).captured;
        expect((asked.single as GetOptions).source, source);
      }
    }
    final document = _MockDocument();
    final read = _MockDocumentSnapshot();
    when(() => collection.doc('2026-12-06')).thenReturn(document);
    when(() => document.get(any())).thenAnswer((_) async => read);
    when(read.data).thenReturn(null);
    final nights = FirestoreCloudNightRepository(firestore);
    expect((await nights.fetchDays('u1', {day})).valueOrNull?.nights, isEmpty);
    final asked = verify(() => document.get(captureAny())).captured;
    expect((asked.single as GetOptions).source, Source.server);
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
    final fetched = await cloud.fetch('u1', fromServer: true);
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
    expect((await cloud.fetch('u1', fromServer: false)).valueOrNull, {
      'soundscape': json,
    });
    // Fields in another order read as the same string.
    await firestore.doc('users/u2/settings/soundscape').set({
      'timerMinutes': 45,
      'theme': 'rainy_cabin',
      'layers': [
        {'volume': .5, 'id': 'rain'},
      ],
    });
    expect((await cloud.fetch('u2', fromServer: false)).valueOrNull, {
      'soundscape': json,
    });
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
      final elsewhere = LiveNight(
        night.night.withTags({NightTag.nap}, updatedAt: day),
      );
      for (final (device, cloud, both) in [
        (changed, elsewhere, true),
        (changed, night, false),
        (night, elsewhere, false),
      ]) {
        final found = await copies.bothChanged(device, cloud);
        expect(found.valueOrNull, both);
      }
      expect((await copies.settings()).valueOrNull, {'alarm': '{}'});

      await copies.adopt('u2');
      expect((await copies.owner()).valueOrNull, 'u2');
      expect((await copies.agreed(night)).valueOrNull, isFalse);
      expect((await copies.nights()).valueOrNull, isEmpty);
      expect((await copies.settings()).valueOrNull, isEmpty);
    });

    test("DriftCloudCopyRepository has a new user's first pull due until it "
        'is done', () async {
      final copies = DriftCloudCopyRepository(db);
      expect((await copies.firstPullDue()).valueOrNull, isFalse);
      await copies.adopt('u1');
      await copies.agree(LiveNight(manualNight(day)));
      expect((await copies.firstPullDue()).valueOrNull, isTrue);
      await copies.firstPullDone();
      expect((await copies.firstPullDue()).valueOrNull, isFalse);
      expect((await copies.owner()).valueOrNull, 'u1');
      expect((await copies.nights()).valueOrNull, {day});
      await copies.adopt('u2');
      expect((await copies.firstPullDue()).valueOrNull, isTrue);
    });

    group('DriftCloudCopyRepository keeps who made a deletion', () {
      late DriftNightRepository nights;
      late DriftCloudCopyRepository copies;
      final other = DateTime.utc(2026, 12, 7);

      setUp(() {
        nights = DriftNightRepository(db);
        copies = DriftCloudCopyRepository(db);
      });

      /// The days whose deletion is not the owner's.
      Future<Set<DateTime>> others() async {
        final entries = (await nights.entries()).valueOrNull!;
        final found = await copies.othersDeletions(entries);
        return {for (final entry in found.valueOrNull!) entry.day};
      }

      test('the owner until the user changes, whoever comes after', () async {
        await copies.adopt('a1');
        await nights.save(manualNight(day));
        await copies.agree(LiveNight(manualNight(day)));
        await nights.delete(day);
        expect(await others(), isEmpty);

        await copies.adopt('g1');
        expect(await others(), {day});
        await nights.save(manualNight(other));
        await nights.delete(other);
        expect(await others(), {day});
        // Two guests on, the first is still whose it was.
        await copies.adopt('g2');
        expect(await others(), {day, other});

        await copies.adopt('a1');
        expect(await others(), {other});
        // Agreed on the day, but not on the deletion: it is still to be sent.
        expect((await copies.nights()).valueOrNull, {day});
        final entries = (await nights.entries()).valueOrNull!;
        expect((await copies.agreed(entries.first)).valueOrNull, isFalse);
        // Nor did the backup's night change since, as far as is known.
        final both = await copies.bothChanged(
          entries.first,
          LiveNight(manualNight(day)),
        );
        expect(both.valueOrNull, isFalse);
      });

      test("nobody's before the first user", () async {
        await nights.save(manualNight(day));
        await nights.delete(day);
        await copies.adopt('a1');
        expect(await others(), {day});
      });

      test('another deletion of the day is its own', () async {
        await copies.adopt('g1');
        await nights.save(manualNight(day));
        await nights.delete(day);
        await copies.adopt('a1');
        expect(await others(), {day});
        await nights.save(manualNight(day));
        expect(await others(), isEmpty);
        // The clock's milliseconds tell the two apart.
        await Future<void>.delayed(const Duration(milliseconds: 5));
        await nights.delete(day);
        expect(await others(), isEmpty);
        await copies.adopt('g2');
        expect(await others(), {day});
        await copies.adopt('a1');
        expect(await others(), isEmpty);
        // Never agreed on: nothing says a1's backup had the night.
        expect((await copies.nights()).valueOrNull, isEmpty);
      });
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
