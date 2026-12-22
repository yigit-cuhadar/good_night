import 'dart:async';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/domain.dart' show SleepVitals;
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/night/domain/night_repository.dart';
import 'package:good_night/features/onboarding/domain/onboarding.dart';
import 'package:good_night/features/onboarding/domain/onboarding_repository.dart';
import 'package:good_night/features/sounds/domain/night_sounds_lock.dart';
import 'package:good_night/features/training/data/drift_training_queue_repository.dart';
import 'package:good_night/features/training/domain/training_entities.dart';
import 'package:good_night/features/training/domain/training_repositories.dart';
import 'package:good_night/features/training/domain/training_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../night/night_fixtures.dart';
import 'training_fixtures.dart';

class _MockStore extends Mock implements TrainingStoreRepository {}

class _MockNetwork extends Mock implements NetworkRepository {}

class _MockSounds extends Mock implements TrainingSoundsReader {}

class _MockNights extends Mock implements NightRepository {}

class _MockOnboarding extends Mock implements OnboardingRepository {}

/// The phone's files, in memory: a manifest's hash is its content.
class _FakeFiles implements TrainingFilesRepository {
  final logs = <DateTime, String>{};
  final segmentFiles = <DateTime, String>{};
  final manifests = <DateTime, Map<String, Object?>>{};
  bool failTake = false;

  @override
  Future<Result<void>> take(DateTime day, String logPath) async {
    if (failTake) return const Err(UnknownFailure('disk'));
    logs[day] = 'log of $logPath';
    segmentFiles[day] = 'zip of $logPath';
    return const Ok(null);
  }

  @override
  Future<Result<String?>> log(DateTime day) async => Ok(logs[day]);

  @override
  Future<Result<String?>> segments(DateTime day) async => Ok(segmentFiles[day]);

  @override
  Future<Result<void>> deleteSegments(DateTime day) async {
    segmentFiles.remove(day);
    return const Ok(null);
  }

  @override
  Future<Result<TrainingManifestFile>> writeManifest(
    DateTime day,
    Map<String, Object?> manifest,
  ) async {
    manifests[day] = manifest;
    return Ok(_file(day, manifest));
  }

  @override
  Future<Result<TrainingManifestFile?>> manifest(DateTime day) async =>
      Ok(switch (manifests[day]) {
        final manifest? => _file(day, manifest),
        null => null,
      });

  static TrainingManifestFile _file(DateTime day, Map<String, Object?> m) =>
      (file: 'manifest ${trainingDay(day)}', hash: m.toString());

  @override
  Future<Result<List<DateTime>>> days() async =>
      Ok({...logs.keys, ...segmentFiles.keys, ...manifests.keys}.toList());

