import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_auth/forge_auth.dart' show AuthUser, GetCurrentUser;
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
import 'package:good_night/features/night/domain/night_tag.dart';
import 'package:good_night/features/onboarding/domain/onboarding_usecases.dart';
import 'package:good_night/features/profile/domain/profile.dart';
import 'package:good_night/features/profile/domain/profile_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:good_night/features/soundscape/data/drift_named_mix_repository.dart';
import 'package:good_night/features/soundscape/data/drift_saved_sounds_repository.dart';
import 'package:good_night/features/soundscape/domain/soundscape.dart';
import 'package:good_night/features/tracked_night/domain/replaced_night.dart';
import 'package:good_night/features/training/domain/training_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'backup_fixtures.dart';

class _MockDeleteNight extends Mock implements DeleteNightAndSounds {}

class _MockRestoreClips extends Mock implements RestoreNightClips {}

class _MockDropReplaced extends Mock implements DropReplacedNight {}

class _MockForgetClips extends Mock implements ForgetClipBackups {}

class _MockStoredProfile extends Mock implements GetStoredProfile {}

class _MockRestoreAnswers extends Mock implements RestoreOnboardingAnswers {}

class _MockClips extends Mock implements BackUpClips {}

class _MockTraining extends Mock implements UploadTrainingNights {}

class _MockCurrentUser extends Mock implements GetCurrentUser {}

/// The Firestore nights, counting what is sent and able to hold a send, to
/// never end one of a user in [stuck] and to fail its reads.
class _CountingCloud implements CloudNightRepository {
  _CountingCloud(this._cloud);

  final CloudNightRepository _cloud;
  final sent = <DateTime>[];
  Completer<void>? gate;
  final stuck = <String>{};
  bool offline = false;

  /// Of each read of every night, whether it asked the server.
  final reads = <bool>[];

  /// The days of each read of some, which always asks the server.
  final days = <Set<DateTime>>[];

  /// What happens once a read was answered, before the run goes on.
  Future<void> Function()? afterRead;

  @override
  Future<Result<CloudNights>> fetch(
    String uid, {
    required bool fromServer,
  }) async {
    reads.add(fromServer);
    if (offline) return const Err(NetworkFailure());
    final read = await _cloud.fetch(uid, fromServer: fromServer);
    await afterRead?.call();
    return read;
  }

  @override
  Future<Result<CloudNights>> fetchDays(String uid, Set<DateTime> days) async {
    this.days.add({...days});
    if (offline) return const Err(NetworkFailure());
    final read = await _cloud.fetchDays(uid, days);
    await afterRead?.call();
    return read;
  }

  @override
  Future<Result<void>> put(String uid, NightEntry entry) async {
    if (stuck.contains(uid)) await Completer<void>().future;
    await gate?.future;
    sent.add(entry.day);
    return _cloud.put(uid, entry);
  }
}

/// The Firestore settings and mixes, counting their reads as
/// [_CountingCloud] does.
class _CountingSettings extends FirestoreCloudSettingsRepository {
  _CountingSettings(super.firestore);

  final reads = <bool>[];
  void Function()? afterRead;

  @override
  Future<Result<Map<String, String>>> fetch(
    String uid, {
    required bool fromServer,
  }) async {
    reads.add(fromServer);
    final read = await super.fetch(uid, fromServer: fromServer);
    afterRead?.call();
    return read;
  }
}

class _CountingMixes extends FirestoreCloudMixRepository {
  _CountingMixes(super.firestore);

  final reads = <bool>[];
  void Function()? afterRead;

