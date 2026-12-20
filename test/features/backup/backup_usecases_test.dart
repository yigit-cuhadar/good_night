import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/account/data/device_account_data.dart';
import 'package:good_night/features/backup/data/cloud_night_map.dart';
import 'package:good_night/features/backup/data/drift_cloud_copy_repository.dart';
import 'package:good_night/features/backup/data/drift_synced_mix_repository.dart';
import 'package:good_night/features/backup/data/drift_synced_settings_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_mix_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_night_repository.dart';
import 'package:good_night/features/backup/data/firestore_cloud_settings_repository.dart';
import 'package:good_night/features/backup/domain/backup_repositories.dart';
import 'package:good_night/features/backup/domain/backup_usecases.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/soundscape/data/drift_named_mix_repository.dart';
import 'package:good_night/features/soundscape/data/drift_saved_sounds_repository.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'backup_fixtures.dart';

class _MockDeleteNight extends Mock implements DeleteNightAndSounds {}

class _MockRestoreClips extends Mock implements RestoreNightClips {}

class _MockForgetClips extends Mock implements ForgetClipBackups {}

class _MockStoredProfile extends Mock implements GetStoredProfile {}

class _MockRestoreAnswers extends Mock implements RestoreOnboardingAnswers {}

/// The Firestore nights, counting what is sent and able to hold a send.
class _CountingCloud implements CloudNightRepository {
  _CountingCloud(this._cloud);

  final CloudNightRepository _cloud;
  final sent = <DateTime>[];
  Completer<void>? gate;

  @override
  Future<Result<List<NightEntry>>> fetch(String uid) => _cloud.fetch(uid);

  @override
  Future<Result<void>> put(String uid, NightEntry entry) async {
    await gate?.future;
    sent.add(entry.day);
    return _cloud.put(uid, entry);
  }
}

