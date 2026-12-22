import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/training/data/connectivity_network_repository.dart';
import 'package:good_night/features/training/data/device_training_files_repository.dart';
import 'package:good_night/features/training/data/drift_training_queue_repository.dart';
import 'package:good_night/features/training/data/event_training_sounds_reader.dart';
import 'package:good_night/features/training/data/firebase_training_store_repository.dart';
import 'package:good_night/features/training/domain/training_entities.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/storage/fake_upload_task.dart';
import '../sounds/sound_fixtures.dart';

class _MockBackup extends Mock implements BackupExclusion {}

class _MockEvents extends Mock implements SoundEventRepository {}

class _MockStorage extends Mock implements FirebaseStorage {}

class _MockReference extends Mock implements Reference {}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final day = DateTime.utc(2026, 12, 6);
  final at = DateTime.utc(2026, 12, 6, 8);

  group('DriftTrainingQueueRepository', () {
    late AppDatabase db;
    late DriftTrainingQueueRepository queue;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      queue = DriftTrainingQueueRepository(db);
    });
    tearDown(() => db.close());

    test('queues a day once, with or without segments', () async {
      expect((await queue.queue(day, audio: true, at: at)).valueOrNull, isTrue);
      expect(
        (await queue.queue(day, audio: true, at: at)).valueOrNull,
        isFalse,
      );
      expect((await queue.all()).valueOrNull, [
        TrainingUpload(day: day, queuedAt: at, audio: TrainingAudio.pending),
      ]);
    });

    test('a day without segments takes them once', () async {
      await queue.queue(day, audio: false, at: at);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.none);
      expect((await queue.queue(day, audio: true, at: at)).valueOrNull, isTrue);
      await queue.setAudio(day, TrainingAudio.uploaded);
      expect(
        (await queue.queue(day, audio: true, at: at)).valueOrNull,
        isFalse,
      );
    });

    test('drops only waiting segments', () async {
      await queue.queue(day, audio: true, at: at);
      await queue.dropAudio(day);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.none);
      await queue.setAudio(day, TrainingAudio.uploaded);
      await queue.dropAudio(day);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.uploaded);
    });

    test('notes the manifest', () async {
      await queue.queue(day, audio: false, at: at);
      await queue.setManifest(day, 'abc', at);
      final row = (await queue.get(day)).valueOrNull!;
      expect((row.manifestHash, row.manifestUploadedAt), ('abc', at));
    });

    test('forgets a day only while nothing of it waits or went up', () async {
      final other = DateTime.utc(2026, 12, 7);
      final third = DateTime.utc(2026, 12, 8);
      await queue.queue(day, audio: false, at: at);
      await queue.queue(other, audio: true, at: at);
      await queue.queue(third, audio: false, at: at);
      await queue.setManifest(third, 'abc', at);
      for (final d in [day, other, third]) {
        await queue.removeEmpty(d);
      }
      expect((await queue.all()).valueOrNull!.map((u) => u.day), [
        other,
        third,
      ]);
      expect((await queue.get(day)).valueOrNull, isNull);
    });
  });

  group('DeviceTrainingFilesRepository', () {
    late Directory temp;
    late _MockBackup backup;
    late DeviceTrainingFilesRepository files;

    setUp(() {
      temp = Directory.systemTemp.createTempSync('training');
      backup = _MockBackup();
      when(() => backup.exclude(any())).thenAnswer((_) async => const Ok(null));
      files = DeviceTrainingFilesRepository(
        backup,
        folder: () async => '${temp.path}/training',
      );
    });
    tearDown(() => temp.deleteSync(recursive: true));

    String writeLog() {
      final nights = Directory('${temp.path}/nights')..createSync();
      File('${nights.path}/s1.m4a').writeAsBytesSync([1, 2, 3]);
      File('${nights.path}/s3.m4a').writeAsBytesSync([4]);
      File('${nights.path}/other.m4a').writeAsBytesSync([5]);
      final log = File('${nights.path}/night.jsonl')
        ..writeAsStringSync(
          [
            '{"type":"start"}',
            '{"type":"sound","at":1,"seconds":2,"peak":-30,"file":"s1.m4a"}',
            '{"type":"sound","at":5,"seconds":2,"peak":-30,"file":"s2.m4a"}',
            '{"type":"sound","at":9,"seconds":2,"peak":-30,"file":"s3.m4a"}',
            '{"type":"event","at":1,"clip":"s1.m4a"}',
            '{"type":"sou',
          ].join('\n'),
        );
      return log.path;
    }

    test('names the segments of the sound lines', () {
      expect(
        DeviceTrainingFilesRepository.segmentFiles(
          File(writeLog()).readAsStringSync(),
        ),
        ['s1.m4a', 's2.m4a', 's3.m4a'],
      );
    });

    test('packs the segments still there and copies the log, out of the '
        'backup', () async {
      final log = writeLog();
      expect((await files.take(day, log)).isOk, isTrue);
      final zip = (await files.segments(day)).valueOrNull!;
      expect(zip, endsWith('training/2026-12-06/segments.zip'));
      final archive = ZipDecoder().decodeBytes(File(zip).readAsBytesSync());
      expect(archive.files.map((f) => f.name), ['s1.m4a', 's3.m4a']);
      expect(archive.files.first.content, [1, 2, 3]);
      expect((await files.log(day)).valueOrNull, File(log).readAsStringSync());
      verify(() => backup.exclude('${temp.path}/training')).called(1);

      await files.deleteSegments(day);
      expect((await files.segments(day)).valueOrNull, isNull);
      expect((await files.log(day)).valueOrNull, isNotNull);
    });

    test(
      'writes the manifest gzipped, its hash following its content',
      () async {
        final first = (await files.writeManifest(day, {'a': 1})).valueOrNull!;
        final json = utf8.decode(
          gzip.decode(File(first.file).readAsBytesSync()),
        );
        expect(jsonDecode(json), {'a': 1});
        expect((await files.manifest(day)).valueOrNull, first);
        final same = (await files.writeManifest(day, {'a': 1})).valueOrNull!;
        expect(same.hash, first.hash);
        final changed = (await files.writeManifest(day, {'a': 2})).valueOrNull!;
        expect(changed.hash, isNot(first.hash));
      },
    );

    test('names the days it holds', () async {
      expect((await files.days()).valueOrNull, isEmpty);
      await files.writeManifest(day, {'a': 1});
      Directory('${temp.path}/training/other').createSync();
      expect((await files.days()).valueOrNull, [day]);
    });

    test('deletes all it held for a day', () async {
      await files.take(day, writeLog());
      await files.writeManifest(day, {'a': 1});
      await files.delete(day);
      expect((await files.log(day)).valueOrNull, isNull);
      expect((await files.manifest(day)).valueOrNull, isNull);
      expect((await files.delete(day)).isOk, isTrue);
    });
  });

  test('Wi-Fi or a wire is unmetered, mobile alone is cellular', () {
    final kind = ConnectivityNetworkRepository.networkKind;
    expect(
      kind([ConnectivityResult.mobile, ConnectivityResult.wifi]),
      NetworkKind.unmetered,
    );
    expect(kind([ConnectivityResult.ethernet]), NetworkKind.unmetered);
    expect(kind([ConnectivityResult.mobile]), NetworkKind.cellular);
    expect(kind([ConnectivityResult.vpn]), NetworkKind.none);
    expect(kind([ConnectivityResult.none]), NetworkKind.none);
  });

  test(
    'the store paths are by user and day, in the project training bucket',
    () {
      expect(
        FirebaseTrainingStoreRepository.path('u1', day, 'segments.zip'),
        'training/u1/2026-12-06/segments.zip',
      );
      expect(
        FirebaseTrainingStoreRepository.bucket('goodnight-dev'),
        'gs://goodnight-dev-training',
      );
    },
  );

  group('FirebaseTrainingStoreRepository', () {
    late _MockStorage storage;
    late FakeUploadTask task;
    String? uid;

    setUpAll(() {
      registerFallbackValue(File(''));
      registerFallbackValue(SettableMetadata());
    });

    setUp(() {
      storage = _MockStorage();
      task = FakeUploadTask();
      uid = 'u1';
      final reference = _MockReference();
      when(() => storage.ref(any())).thenReturn(reference);
      when(() => reference.putFile(any(), any())).thenAnswer((_) => task);
    });

    FirebaseTrainingStoreRepository store() =>
        FirebaseTrainingStoreRepository(storage, uid: () => uid);

    test('with nobody to send for, an upload fails and sends '
        'nothing', () async {
      uid = null;
      expect(store().signedIn, isFalse);
      expect(
        (await store().uploadManifest(day, '/m.gz')).failureOrNull,
        isA<AuthFailure>(),
      );
      expect(
        (await store().uploadSegments(day, '/s.zip')).failureOrNull,
        isA<AuthFailure>(),
      );
      verifyNever(() => storage.ref(any()));
    });

    test('an upload ends with its task, or failed once cancelled', () async {
      final repository = store();
      final sent = repository.uploadManifest(day, '/m.gz');
      task.finish();
      expect((await sent).isOk, isTrue);
      verify(() => storage.ref('training/u1/2026-12-06/night.json.gz'));

      task = FakeUploadTask();
      final cut = repository.uploadSegments(day, '/s.zip');
      repository.cancelUpload();
      expect((await cut).isOk, isFalse);
      expect(task.cancelled, isTrue);
    });
  });

  test('passes on each sound with its model and the user\'s label', () async {
    final events = _MockEvents();
    final labelled = SoundEvent(
      day: day,
      id: 'e000',
      at: DateTime.utc(2026, 12, 6, 1),
      length: const Duration(seconds: 3),
      kind: SoundKind.speech,
      peak: -30,
      confidence: 0.7,
      model: 'apple-sound-v1',
      label: SoundKind.cough,
    );
    when(() => events.watchNight(day))
        .thenAnswer((_) => Stream.value([labelled, sound('e001')]));
    final sounds = (await EventTrainingSoundsReader(events).sounds(day))
        .valueOrNull!;
    expect(sounds.map((s) => (s.event.id, s.model, s.label)), [
      ('e000', 'apple-sound-v1', SoundKind.cough),
      ('e001', null, null),
    ]);
  });
}