  @override
  Future<Result<MixValues>> fetch(
    String uid, {
    required bool fromServer,
  }) async {
    reads.add(fromServer);
    final read = await super.fetch(uid, fromServer: fromServer);
    afterRead?.call();
    return read;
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
  late _CountingSettings cloudSettings;
  late DriftSyncedSettingsRepository settings;
  late DriftSyncedMixRepository mixes;
  late _CountingMixes cloudMixes;
  late BackupHold hold;
  late _MockDeleteNight deleteNight;
  late _MockDropReplaced dropReplaced;
  late _MockRestoreClips restoreClips;
  late _MockForgetClips forgetClips;
  late _MockStoredProfile storedProfile;
  late _MockRestoreAnswers restoreAnswers;
  late _MockClips clips;
  late _MockTraining training;
  late SyncBackup sync;
  final clock = DateTime.utc(2026, 12, 9, 7);

  setUpAll(() {
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(_profile);
    registerFallbackValue(manualNight(monday));
  });

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    firestore = FakeFirebaseFirestore();
    nights = DriftNightRepository(db);
    cloud = _CountingCloud(FirestoreCloudNightRepository(firestore));
    cloudSettings = _CountingSettings(firestore);
    settings = DriftSyncedSettingsRepository(db);
    mixes = DriftSyncedMixRepository(db);
    cloudMixes = _CountingMixes(firestore);
    hold = BackupHold();
    deleteNight = _MockDeleteNight();
    dropReplaced = _MockDropReplaced();
    when(() => dropReplaced(any())).thenAnswer((_) async {});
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
    clips = _MockClips();
    training = _MockTraining();
    when(() => clips.stop()).thenAnswer((_) async {});
    when(() => training.stop()).thenAnswer((_) async {});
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
      dropReplaced,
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

  DeviceAccountData accountData({
    List<Future<String> Function()> folders = const [],
    Duration limit = const Duration(milliseconds: 100),
  }) =>
      DeviceAccountData(hold, sync, clips, training, db, folders, limit: limit);

  group('SyncBackup', () {
    test('the first run sends every night and the settings, and forgets the '
        'clips\' backup of the user before; then only changes go, a deletion '
        'included', () async {
      await nights.save(manualNight(monday));
      await nights.save(manualNight(tuesday));
      await settings.write('alarm', '{"snooze":10}');

      expect((await sync((uid: 'g1', pull: false))).isOk, isTrue);
      verify(() => forgetClips()).called(1);
      expect(cloud.sent, [monday, tuesday]);
      expect((await cloudNight('g1', monday))?['deleted'], isFalse);
      expect((await firestore.doc('users/g1/settings/alarm').get()).data(), {
        'value': '{"snooze":10}',
      });

      cloud.sent.clear();
      await nights.delete(tuesday);
      expect((await sync((uid: 'g1', pull: false))).isOk, isTrue);
      expect(cloud.sent, [tuesday]);
      expect((await cloudNight('g1', tuesday))?['deleted'], isTrue);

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
      verify(() => restoreClips(_nightOf(monday))).called(1);
      // The account's Wednesday is later: taken, the device's check-in and
      // flags kept.
      final taken = await deviceNight(wednesday);
      expect(taken.updatedAt, DateTime.utc(2026, 12, 9, 0, 0, 0, 1));
      expect(taken.mood, 1);
      expect((taken.reportSeen, taken.restored), (true, false));
      verifyNever(() => restoreClips(_nightOf(wednesday)));
      // The device's Tuesday is later: sent, as is the check-in.
      expect(cloud.sent, [tuesday, wednesday]);
      expect((await cloudNight('a1', wednesday))?['mood'], 1);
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
      await sync((uid: 'u1', pull: true));
      await nights.delete(tuesday);
      await sync((uid: 'u1', pull: false));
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
      // Tuesday's stays agreed. Monday's is this phone's own now: the next
      // run compares the two.
      expect(cloud.sent, isEmpty);

      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      expect(cloud.days.last, {monday});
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
      cloud.reads.clear();

      await sync((uid: 'u1', pull: true));
      expect(cloud.sent, [monday]);
      expect(await deviceNight(monday), manualNight(monday));
      // Not by what the cache may have held.
      expect(cloud.reads, [false]);
      expect(cloud.days, [
        {monday},
      ]);

      // The server's, which the cache did not have, is newer.
      final newer = LiveNight(
        manualNight(monday, updatedAt: DateTime.utc(2026, 12, 20)),
      );
      await putCloud(
        'u1',
        LiveNight(manualNight(monday, updatedAt: DateTime.utc(2020))),
      );
      cloud.afterRead = () {
        cloud.afterRead = null;
        return putCloud('u1', newer);
      };
      cloud.sent.clear();
      await sync((uid: 'u1', pull: true));
      expect(cloud.sent, isEmpty);
      expect((await deviceNight(monday)).updatedAt, newer.updatedAt);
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
        dropReplaced,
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

    group('the first pull for a user', () {
      late DriftNamedMixRepository named;

      setUp(() async {
        named = DriftNamedMixRepository(db, now: () => clock);
        await putCloud('a1', LiveNight(fullNight(monday)));
        await firestore.doc('users/a1/settings/alarm').set({
          'value': '{"snooze":15}',
        });
      });

      test("keeps the account's nights over a new phone's health import, "
          'with their clips', () async {
        // Connected as a guest, before signing in.
        final now = DateTime.utc(2026, 12, 20);
        await nights.save(importedNight(monday, updatedAt: now));
        await nights.save(importedNight(tuesday, updatedAt: now));
        await sync((uid: 'g1', pull: true));
        cloud.sent.clear();

        expect((await sync((uid: 'a1', pull: true))).isOk, isTrue);
        expect(await deviceNight(monday), fullNight(monday).onDevice(null));
        verify(() => restoreClips(_nightOf(monday))).called(1);
        expect(cloud.sent, [tuesday]);
        expect((await cloudNight('a1', monday))?['mood'], 4);
      });

      test("sends this phone's tracked night over a later import or its "
          'deletion, written after them', () async {
        // Another phone of the account only read its health store.
        final later = DateTime.utc(2026, 12, 20);
        await putCloud(
          'a1',
          LiveNight(importedNight(monday, updatedAt: later)),
        );
        await putCloud(
          'a1',
          DeletedNight(tuesday, (
            source: NightSource.health,
            at: later,
            start: importedNight(tuesday).start,
            end: importedNight(tuesday).end,
          )),
        );
        await nights.save(fullNight(monday));
        await nights.save(fullNight(tuesday));
        await sync((uid: 'a1', pull: true));

        verifyNever(() => deleteNight(any()));
        verifyNever(() => restoreClips(any()));
        expect(cloud.sent, [monday, tuesday]);
        for (final day in [monday, tuesday]) {
          final night = await deviceNight(day);
          expect(
            (night.sounds, night.restored),
            (fullNight(day).sounds, false),
          );
          expect(night.updatedAt.isAfter(later), isTrue);
          expect((await cloudNight('a1', day))?['mood'], 4);
        }
      });

      test('sends what the user said of an import it replaced', () async {
        await nights.save(
          importedNight(monday).withTags({
            NightTag.exercise,
          }, updatedAt: DateTime.utc(2026, 12, 20)),
        );
        await sync((uid: 'a1', pull: true));
        expect((await deviceNight(monday)).sounds, fullNight(monday).sounds);
        expect(cloud.sent, [monday]);
        expect(
          (await cloudNight('a1', monday))?['tags'],
          unorderedEquals(['caffeineLate', 'stress', 'exercise']),
        );
      });

      test('stays due after a failure, and nothing is sent before', () async {
        await settings.write('alarm', '{"snooze":5}');
        await nights.save(
          fullNight(monday).withCheckIn(
            mood: 1,
            note: null,
            updatedAt: DateTime.utc(2026, 12, 1),
          ),
        );
        Future<void> nothingSent() async {
          expect(cloud.sent, isEmpty);
          expect(
            (await firestore.doc('users/a1/settings/alarm').get()).data(),
            {'value': '{"snooze":15}'},
          );
        }

        when(() => storedProfile('a1'))
            .thenAnswer((_) async => const Err(NetworkFailure()));
        expect((await sync((uid: 'a1', pull: true))).isOk, isFalse);
        await nothingSent();
        verifyNever(() => restoreAnswers(any()));

        // A change, which asks for no pull, with the profile back.
        when(() => storedProfile('a1')).thenAnswer(
          (_) async => const Ok((consented: true, profile: _profile)),
        );
        cloud.offline = true;
        expect((await sync((uid: 'a1', pull: false))).isOk, isFalse);
        await nothingSent();

        cloud.offline = false;
        expect((await sync((uid: 'a1', pull: false))).isOk, isTrue);
        verify(() => restoreAnswers(_profile)).called(2);
        expect((await deviceNight(monday)).mood, 4);
        expect((await settings.read()).valueOrNull!['alarm'], '{"snooze":15}');
        expect(cloud.sent, isEmpty);
      });

      test('asks the server; the ones after take the cache too', () async {
        await sync((uid: 'a1', pull: true));
        await sync((uid: 'a1', pull: false));
        await sync((uid: 'a1', pull: true));
        expect(cloud.reads, [true, false]);
        expect(cloudSettings.reads, [true, false]);
        expect(cloudMixes.reads, [true, false]);
      });

      test('stays due when a deletion of the account that then failed cut it '
          'short, whatever it was taking', () async {
        await putCloud('a1', LiveNight(fullNight(tuesday)));
        await nights.save(
          importedNight(tuesday, updatedAt: DateTime.utc(2026, 12, 20)),
        );
        await named.create('Rain', _mix);
        final copies = DriftCloudCopyRepository(db);
        Future<void> cutShort() async {
          expect((await sync((uid: 'a1', pull: true))).isOk, isFalse);
          hold.release('a1');
          expect((await copies.firstPullDue()).valueOrNull, isTrue);
          expect(cloud.sent, isEmpty);
        }

        // Held while Monday's clips come, released as the settings are read.
        when(() => restoreClips(_nightOf(monday))).thenAnswer((_) async {
          hold.hold('a1');
          return const Ok(null);
        });
        cloudSettings.afterRead = () => hold.release('a1');
        await cutShort();
        expect((await deviceNight(tuesday)).sounds, isNull);
        cloudSettings.afterRead = () => hold.hold('a1');
        cloudMixes.afterRead = () => hold.release('a1');
        await cutShort();
        cloudSettings.afterRead = null;
        cloudMixes.afterRead = () => hold.hold('a1');
        await cutShort();

        cloudMixes.afterRead = null;
        expect((await sync((uid: 'a1', pull: false))).isOk, isTrue);
        expect((await copies.firstPullDue()).valueOrNull, isFalse);
        expect(await deviceNight(tuesday), fullNight(tuesday).onDevice(null));
      });

      test("keeps the account's tracked night over a nap on this phone, or "
          'its deletion, with its clips', () async {
        final later = DateTime.utc(2026, 12, 20);
        await putCloud('a1', LiveNight(fullNight(tuesday)));
        await putCloud('a1', LiveNight(importedNight(wednesday)));
        await sync((uid: 'g1', pull: true));
        for (final day in [monday, tuesday, wednesday]) {
          await nights.save(_nap(day, later));
        }
        await nights.delete(tuesday);
        await nights.delete(wednesday);
        await sync((uid: 'g1', pull: false));
        cloud.sent.clear();

        expect((await sync((uid: 'a1', pull: true))).isOk, isTrue);
        expect(cloud.sent, isEmpty);
        expect(await deviceNight(monday), fullNight(monday).onDevice(null));
        expect(await deviceNight(tuesday), fullNight(tuesday).onDevice(null));
        expect((await deviceNight(wednesday)).source, NightSource.health);
        verify(() => restoreClips(_nightOf(monday))).called(1);
        verify(() => restoreClips(_nightOf(tuesday))).called(1);
        // What the phone holds of the nap goes; the other two were deleted.
        verify(() => dropReplaced(_nap(monday, later))).called(1);
        verifyNever(() => dropReplaced(any()));
      });

      test('is not due for a user backed up before it was noted', () async {
        // As the version before left it: an owner, and no row for the pull.
        await db
            .into(db.cloudCopies)
            .insert(
              CloudCopiesCompanion.insert(kind: 'owner', key: '', copy: 'a1'),
            );
        when(() => storedProfile('a1')).thenAnswer(
          (_) async => const Ok((consented: true, profile: _profile)),
        );
        await nights.save(manualNight(tuesday));
        expect((await sync((uid: 'a1', pull: false))).isOk, isTrue);
        expect(cloudSettings.reads, isEmpty);
        expect(cloud.sent, [tuesday]);
        verifyNever(() => restoreAnswers(any()));
      });
    });

    group('a day the backup never agreed on', () {
      final later = DateTime.utc(2026, 12, 20);

      setUp(() async {
        await sync((uid: 'u1', pull: true));
        cloud.reads.clear();
      });

      test("is compared with the server's night before it is sent, as is "
          'every change after', () async {
        // Another phone tracked it since the last launch; this one, only
        // resumed, reads Health.
        await putCloud('u1', LiveNight(fullNight(monday)));
        await nights.save(importedNight(monday, updatedAt: later));
        await nights.save(importedNight(tuesday, updatedAt: later));

        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.days, [
          {monday, tuesday},
        ]);
        expect(cloudSettings.reads, [true]);
        expect(cloud.sent, [tuesday]);
        expect(await deviceNight(monday), fullNight(monday).onDevice(null));
        verify(() => restoreClips(_nightOf(monday))).called(1);

        await nights.upsert(
          monday,
          (night, _) => night!.withTags({NightTag.exercise}, updatedAt: later),
        );
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.days.skip(1), [
          {monday},
        ]);
        expect((await cloudNight('u1', monday))?['tags'], ['exercise']);
        // Nothing to send, nothing to read.
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.days, hasLength(2));
        expect(cloud.reads, isEmpty);
      });

      test('waits for the server, at a launch too', () async {
        await nights.save(importedNight(monday, updatedAt: later));
        cloud.offline = true;
        expect((await sync((uid: 'u1', pull: false))).isOk, isFalse);
        expect((await sync((uid: 'u1', pull: true))).isOk, isFalse);
        expect(cloud.days, [
          {monday},
        ]);
        expect(cloud.reads, [true]);
        expect(cloud.sent, isEmpty);
        cloud.offline = false;
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.sent, [monday]);
      });

      test('waits for the next run when its night was kept after this one '
          'read, or as the cache may have answered', () async {
        // The import writes while the launch's run is under way.
        cloud.afterRead = () async {
          cloud.afterRead = null;
          await putCloud('u1', LiveNight(fullNight(monday)));
          await nights.save(importedNight(monday, updatedAt: later));
        };
        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        expect(cloud.reads, [false]);
        expect(cloud.sent, isEmpty);

        when(() => restoreClips(_nightOf(monday))).thenAnswer((_) async {
          await putCloud('u1', LiveNight(fullNight(tuesday)));
          await nights.save(importedNight(tuesday, updatedAt: later));
          return const Ok(null);
        });
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.days, [
          {monday},
        ]);
        expect(cloud.sent, isEmpty);
        expect((await deviceNight(tuesday)).sounds, isNull);

        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.sent, isEmpty);
        for (final day in [monday, tuesday]) {
          expect(await deviceNight(day), fullNight(day).onDevice(null));
          expect((await cloudNight('u1', day))?['mood'], 4);
        }
      });
    });

    group('a night another phone of the account replaced', () {
      final kept = DateTime.utc(2026, 12, 7, 14);
      final night = LiveNight(
        fullNight(monday).withTags(
          fullNight(monday).tags,
          updatedAt: DateTime.utc(2026, 12, 8),
        ),
      );

      test('goes from this one too, with what it holds of it, and nothing is '
          'sent or marked deleted', () async {
        final nap = _nap(monday, kept);
        await nights.save(nap);
        await sync((uid: 'u1', pull: true));
        cloud.sent.clear();
        await putCloud('u1', night);

        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        expect(await deviceNight(monday), night.night.onDevice(null));
        verify(() => dropReplaced(nap)).called(1);
        verify(() => restoreClips(_nightOf(monday))).called(1);
        verifyNever(() => deleteNight(any()));

        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        expect(cloud.sent, isEmpty);
        expect((await cloudNight('u1', monday))?['deleted'], isFalse);
        verifyNever(() => dropReplaced(any()));
      });

      test('one it was given by the backup leaves its clips for the new '
          "night's", () async {
        await putCloud('u1', LiveNight(_nap(monday, kept)));
        await sync((uid: 'u1', pull: true));
        verify(() => restoreClips(_nightOf(monday))).called(1);
        await putCloud('u1', night);

        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        final taken = await deviceNight(monday);
        expect(taken, night.night.onDevice(null));
        verifyInOrder([
          () => dropReplaced(_nightOf(monday)),
          () => restoreClips(taken),
        ]);
      });

      test('the same sleep written again drops nothing', () async {
        await putCloud('u1', LiveNight(fullNight(monday)));
        await sync((uid: 'u1', pull: true));
        clearInteractions(restoreClips);
        await putCloud('u1', night);
        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        expect((await deviceNight(monday)).updatedAt, night.night.updatedAt);
        verifyNever(() => dropReplaced(any()));
        verifyNever(() => restoreClips(any()));
      });
    });

    group('a day changed on both since it was agreed on', () {
      final slept = LiveNight(
        fullNight(monday, updatedAt: DateTime.utc(2026, 12, 7, 18)),
      );
      final stray = _nap(monday, DateTime.utc(2026, 12, 7, 14));
      final later = DateTime.utc(2026, 12, 7, 20);

      setUp(() async {
        await nights.save(stray);
        await sync((uid: 'u1', pull: true));
        cloud.sent.clear();
      });

      test('keeps the night tracked here though another phone deleted the '
          'mistaken Start it replaced', () async {
        await nights.save(slept.night);
        await putCloud(
          'u1',
          DeletedNight(monday, (
            source: stray.source,
            at: later,
            start: stray.start,
            end: stray.end,
          )),
        );
        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        verifyNever(() => deleteNight(any()));
        expect((await deviceNight(monday)).sounds, slept.night.sounds);
        expect(cloud.sent, [monday]);
        expect((await cloudNight('u1', monday))?['deleted'], isFalse);
      });

      test("keeps another phone's night over a check-in here on the mistaken "
          'Start it replaced', () async {
        await putCloud('u1', slept);
        await nights.save(
          stray.withCheckIn(mood: 1, note: null, updatedAt: later),
        );
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect(cloud.sent, isEmpty);
        expect(await deviceNight(monday), slept.night.onDevice(null));
        expect((await cloudNight('u1', monday))?['mood'], 4);
      });

      test('keeps the check-in of another phone when this one read more of '
          'the night', () async {
        final first = importedNight(tuesday);
        await nights.save(first);
        await sync((uid: 'u1', pull: false));
        cloud.sent.clear();
        await putCloud(
          'u1',
          LiveNight(
            first.withCheckIn(
              mood: 2,
              note: null,
              updatedAt: DateTime.utc(2026, 12, 8, 9),
            ),
          ),
        );
        await nights.save(
          importedNight(tuesday, updatedAt: DateTime.utc(2026, 12, 8, 10)),
        );
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        expect((await deviceNight(tuesday)).mood, 2);
        expect((await cloudNight('u1', tuesday))?['mood'], 2);
      });

      test('though it changed here only as the run took another '
          'night', () async {
        final nap = _nap(tuesday, DateTime.utc(2026, 12, 8, 14));
        await nights.save(nap);
        await sync((uid: 'u1', pull: false));
        cloud.sent.clear();
        await putCloud('u1', slept);
        final sent = fullNight(
          tuesday,
          updatedAt: DateTime.utc(2026, 12, 8, 18),
        );
        await putCloud('u1', LiveNight(sent));
        when(() => restoreClips(_nightOf(monday))).thenAnswer((_) async {
          await nights.save(
            nap.withCheckIn(
              mood: 1,
              note: null,
              updatedAt: DateTime.utc(2026, 12, 8, 20),
            ),
          );
          return const Ok(null);
        });
        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        verify(() => restoreClips(_nightOf(monday))).called(1);
        expect(await deviceNight(tuesday), sent.onDevice(null));
        expect(cloud.sent, isEmpty);
      });

      test('keeps the night that ended here as the run was about to delete '
          'the mistaken Start before it', () async {
        final nap = _nap(tuesday, DateTime.utc(2026, 12, 8, 14));
        await nights.save(nap);
        await sync((uid: 'u1', pull: false));
        cloud.sent.clear();
        await putCloud('u1', slept);
        await putCloud(
          'u1',
          DeletedNight(tuesday, (
            source: nap.source,
            at: DateTime.utc(2026, 12, 8, 15),
            start: nap.start,
            end: nap.end,
          )),
        );
        final ended = fullNight(
          tuesday,
          updatedAt: DateTime.utc(2026, 12, 8, 18),
        );
        when(() => restoreClips(_nightOf(monday))).thenAnswer((_) async {
          await nights.save(ended);
          return const Ok(null);
        });
        expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
        verify(() => restoreClips(_nightOf(monday))).called(1);
        expect(await deviceNight(tuesday), ended);

        // The next run settles the day.
        expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
        verifyNever(() => deleteNight(any()));
        expect(await deviceNight(tuesday), ended);
        expect((await cloudNight('u1', tuesday))?['deleted'], isFalse);
      });
    });

    test('a run after a change sends no other night changed during '
        'it', () async {
      await nights.save(fullNight(monday));
      await nights.save(fullNight(tuesday));
      await sync((uid: 'u1', pull: true));
      cloud.sent.clear();
      cloud.days.clear();
      Night saidOf(DateTime day) => fullNight(
        day,
      ).withCheckIn(mood: 1, note: null, updatedAt: DateTime.utc(2026, 12, 9));
      await nights.save(saidOf(monday));
      cloud.afterRead = () async {
        if (cloud.days.isEmpty) return;
        cloud.afterRead = null;
        await nights.save(saidOf(tuesday));
      };
      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      expect(cloud.days, [
        {monday},
      ]);
      expect((await deviceNight(tuesday)).mood, 1);
      expect(cloud.sent, [monday]);

      // The next run compares it with the server's first.
      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      expect(cloud.days.last, {tuesday});
      expect(cloud.sent, [monday, tuesday]);
    });

    test('a change here goes to a backup that still holds the night as '
        'agreed on, whatever the clocks say', () async {
      // Written by a phone whose clock is ahead.
      final ahead = manualNight(monday, updatedAt: DateTime.utc(2026, 12, 9));
      await putCloud('u1', LiveNight(ahead));
      await sync((uid: 'u1', pull: true));
      await nights.save(
        ahead.withCheckIn(
          mood: 2,
          note: null,
          updatedAt: DateTime.utc(2026, 12, 8),
        ),
      );
      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      expect(cloud.sent, [monday]);
      expect((await deviceNight(monday)).mood, 2);
      expect((await cloudNight('u1', monday))?['mood'], 2);
    });

    test('a night of the cloud the app cannot read is never written '
        'over', () async {
      await nights.save(manualNight(tuesday));
      await sync((uid: 'u1', pull: true));
      // Written by a later version of the app.
      await putCloud('u1', LiveNight(fullNight(monday)));
      for (final day in [monday, tuesday]) {
        await firestore.doc('users/u1/nights/${_key(day)}').update({
          'source': 'ring',
        });
      }
      await nights.save(importedNight(monday));
      cloud.sent.clear();

      expect((await sync((uid: 'u1', pull: true))).isOk, isTrue);
      cloud.days.clear();
      await nights.delete(tuesday);
      await nights.save(manualNight(wednesday));
      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      await nights.delete(monday);
      expect((await sync((uid: 'u1', pull: false))).isOk, isTrue);
      expect(cloud.sent, [wednesday]);
      // The two are not asked for each time.
      expect(cloud.days, [
        {wednesday},
      ]);
      for (final day in [monday, tuesday]) {
        expect((await cloudNight('u1', day))?['source'], 'ring');
      }
    });

    group('a deletion', () {
      /// The account's Monday, then signed out: the night stays on the phone.
      Future<void> signedOut(Night night, {bool deletedBefore = false}) async {
        await nights.save(night);
        await sync((uid: 'a1', pull: true));
        // Offline: its run never came.
        if (deletedBefore) await nights.delete(monday);
        await sync((uid: 'g1', pull: true));
      }

      test("made as a guest does not touch the account's night, which comes "
          'back at the next sign-in', () async {
        await signedOut(fullNight(monday));
        await nights.save(manualNight(tuesday));
        await nights.delete(monday);
        await nights.delete(tuesday);
        await sync((uid: 'g1', pull: false));
        expect((await cloudNight('g1', monday))?['deleted'], isTrue);
        cloud.sent.clear();
        cloud.reads.clear();

        expect((await sync((uid: 'a1', pull: true))).isOk, isTrue);
        expect(await deviceNight(monday), fullNight(monday).onDevice(null));
        verify(() => restoreClips(_nightOf(monday))).called(1);
        expect((await cloudNight('a1', monday))?['deleted'], isFalse);
        // The guest's own night is none of the account's either way.
        await sync((uid: 'a1', pull: false));
        expect(cloud.sent, isEmpty);
        expect(cloud.reads, [true]);
        expect(await cloudNight('a1', tuesday), isNull);
      });

      test('made while signed in but offline reaches the account after a '
          'guest, not the guest', () async {
        // Worth more than its deletion, were the day not agreed on.
        final night = importedNight(monday).withCheckIn(
          mood: 2,
          note: null,
          updatedAt: DateTime.utc(2026, 12, 7, 9),
        );
        await signedOut(night, deletedBefore: true);
        expect(await cloudNight('g1', monday), isNull);
        expect((await cloudNight('a1', monday))?['deleted'], isFalse);

        expect((await sync((uid: 'a1', pull: true))).isOk, isTrue);
        expect((await cloudNight('a1', monday))?['deleted'], isTrue);
        expect(
          (await nights.get(monday)).failureOrNull,
          isA<NotFoundFailure>(),
        );
      });

      test('of a night that came back is the account\'s own', () async {
        await signedOut(fullNight(monday));
        await nights.delete(monday);
        await sync((uid: 'a1', pull: true));
        await nights.delete(monday);
        await sync((uid: 'a1', pull: false));
        expect((await cloudNight('a1', monday))?['deleted'], isTrue);
      });
    });

    test('a run cut short fails, and notes no backup', () async {
      await nights.save(manualNight(monday));
      await nights.save(manualNight(tuesday));
      cloud.gate = Completer();
      final run = sync((uid: 'u1', pull: true));
      await pumpEventQueue();
      hold.hold('u1');
      cloud.gate!.complete();
      expect((await run).isOk, isFalse);
      expect(cloud.sent, [monday]);
      expect(await DriftCloudCopyRepository(db).watchBackedUp().first, isNull);
    });

    test('a pull that fails sends nothing in its run', () async {
      await sync((uid: 'u1', pull: true));
      await nights.save(manualNight(monday));
      cloud.offline = true;
      expect((await sync((uid: 'u1', pull: true))).isOk, isFalse);
      expect(cloud.sent, isEmpty);
    });

    test('a write that never ends does not hold the next user', () async {
      await nights.save(manualNight(monday));
      await putCloud('a1', LiveNight(fullNight(tuesday)));
      cloud.stuck.add('g1');
      unawaited(sync((uid: 'g1', pull: true)));
      await pumpEventQueue();

      final run = sync((uid: 'a1', pull: true));
      expect((await run.timeout(const Duration(seconds: 5))).isOk, isTrue);
      expect((await deviceNight(tuesday)).mood, 4);
      expect(cloud.sent, [monday]);
      expect(await cloudNight('g1', monday), isNull);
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
        dropReplaced,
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
      dropReplaced,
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
    final data = accountData(limit: const Duration(seconds: 10));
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

  test('DeviceAccountData stops the uploads under way, and waits no longer '
      'than its limit for a write that never ends', () async {
    await nights.save(manualNight(monday));
    cloud.stuck.add('u1');
    unawaited(sync((uid: 'u1', pull: false)));
    await pumpEventQueue();

    await accountData().holdWrites('u1').timeout(const Duration(seconds: 5));
    expect(hold.holds('u1'), isTrue);
    verify(() => clips.stop()).called(1);
    verify(() => training.stop()).called(1);
    expect((await accountData().clear('u1')).isOk, isTrue);
  });

  test('DeviceAccountData clears the phone only once a run that outlived the '
      'hold has ended, so it writes nothing after', () async {
    await nights.save(manualNight(monday));
    cloud.gate = Completer<void>();
    final run = sync((uid: 'u1', pull: false));
    await pumpEventQueue();
    await accountData().holdWrites('u1');

    final clearing = accountData(limit: const Duration(seconds: 10))
        .clear('u1');
    await pumpEventQueue();
    cloud.gate!.complete();
    expect((await clearing).isOk, isTrue);
    await run;
    expect(await db.select(db.cloudCopies).get(), isEmpty);
  });

  test('GetBackupUser gives the signed-in user unless held', () {
    final currentUser = _MockCurrentUser();
    final backupUser = GetBackupUser(currentUser, hold);
    expect(backupUser(), isNull);
    when(() => currentUser()).thenReturn(const AuthUser(id: 'u1'));
    expect(backupUser(), 'u1');
    hold.hold('u1');
    expect(backupUser(), isNull);
    hold
      ..release('u1')
      ..hold('u2');
    expect(backupUser(), 'u1');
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
    final data = accountData(folders: folders);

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
    expect((await accountData(folders: folders).clear('u1')).isOk, isTrue);
  });
}

/// Any night of [day], for a mocked call.
Night _nightOf(DateTime day) =>
    any(that: isA<Night>().having((night) => night.day, 'day', day));

/// An afternoon tracked on [day], kept at [at].
Night _nap(DateTime day, DateTime at) => Night(
  day: day,
  start: day.add(const Duration(hours: 13)),
  startOffset: Duration.zero,
  end: day.add(const Duration(hours: 13, minutes: 40)),
  endOffset: Duration.zero,
  source: NightSource.phone,
  minutesAsleep: 35,
  score: manualNight(day).score,
  scoreVersion: 1,
  sounds: const SoundSummary(snoringMinutes: 0, coughs: 0, talking: 0),
  updatedAt: at,
);

class _FailingCloud implements CloudNightRepository {
  @override
  Future<Result<CloudNights>> fetch(
    String uid, {
    required bool fromServer,
  }) async => const Err(NetworkFailure());

  @override
  Future<Result<CloudNights>> fetchDays(String uid, Set<DateTime> days) async =>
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