void main() {
  final monday = DateTime.utc(2026, 12, 7);
  final tuesday = DateTime.utc(2026, 12, 8);
  final wednesday = DateTime.utc(2026, 12, 9);

  late AppDatabase db;
  late FakeFirebaseFirestore firestore;
  late DriftNightRepository nights;
  late _CountingCloud cloud;
  late FirestoreCloudSettingsRepository cloudSettings;
  late DriftSyncedSettingsRepository settings;
  late DriftSyncedMixRepository mixes;
  late FirestoreCloudMixRepository cloudMixes;
  late BackupHold hold;
  late _MockDeleteNight deleteNight;
  late _MockRestoreClips restoreClips;
  late _MockForgetClips forgetClips;
  late _MockStoredProfile storedProfile;
  late _MockRestoreAnswers restoreAnswers;
  late SyncBackup sync;
  final clock = DateTime.utc(2026, 12, 9, 7);

  setUpAll(() {
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(_profile);
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    firestore = FakeFirebaseFirestore();
    nights = DriftNightRepository(db);
    cloud = _CountingCloud(FirestoreCloudNightRepository(firestore));
    cloudSettings = FirestoreCloudSettingsRepository(firestore);
    settings = DriftSyncedSettingsRepository(db);
    mixes = DriftSyncedMixRepository(db);
    cloudMixes = FirestoreCloudMixRepository(firestore);
    hold = BackupHold();
    deleteNight = _MockDeleteNight();
    restoreClips = _MockRestoreClips();
    forgetClips = _MockForgetClips();
    storedProfile = _MockStoredProfile();
    restoreAnswers = _MockRestoreAnswers();
    when(() => storedProfile(any()))
        .thenAnswer((_) async => const Ok((consented: true, profile: null)));
    when(() => restoreAnswers(any())).thenAnswer((_) async => const Ok(null));
    when(() => deleteNight(any())).thenAnswer((call) async {
      return nights.delete(call.positionalArguments.single as DateTime);
    });
    when(() => restoreClips(any())).thenAnswer((_) async => const Ok(null));
    when(() => forgetClips()).thenAnswer((_) async => const Ok(null));
    sync = SyncBackup(
      nights,
      cloud,
      settings,
      cloudSettings,
      mixes,
      cloudMixes,
      DriftCloudCopyRepository(db),
      hold,
      deleteNight,
      restoreClips,
      forgetClips,
      storedProfile,
      restoreAnswers,
      now: () => clock,
    );
  });

  tearDown(() => db.close());

  Future<void> putCloud(String uid, NightEntry entry) => firestore
      .doc('users/$uid/nights/${_key(entry.day)}')
      .set(CloudNightMap.toMap(entry));

  Future<Map<String, Object?>?> cloudNight(String uid, DateTime day) async =>
      (await firestore.doc('users/$uid/nights/${_key(day)}').get()).data();

  Future<Night> deviceNight(DateTime day) async =>
      (await nights.get(day)).valueOrNull!;

  group('SyncBackup', () {
    test('the first run sends every night, tombstones included, and the '
        'settings, and forgets the clips\' backup of the user before; then '
        'only changes go', () async {
      await nights.save(manualNight(monday));
      await nights.save(manualNight(tuesday));
      await nights.delete(tuesday);
      await settings.write('alarm', '{"snooze":10}');

      expect((await sync((uid: 'g1', pull: false))).isOk, isTrue);
      verify(() => forgetClips()).called(1);
      expect(cloud.sent, [monday, tuesday]);
      expect((await cloudNight('g1', monday))?['deleted'], isFalse);
      expect((await cloudNight('g1', tuesday))?['deleted'], isTrue);
      expect((await firestore.doc('users/g1/settings/alarm').get()).data(), {
        'value': '{"snooze":10}',
      });

      cloud.sent.clear();
      expect((await sync((uid: 'g1', pull: true))).isOk, isTrue);
      expect(cloud.sent, isEmpty);
      verifyNever(() => forgetClips());

      final checkedIn = (await deviceNight(monday)).withCheckIn(
        mood: 5,
        note: null,
        updatedAt: DateTime.utc(2026, 12, 7, 10),
      );
      await nights.save(checkedIn);
      expect((await sync((uid: 'g1', pull: false))).isOk, isTrue);
      expect(cloud.sent, [monday]);
      expect((await cloudNight('g1', monday))?['mood'], 5);
    });

    test('signing in to an account takes its nights and settings back, with '
        'the kept clips of a restored night, and sends the device\'s later '
        'ones', () async {
      // The account's backup, from another phone.
      await putCloud('a1', LiveNight(fullNight(monday)));
      await putCloud(
        'a1',
        LiveNight(manualNight(tuesday, updatedAt: DateTime.utc(2026, 12, 8))),
      );
      await putCloud(
        'a1',
        LiveNight(manualNight(wednesday, updatedAt: DateTime.utc(2026, 12, 9))),
      );
      await firestore.doc('users/a1/settings/alarm').set({
        'value': '{"snooze":15}',
      });
      // This phone's guest: Tuesday later than the account's, Wednesday
      // earlier and seen.
      await nights.save(
        manualNight(tuesday, updatedAt: DateTime.utc(2026, 12, 8, 12)),
      );
      await nights.save(
        manualNight(
          wednesday,
          updatedAt: DateTime.utc(2026, 12, 9),
        ).withReportSeen(),
      );
      await nights.upsert(
        wednesday,
        (night, _) => night!.withCheckIn(
          mood: 1,
          note: null,
          updatedAt: DateTime.utc(2026, 12, 8, 23),
        ),
      );
      await settings.write('alarm', '{"snooze":5}');
      await settings.write('sounds', '{"saveClips":false}');
      await sync((uid: 'g1', pull: true));
      cloud.sent.clear();

      expect((await sync((uid: 'a1', pull: true))).isOk, isTrue);

      final restored = await deviceNight(monday);
      expect(restored.restored, isTrue);
      expect(
        restored.withReportSeen(),
        fullNight(monday).onDevice(null).withReportSeen(),
      );
      expect(restored.soundsPlayed, fullNight(monday).soundsPlayed);
      verify(() => restoreClips(monday)).called(1);
      // The account's Wednesday is later: taken, the device's flags kept.
      final taken = await deviceNight(wednesday);
      expect(taken.mood, isNull);
      expect((taken.reportSeen, taken.restored), (true, false));
      verifyNever(() => restoreClips(wednesday));
      // The device's Tuesday is later: sent.
      expect(cloud.sent, [tuesday]);
      expect(
        (await cloudNight('a1', tuesday))?['updatedAt'],
        CloudNightMap.toMap(
          LiveNight(
            manualNight(tuesday, updatedAt: DateTime.utc(2026, 12, 8, 12)),
          ),
        )['updatedAt'],
      );
      // The account's settings replace the device's; the rest are sent.
      expect((await settings.read()).valueOrNull, {
        'alarm': '{"snooze":15}',
        'sounds': '{"saveClips":false}',
      });
      expect((await firestore.doc('users/a1/settings/sounds').get()).data(), {
        'value': '{"saveClips":false}',
      });
    });

    test('a later tombstone in the cloud deletes the device\'s night once; '
        'tombstones on both sides send nothing', () async {
      await nights.save(manualNight(monday));
      await nights.save(manualNight(tuesday));
      await nights.delete(tuesday);
      await sync((uid: 'u1', pull: true));
      final deleted = DeletedNight(monday, (
        source: NightSource.manual,
        at: DateTime.utc(2030),
        start: manualNight(monday).start,
        end: manualNight(monday).end,
      ));
      await putCloud('u1', deleted);
      await putCloud(
        'u1',
        DeletedNight(tuesday, (
          source: NightSource.manual,
          at: DateTime.utc(2030),
          start: manualNight(tuesday).start,
          end: manualNight(tuesday).end,
        )),
      );
      cloud.sent.clear();

      expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
      verify(() => deleteNight(monday)).called(1);
      expect((await nights.get(monday)).failureOrNull, isA<NotFoundFailure>());
      // Monday's own tombstone goes back; Tuesday's stays agreed.
      expect(cloud.sent, [monday]);

      cloud.sent.clear();
      await putCloud('u1', deleted);
      expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
      verifyNever(() => deleteNight(any()));
      expect(cloud.sent, isEmpty);
    });

    test('a night changed only by when the sounds played is sent', () async {
      await nights.save(fullNight(monday).withSoundsPlayed(const []));
      await sync((uid: 'u1', pull: true));
      cloud.sent.clear();
      final played = fullNight(monday).soundsPlayed;
      await nights.upsert(
        monday,
        (night, _) => night!.withSoundsPlayed(played),
      );

      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      expect(cloud.sent, [monday]);
      final sent = CloudNightMap.fromMap(
        monday,
        (await cloudNight('u1', monday))!,
      );
      expect((sent! as LiveNight).night.soundsPlayed, played);
    });

    test('a night the cloud holds older than the device\'s is sent again, '
        'though agreed before', () async {
      await nights.save(manualNight(monday));
      await sync((uid: 'u1', pull: true));
      await putCloud(
        'u1',
        LiveNight(manualNight(monday, updatedAt: DateTime.utc(2020))),
      );
      cloud.sent.clear();

      await sync((uid: 'u1', pull: true));
      expect(cloud.sent, [monday]);
      expect(await deviceNight(monday), manualNight(monday));
    });

    test('the mix to open on and its named mix go to the backup and come back '
        'on a new phone, unchanged by the trip', () async {
      const mix = SoundMix(
        theme: 'rainy_cabin',
        layers: [
          SoundMixLayer(id: 'rain', volume: 1.0),
          SoundMixLayer(id: 'thunder', volume: .35, frequency: 4),
        ],
      );
      final saved = DriftSavedSoundsRepository(db);
      final named = DriftNamedMixRepository(db, now: () => clock);
      await saved.saveTimer(null);
      final made = (await named.create('Rain and thunder', mix)).valueOrNull!;
      await saved.saveMix(mix, named: made.id);
      expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
      expect(
        (await firestore.doc('users/u1/settings/soundscape').get()).data(),
        {
          'layers': [
            {'frequency': 3, 'id': 'rain', 'volume': 1.0},
            {'frequency': 4, 'id': 'thunder', 'volume': .35},
          ],
          'named': made.id,
          'theme': 'rainy_cabin',
          'timerMinutes': 0,
        },
      );
      expect((await firestore.doc('users/u1/mixes/${made.id}').get()).data(), {
        'createdAt': Timestamp.fromDate(clock),
        'layers': [
          {'frequency': 3, 'id': 'rain', 'volume': 1.0},
          {'frequency': 4, 'id': 'thunder', 'volume': .35},
        ],
        'name': 'Rain and thunder',
        'theme': 'rainy_cabin',
      });
      // Read back, the cloud's are the device's: nothing is taken.
      final before = (await settings.read()).valueOrNull;
      final mixesBefore = (await mixes.read()).valueOrNull!.values;
      expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
      expect((await settings.read()).valueOrNull, before);
      expect((await mixes.read()).valueOrNull!.values, mixesBefore);

      // A new phone signs in to the account.
      final phone = AppDatabase(NativeDatabase.memory());
      addTearDown(phone.close);
      final restore = SyncBackup(
        DriftNightRepository(phone),
        cloud,
        DriftSyncedSettingsRepository(phone),
        cloudSettings,
        DriftSyncedMixRepository(phone),
        cloudMixes,
        DriftCloudCopyRepository(phone),
        hold,
        deleteNight,
        restoreClips,
        forgetClips,
        storedProfile,
        restoreAnswers,
        now: () => clock,
      );
      expect((await restore((uid: 'u1', pull: true))).isOk, isTrue);
      expect((await DriftSavedSoundsRepository(phone).saved()).valueOrNull, (
        mix: mix,
        named: made.id,
        timer: null,
      ));
      expect((await DriftNamedMixRepository(phone).mixes()).valueOrNull, [
        made,
      ]);
    });

    group('named mixes', () {
      late DriftNamedMixRepository named;

      setUp(() {
        var minutes = 0;
        // Each made a minute after the one before.
        named = DriftNamedMixRepository(
          db,
          now: () => clock.add(Duration(minutes: minutes++)),
        );
      });

      Future<Map<String, Object?>?> cloudMix(String id) async =>
          (await firestore.doc('users/u1/mixes/$id').get()).data();

      test('one saved, renamed or deleted on the device is sent', () async {
        final made = (await named.create('Rain', _mix)).valueOrNull!;
        await sync((uid: 'u1', pull: false));
        expect((await cloudMix(made.id))!['name'], 'Rain');
        await named.update(made.copyWith(name: 'Owls'));
        await sync((uid: 'u1', pull: false));
        expect((await cloudMix(made.id))!['name'], 'Owls');
        await named.delete(made.id);
        await sync((uid: 'u1', pull: false));
        expect(await cloudMix(made.id), isNull);
        expect((await DriftCloudCopyRepository(db).mixes()).valueOrNull, {});
      });

      test('one changed or deleted in the cloud is taken unless the device '
          'changed it too', () async {
        final kept = (await named.create('Kept', _mix)).valueOrNull!;
        final gone = (await named.create('Gone', _mix)).valueOrNull!;
        final mine = (await named.create('Mine', _mix)).valueOrNull!;
        await sync((uid: 'u1', pull: true));
        await firestore.doc('users/u1/mixes/${kept.id}').update({
          'name': 'Renamed there',
        });
        await firestore.doc('users/u1/mixes/${gone.id}').delete();
        await firestore.doc('users/u1/mixes/${mine.id}').update({
          'name': 'Renamed there',
        });
        await named.update(mine.copyWith(name: 'Renamed here'));

        await sync((uid: 'u1', pull: true));
        final device = (await named.mixes()).valueOrNull!;
        expect(device.map((m) => m.name), ['Renamed here', 'Renamed there']);
        expect(device.map((m) => m.id), [mine.id, kept.id]);
        expect((await cloudMix(mine.id))!['name'], 'Renamed here');
        expect(await cloudMix(gone.id), isNull);
      });

      test('without a pull, one missing in the cloud is not taken as '
          'deleted', () async {
        final made = (await named.create('Rain', _mix)).valueOrNull!;
        await sync((uid: 'u1', pull: true));
        await firestore.doc('users/u1/mixes/${made.id}').delete();
        await sync((uid: 'u1', pull: false));
        expect((await named.mixes()).valueOrNull, [made]);
      });

      test('one the cloud holds but cannot read is not deleted from the '
          'device', () async {
        final made = (await named.create('Rain', _mix)).valueOrNull!;
        await sync((uid: 'u1', pull: true));
        await firestore.doc('users/u1/mixes/${made.id}').set({'name': 'Rain'});
        await sync((uid: 'u1', pull: true));
        expect((await named.mixes()).valueOrNull, [made]);
        expect(await cloudMix(made.id), {'name': 'Rain'});
      });

      test('one the device holds but cannot read is not deleted from the '
          'cloud', () async {
        final made = (await named.create('Rain', _mix)).valueOrNull!;
        await sync((uid: 'u1', pull: true));
        await (db.update(db.namedMixes)..where((m) => m.id.equals(made.id)))
            .write(const NamedMixesCompanion(layers: Value('not json')));
        await sync((uid: 'u1', pull: true));
        expect((await cloudMix(made.id))!['name'], 'Rain');
        expect(
          (await (db.select(db.namedMixes)).get()).single.layers,
          'not json',
        );
      });

      test("the account's mixes join the device's on a new user", () async {
        final here = (await named.create('Here', _mix)).valueOrNull!;
        await firestore.doc('users/u2/mixes/AAAAAAAAAAAAAAAAAAAA').set({
          'createdAt': Timestamp.fromDate(DateTime.utc(2026)),
          'layers': [
            {'frequency': 3, 'id': 'rain', 'volume': 0.5},
          ],
          'name': 'There',
          'theme': 'rainy_cabin',
        });
        // Not a mix: left out.
        await firestore.doc('users/u2/mixes/BBBBBBBBBBBBBBBBBBBB').set({
          'name': 'Broken',
        });
        await sync((uid: 'u2', pull: true));
        expect((await named.mixes()).valueOrNull!.map((m) => m.name), [
          'Here',
          'There',
        ]);
        expect(
          (await firestore.doc('users/u2/mixes/${here.id}').get()).exists,
          isTrue,
        );
      });
    });

    test('a setting changed in the cloud is taken unless the device changed '
        'it too', () async {
      await settings.write('alarm', '{"snooze":5}');
      await settings.write('sounds', '{"saveClips":true}');
      await sync((uid: 'u1', pull: true));
      await firestore.doc('users/u1/settings/alarm').set({
        'value': '{"snooze":15}',
      });
      await firestore.doc('users/u1/settings/sounds').set({
        'value': '{"saveClips":false}',
      });
      await settings.write('sounds', '{"saveClips":true,"x":1}');

      await sync((uid: 'u1', pull: true));
      expect((await settings.read()).valueOrNull, {
        'alarm': '{"snooze":15}',
        'sounds': '{"saveClips":true,"x":1}',
      });
      expect((await firestore.doc('users/u1/settings/sounds').get()).data(), {
        'value': '{"saveClips":true,"x":1}',
      });
    });

    test('nothing is sent for a held user', () async {
      await nights.save(manualNight(monday));
      hold.hold('u1');
      expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
      expect(cloud.sent, isEmpty);
      hold.release('u1');
      await sync((uid: 'u1', pull: false));
      expect(cloud.sent, [monday]);
    });

    test('a call during a run makes it go round once more, for the latest '
        'user', () async {
      await nights.save(manualNight(monday));
      cloud.gate = Completer<void>();
      final first = sync((uid: 'u1', pull: false));
      await pumpEventQueue();
      final second = sync((uid: 'u2', pull: false));
      final idle = sync.idle;
      cloud.gate!.complete();
      await Future.wait([first, second, idle]);
      expect(cloud.sent, [monday, monday]);
      expect(await cloudNight('u2', monday), isNotNull);
    });

    test('fails with the first failure', () async {
      await nights.save(manualNight(monday));
      final failing = SyncBackup(
        nights,
        _FailingCloud(),
        settings,
        cloudSettings,
        mixes,
        cloudMixes,
        DriftCloudCopyRepository(db),
        hold,
        deleteNight,
        restoreClips,
        forgetClips,
        storedProfile,
        restoreAnswers,
      );
      expect(
        (await failing((uid: 'u1', pull: true))).failureOrNull,
        isA<NetworkFailure>(),
      );
      expect(
        (await failing((uid: 'u1', pull: false))).failureOrNull,
        isA<NetworkFailure>(),
      );
    });
  });

  test('a change to a named mix is a change for the backup', () async {
    final seen = <void>[];
    final watching = WatchBackupChanges(
      nights,
      settings,
      mixes,
    )().listen(seen.add);
    addTearDown(watching.cancel);
    await DriftNamedMixRepository(db).create('Rain', _mix);
    await pumpEventQueue();
    expect(seen, isNotEmpty);
  });

  test('a run that sent all it had to notes when it ended; one that sent '
      'nothing or failed does not', () async {
    final copies = DriftCloudCopyRepository(db);
    final last = <DateTime?>[];
    final watching = copies.watchBackedUp().listen(last.add);
    addTearDown(watching.cancel);
    when(() => storedProfile('u1'))
        .thenAnswer((_) async => const Ok((consented: false, profile: null)));
    await sync((uid: 'u1', pull: true));
    await pumpEventQueue();
    expect(last.last, isNull);

    when(() => storedProfile('u1'))
        .thenAnswer((_) async => const Ok((consented: true, profile: null)));
    await nights.save(manualNight(monday));
    await sync((uid: 'u1', pull: false));
    await pumpEventQueue();
    expect(last.last, clock);

    final failing = SyncBackup(
      nights,
      _FailingCloud(),
      settings,
      cloudSettings,
      mixes,
      cloudMixes,
      copies,
      hold,
      deleteNight,
      restoreClips,
      forgetClips,
      storedProfile,
      restoreAnswers,
      now: () => clock.add(const Duration(hours: 1)),
    );
    await nights.save(manualNight(tuesday));
    await failing((uid: 'u1', pull: false));
    await pumpEventQueue();
    expect(last.last, clock);

    // Another user's backup starts with none.
    await sync((uid: 'u2', pull: false));
    await pumpEventQueue();
    expect(last, contains(null));
  });

  test('nothing is sent before the consent, and all of it once given; '
      'the cloud is still read', () async {
    when(() => storedProfile('u1'))
        .thenAnswer((_) async => const Ok((consented: false, profile: null)));
    await nights.save(manualNight(monday));
    await settings.write('targets', '{}');
    await firestore.doc('users/u1/settings/alarm').set({
      'value': '{"on":true}',
    });

    expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
    expect(cloud.sent, isEmpty);
    expect(
      (await firestore.collection('users/u1/settings').get()).docs.map(
        (d) => d.id,
      ),
      ['alarm'],
    );
    expect((await settings.read()).valueOrNull!['alarm'], '{"on":true}');

    when(() => storedProfile('u1'))
        .thenAnswer((_) async => const Ok((consented: true, profile: null)));
    await sync((uid: 'u1', pull: false));
    await sync((uid: 'u1', pull: false));
    expect(cloud.sent, [monday]);
    expect(
      (await firestore.collection('users/u1/settings').get()).docs.map(
        (d) => d.id,
      ),
      unorderedEquals(['alarm', 'targets']),
    );
    // Once agreed, the consent is not read again.
    verify(() => storedProfile('u1')).called(2);
  });

  test("the account's profile gives the answers on the first run for a "
      'new user only', () async {
    when(
      () => storedProfile(any()),
    ).thenAnswer((_) async => const Ok((consented: true, profile: _profile)));

    await sync((uid: 'u1', pull: true));
    await sync((uid: 'u1', pull: true));
    verify(() => restoreAnswers(_profile)).called(1);
  });

  test('DeleteAllNights deletes every night the device holds', () async {
    await nights.save(manualNight(monday));
    await nights.save(manualNight(tuesday));
    await nights.save(manualNight(wednesday));
    await nights.delete(wednesday);

    expect((await DeleteAllNights(nights, deleteNight)()).isOk, isTrue);
    verify(() => deleteNight(monday)).called(1);
    verify(() => deleteNight(tuesday)).called(1);
    verifyNever(() => deleteNight(wednesday));
  });

  test('DeviceAccountData holds the backup until a run under way '
      'ends', () async {
    await nights.save(manualNight(monday));
    cloud.gate = Completer<void>();
    final running = sync((uid: 'u1', pull: false));
    await pumpEventQueue();
    final data = DeviceAccountData(hold, sync, db, const []);
    var held = false;
    final holding = data.holdWrites('u1').then((_) => held = true);
    await pumpEventQueue();
    expect(held, isFalse);
    expect(hold.holds('u1'), isTrue);
    cloud.gate!.complete();
    await Future.wait([running, holding]);
    expect(held, isTrue);
    await data.releaseWrites('u1');
    expect(hold.holds('u1'), isFalse);
  });

  test('DeviceAccountData clears the phone, what waited for the training '
      'store too, but the prompts it noted, and sends nothing of the '
      'deleted user', () async {
    final folder = Directory.systemTemp.createTempSync('nights');
    File('${folder.path}/night.jsonl').writeAsStringSync('{}');
    final training = Directory.systemTemp.createTempSync('training');
    Directory('${training.path}/2026-12-08').createSync();
    File('${training.path}/2026-12-08/log.jsonl').writeAsStringSync('{}');
    final folders = [() async => folder.path, () async => training.path];
    await nights.save(manualNight(monday));
    await sync((uid: 'u1', pull: true));
    for (final key in ['onboarding', 'targets', 'microphone', 'location']) {
      await db
          .into(db.settings)
          .insert(SettingsCompanion.insert(key: key, value: '{}'));
    }
    final data = DeviceAccountData(hold, sync, db, folders);

    await data.holdWrites('u1');
    expect((await data.clear('u1')).isOk, isTrue);

    expect(await db.select(db.nights).get(), isEmpty);
    expect(await db.select(db.cloudCopies).get(), isEmpty);
    expect(
      (await db.select(db.settings).get()).map((s) => s.key),
      unorderedEquals(['microphone', 'location', 'accountDeleted']),
    );
    expect(folder.existsSync(), isFalse);
    expect(training.existsSync(), isFalse);
    expect(hold.holds('u1'), isTrue);
    expect(
      (await DeviceAccountData(hold, sync, db, folders).clear('u1')).isOk,
      isTrue,
    );
  });
}

class _FailingCloud implements CloudNightRepository {
  @override
  Future<Result<List<NightEntry>>> fetch(String uid) async =>
      const Err(NetworkFailure());

  @override
  Future<Result<void>> put(String uid, NightEntry entry) async =>
      const Err(NetworkFailure());
}

const _profile = Profile(
  sleepGoalMinutes: 480,
  bedMinute: 23 * 60,
  wakeMinute: 7 * 60,
  reasons: {SleepReason.snoring},
  factors: {},
  wearable: false,
);

String _key(DateTime day) => FirestoreCloudNightRepository.dayKey(day);

const _mix = SoundMix(
  theme: 'rainy_cabin',
  layers: [SoundMixLayer(id: 'rain', volume: .5)],
);