  @override
  Future<Result<void>> delete(DateTime day) async {
    logs.remove(day);
    segmentFiles.remove(day);
    manifests.remove(day);
    return const Ok(null);
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final day = DateTime.utc(2026, 12, 6);
  final queuedAt = DateTime.utc(2026, 12, 6, 8);
  const logPath = '/nights/night.jsonl';
  late AppDatabase db;
  late DriftTrainingQueueRepository queue;
  late _FakeFiles files;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    queue = DriftTrainingQueueRepository(db);
    files = _FakeFiles();
  });
  tearDown(() => db.close());

  group('NightTrainingHold', () {
    NightTrainingHold hold() =>
        NightTrainingHold(queue, files, now: () => queuedAt);

    test('packs the segments and queues the day with them', () async {
      await hold().hold(day, logPath);
      expect(files.segmentFiles[day], 'zip of $logPath');
      expect(
        (await queue.get(day)).valueOrNull,
        TrainingUpload(
          day: day,
          queuedAt: queuedAt,
          audio: TrainingAudio.pending,
        ),
      );
    });

    test('gives segments to a wearable night queued without them', () async {
      await queue.queue(day, audio: false, at: queuedAt);
      await hold().hold(day, logPath);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.pending);
    });

    test('leaves a day whose segments wait alone', () async {
      await queue.queue(day, audio: true, at: queuedAt);
      files.logs[day] = 'first';
      await hold().hold(day, '/nights/second.jsonl');
      expect(files.logs[day], 'first');
    });

    test('of a night after one whose segments went up, holds the log '
        'alone', () async {
      await queue.queue(day, audio: true, at: queuedAt);
      await queue.setAudio(day, TrainingAudio.uploaded);
      files.logs[day] = 'first';
      await hold().hold(day, '/nights/second.jsonl');
      expect(files.logs[day], 'log of /nights/second.jsonl');
      expect(files.segmentFiles, isEmpty);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.uploaded);
    });

    test('of a night replaced nothing waits, and the one that takes its day '
        'is packed', () async {
      await hold().hold(day, '/nights/mistaken.jsonl');
      await files.writeManifest(day, {'night': 'mistaken'});
      await hold().drop(day);
      expect((await files.days()).valueOrNull, isEmpty);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.none);

      await hold().hold(day, logPath);
      expect(files.segmentFiles[day], 'zip of $logPath');
      expect(files.logs[day], 'log of $logPath');
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.pending);
    });

    test('packing that fails queues nothing', () async {
      files.failTake = true;
      await hold().hold(day, logPath);
      expect((await queue.get(day)).valueOrNull, isNull);
    });

    test('release takes waiting segments back', () async {
      await hold().hold(day, logPath);
      await hold().release(day);
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.none);
      expect(files.segmentFiles, isEmpty);
    });
  });

  test('the consent is given once onboarding is past its step', () {
    Onboarding at(
      OnboardingStep step, [
      OnboardingStage stage = OnboardingStage.steps,
    ]) => Onboarding(
      progress: OnboardingProgress(step: step, stage: stage),
    );
    expect(trainingConsented(at(OnboardingStep.consent)), isFalse);
    expect(trainingConsented(at(OnboardingStep.age)), isFalse);
    expect(trainingConsented(at(OnboardingStep.health)), isTrue);
    expect(
      trainingConsented(at(OnboardingStep.welcome, OnboardingStage.done)),
      isTrue,
    );
  });

  group('UploadTrainingNights', () {
    late _MockStore store;
    late _MockNetwork network;
    late _MockSounds sounds;
    late _MockNights nights;
    late _MockOnboarding onboarding;
    late DateTime now;
    late Map<DateTime, Night> stored;
    late NightSoundsLock lock;

    setUp(() {
      store = _MockStore();
      network = _MockNetwork();
      sounds = _MockSounds();
      nights = _MockNights();
      onboarding = _MockOnboarding();
      now = queuedAt.add(const Duration(hours: 1));
      stored = {};
      lock = NightSoundsLock();
      when(() => store.signedIn).thenReturn(true);
      when(() => store.uploadManifest(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => store.uploadSegments(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => network.kind())
          .thenAnswer((_) async => const Ok(NetworkKind.unmetered));
      when(() => sounds.sounds(any())).thenAnswer((_) async => const Ok([]));
      when(() => onboarding.get()).thenAnswer(
        (_) async => const Ok(
          Onboarding(progress: OnboardingProgress(stage: OnboardingStage.done)),
        ),
      );
      when(() => nights.watchSince(any()))
          .thenAnswer((_) => Stream.value(stored.values.toList()));
      when(() => nights.get(any())).thenAnswer(
        (call) async => switch (stored[call.positionalArguments.first]) {
          final night? => Ok(night),
          null => const Err(NotFoundFailure('none')),
        },
      );
      when(() => nights.vitals(any()))
          .thenAnswer((_) async => const Ok(SleepVitals(lowestHeartRate: 50)));
    });

    UploadTrainingNights upload() => UploadTrainingNights(
      queue,
      files,
      store,
      network,
      sounds,
      nights,
      onboarding,
      lock,
      now: () => now,
    );

    Future<void> phoneNightHeld() async {
      stored[day] = measuredNight(day, NightSource.phone);
      await NightTrainingHold(
        queue,
        files,
        now: () => queuedAt,
      ).hold(day, logPath);
    }

    test('uploads the manifest and the segments, then deletes them', () async {
      await phoneNightHeld();
      expect((await upload()()).valueOrNull, 2);
      verify(() => store.uploadManifest(day, 'manifest 2026-12-06')).called(1);
      verify(() => store.uploadSegments(day, 'zip of $logPath')).called(1);
      final row = (await queue.get(day)).valueOrNull!;
      expect(row.audio, TrainingAudio.uploaded);
      expect(row.manifestUploadedAt, now);
      expect(files.segmentFiles, isEmpty);
      final manifest = files.manifests[day]!;
      expect(manifest['log'], 'log of $logPath');
      expect((manifest['vitals']! as Map)['lowestHeartRate'], 50);
    });

    test('waits for a user and for the consent', () async {
      await phoneNightHeld();
      when(() => store.signedIn).thenReturn(false);
      expect((await upload()()).valueOrNull, 0);
      when(() => store.signedIn).thenReturn(true);
      when(() => onboarding.get()).thenAnswer(
        (_) async => const Ok(
          Onboarding(
            progress: OnboardingProgress(step: OnboardingStep.consent),
          ),
        ),
      );
      expect((await upload()()).valueOrNull, 0);
      verifyNever(() => store.uploadSegments(any(), any()));
    });

    test(
      'queues every night, wearable and manual ones without segments',
      () async {
        final watch = DateTime.utc(2026, 12, 5);
        final manual = DateTime.utc(2026, 12, 4);
        stored[watch] = measuredNight(watch, NightSource.health);
        stored[manual] = manualNight(manual);
        await upload()();
        final rows = (await queue.all()).valueOrNull!;
        expect(rows.map((r) => (r.day, r.audio)), [
          (manual, TrainingAudio.none),
          (watch, TrainingAudio.none),
        ]);
        verify(() => store.uploadManifest(watch, any())).called(1);
        verify(() => store.uploadManifest(manual, any())).called(1);
        expect((files.manifests[manual]!['night']! as Map)['source'], 'manual');
        verifyNever(() => store.uploadSegments(any(), any()));
      },
    );

    test('over cellular, waits three days', () async {
      await phoneNightHeld();
      when(() => network.kind())
          .thenAnswer((_) async => const Ok(NetworkKind.cellular));
      expect((await upload()()).valueOrNull, 0);
      now = queuedAt.add(TrainingUpload.wifiWait);
      expect((await upload()()).valueOrNull, 2);
    });

    test(
      'writes the manifest again only when it changed, while open',
      () async {
        await phoneNightHeld();
        await upload()();
        await upload()();
        verify(() => store.uploadManifest(any(), any())).called(1);

        stored[day] = measuredNight(day, NightSource.merged);
        now = now.add(const Duration(days: 6));
        await upload()();
        verify(() => store.uploadManifest(any(), any())).called(1);
        expect(
          (await queue.get(day)).valueOrNull!.manifestUploadedAt,
          queuedAt.add(const Duration(hours: 1)),
        );

        stored[day] = measuredNight(day, NightSource.health);
        now = now.add(const Duration(days: 1));
        await upload()();
        verifyNever(() => store.uploadManifest(any(), any()));
        // Done: what the phone held of it goes.
        expect(files.logs, isEmpty);
        expect(files.manifests, isEmpty);
      },
    );

    test('a night deleted after its manifest keeps it; its segments still '
        'go', () async {
      await phoneNightHeld();
      when(() => network.kind())
          .thenAnswer((_) async => const Ok(NetworkKind.none));
      await upload()();
      stored.clear();
      when(() => network.kind())
          .thenAnswer((_) async => const Ok(NetworkKind.unmetered));
      expect((await upload()()).valueOrNull, 2);
      expect((files.manifests[day]!['night']! as Map)['source'], 'phone');
      verify(() => store.uploadSegments(day, any())).called(1);
    });

    test('a night deleted before any manifest sends its log alone', () async {
      await phoneNightHeld();
      stored.clear();
      expect((await upload()()).valueOrNull, 2);
      expect(files.manifests[day]!['night'], isNull);
      expect(files.manifests[day]!['log'], 'log of $logPath');
    });

    test('forgets a day with nothing to send', () async {
      await queue.queue(day, audio: false, at: queuedAt);
      expect((await upload()()).valueOrNull, 0);
      expect((await queue.all()).valueOrNull, isEmpty);
    });

    test('segments the store refuses are not tried again', () async {
      await phoneNightHeld();
      when(() => store.uploadSegments(any(), any()))
          .thenAnswer((_) async => const Err(PermissionFailure()));
      await upload()();
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.uploaded);
      expect(files.segmentFiles, isEmpty);
    });

    test(
      'offline mid-way, stops and keeps everything for the next run',
      () async {
        await phoneNightHeld();
        when(() => store.uploadManifest(any(), any()))
            .thenAnswer((_) async => const Err(NetworkFailure()));
        expect((await upload()()).valueOrNull, 0);
        final row = (await queue.get(day)).valueOrNull!;
        expect(
          (row.audio, row.manifestUploadedAt),
          (TrainingAudio.pending, null),
        );
        expect(files.segmentFiles, isNotEmpty);
      },
    );

    test('deletes what the phone holds for a day not queued', () async {
      final left = DateTime.utc(2026, 12, 1);
      files.logs[left] = 'log';
      files.manifests[left] = {'night': null};
      await upload()();
      expect(files.logs.keys, isNot(contains(left)));
      expect(files.manifests.keys, isNot(contains(left)));
      verifyNever(() => store.uploadManifest(left, any()));
    });

    test('a night being kept, packed but not queued yet, is not taken for '
        'a leftover', () async {
      final keeping = Completer<void>();
      final kept = lock.hold(() async {
        await files.take(day, logPath);
        await keeping.future;
        await queue.queue(day, audio: true, at: queuedAt);
      });
      stored[day] = measuredNight(day, NightSource.phone);
      final run = upload()();
      await pumpEventQueue();
      keeping.complete();
      await Future.wait([kept, run]);
      expect(
        (await queue.get(day)).valueOrNull!.audio,
        isNot(TrainingAudio.none),
      );
      verify(() => store.uploadSegments(day, 'zip of $logPath')).called(1);
    });

    test('runs one at a time', () async {
      await phoneNightHeld();
      final uploader = upload();
      final first = uploader();
      final second = uploader();
      final third = uploader();
      await Future.wait([first, second, third]);
      verify(() => store.uploadSegments(any(), any())).called(1);
    });

    test('stop cuts the upload short and ends with the run; the segments '
        'wait', () async {
      await phoneNightHeld();
      final sent = Completer<Result<void>>();
      when(() => store.uploadSegments(any(), any()))
          .thenAnswer((_) => sent.future);
      when(() => store.cancelUpload()).thenAnswer(
        (_) => sent.complete(const Err(UnknownFailure('cancelled'))),
      );
      final uploader = upload();
      final run = uploader();
      await untilCalled(() => store.uploadSegments(any(), any()));
      await uploader.stop().timeout(const Duration(seconds: 5));
      await run;
      expect((await queue.get(day)).valueOrNull!.audio, TrainingAudio.pending);
      expect(files.segmentFiles, isNotEmpty);
    });
  });
}
