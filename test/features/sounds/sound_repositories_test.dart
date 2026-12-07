import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/sounds/data/audio_clip_player.dart';
import 'package:good_night/features/sounds/data/drift_sound_event_repository.dart';
import 'package:good_night/features/sounds/data/drift_sound_settings_repository.dart';
import 'package:good_night/features/sounds/data/firebase_clip_backup_repository.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:just_waveform/just_waveform.dart';
import 'package:mocktail/mocktail.dart';

import 'sound_fixtures.dart';

class _MockBackUp extends Mock implements BackUpClips {}

class _FakeFiles implements ClipFiles {
  final uploads = <String, String>{};
  final deletes = <String>[];

  @override
  Future<void> upload(String path, String file) async => uploads[path] = file;

  @override
  Future<void> delete(String path) async => deletes.add(path);
}

void main() {
  group('DriftSoundEventRepository', () {
    late AppDatabase db;
    late Directory folder;
    late DriftSoundEventRepository events;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      folder = await Directory.systemTemp.createTemp('clips');
      events = DriftSoundEventRepository(db, folder: () async => folder.path);
    });

    tearDown(() async {
      await db.close();
      await folder.delete(recursive: true);
    });

    Future<List<SoundEvent>> night() => events.watchNight(soundDay).first;

    test('a night reads back in night order and is replaced whole', () async {
      final late = sound(
        'e000',
        minute: 90,
        kind: SoundKind.cough,
        confidence: .7,
      );
      final early = sound('e001', minute: 30, clip: null);
      await events.replaceNight(soundDay, [late, early]);
      expect(await night(), [early, late]);
      await events.replaceNight(soundDay, [late]);
      expect(await night(), [late]);
      expect(
        await events.watchNight(soundDay.add(const Duration(days: 1))).first,
        isEmpty,
      );
    });

    test(
      'a deleted clip waits for its purge, which deletes the file',
      () async {
        final file = File('${folder.path}/clip.m4a')..writeAsStringSync('aac');
        final clip = sound('e000');
        await events.replaceNight(soundDay, [clip]);

        await events.setClipDeleted([clip], true);
        expect((await night()).single.clipDeleted, isTrue);
        await events.setClipDeleted([clip], false);
        expect((await night()).single.playable, isTrue);

        await events.setClipDeleted([clip], true);
        await events.purgeDeletedClips([clip]);
        expect(file.existsSync(), isFalse);
        final purged = (await night()).single;
        expect(purged.clip, isNull);
        expect(purged.clipDeleted, isTrue);

        // Past its purge, Undo cannot bring it back.
        await events.setClipDeleted([purged], false);
        expect((await night()).single.clipDeleted, isTrue);
      },
    );

    test(
      'clips are deleted together; a purge of some leaves the others',
      () async {
        File('${folder.path}/a.m4a').writeAsStringSync('aac');
        File('${folder.path}/b.m4a').writeAsStringSync('aac');
        final c = File('${folder.path}/c.m4a')..writeAsStringSync('aac');
        final first = sound('e000', clip: 'a.m4a');
        final second = sound('e001', clip: 'b.m4a');
        final third = sound('e002', clip: 'c.m4a');
        await events.replaceNight(soundDay, [first, second, third]);
        await events.setClipDeleted([first, second], true);
        expect((await night()).map((e) => e.clipDeleted), [true, true, false]);
        await events.setClipDeleted([third], true);
        await events.purgeDeletedClips([first, second]);
        expect((await night()).map((e) => e.clip), [null, null, 'c.m4a']);
        expect(c.existsSync(), isTrue);
        await events.purgeDeletedClips();
        expect(c.existsSync(), isFalse);
        expect((await night()).map((e) => e.clip), [null, null, null]);
      },
    );

    test('backups are due for kept clips not backed up and purged ones '
        'that are', () async {
      final due = sound('e000');
      final done = sound('e001', backedUp: true);
      final pending = sound('e002', clipDeleted: true, backedUp: true);
      final purged = sound(
        'e003',
        clip: null,
        clipDeleted: true,
        backedUp: true,
      );
      final never = sound('e004', clip: null);
      await events.replaceNight(soundDay, [due, done, pending, purged, never]);
      expect((await events.backupsDue()).valueOrNull, [due, purged]);
      await events.setBackedUp(due, true);
      await events.setBackedUp(purged, false);
      expect((await events.backupsDue()).valueOrNull, isEmpty);
    });

    test('a purged clip never noted as backed up is due for removal: its '
        'upload may have reached Storage', () async {
      final clip = sound('e000', clipDeleted: true);
      await events.replaceNight(soundDay, [clip]);
      expect((await events.backupsDue()).valueOrNull, isEmpty);

      await events.purgeDeletedClips([clip]);
      final due = (await events.backupsDue()).valueOrNull!.single;
      expect(due.id, 'e000');
      expect(due.clip, isNull);

      // Removed once, it is done.
      await events.setBackedUp(due, false);
      expect((await events.backupsDue()).valueOrNull, isEmpty);
    });

    test('deleteNight deletes its events and clip files, keeping only the '
        'clips whose backup is to be removed', () async {
      final a = File('${folder.path}/a.m4a')..writeAsStringSync('aac');
      final b = File('${folder.path}/b.m4a')..writeAsStringSync('aac');
      final other = File('${folder.path}/c.m4a')..writeAsStringSync('aac');
      await events.replaceNight(soundDay, [
        sound('e000', clip: 'a.m4a', backedUp: true),
        // In its Undo, never backed up.
        sound('e001', clip: 'b.m4a', clipDeleted: true),
        sound('e002', clip: null),
        sound('e003', clip: null, clipDeleted: true, backedUp: true),
        sound('e004', clip: null, clipDeleted: true),
      ]);
      final otherDay = soundDay.add(const Duration(days: 1));
      final kept = SoundEvent(
        day: otherDay,
        id: 'e000',
        at: DateTime.utc(2026, 12, 7, 1),
        length: const Duration(seconds: 12),
        kind: SoundKind.cough,
        peak: -30,
        clip: 'c.m4a',
      );
      await events.replaceNight(otherDay, [kept]);

      expect((await events.deleteNight(soundDay)).isOk, isTrue);

      expect(a.existsSync() || b.existsSync(), isFalse);
      final left = await night();
      expect(left.map((e) => e.id), ['e000', 'e001', 'e003']);
      expect(
        left.every((e) => e.clip == null && e.clipDeleted && e.backedUp),
        isTrue,
      );
      // The other night's clip is still due for upload.
      expect((await events.backupsDue()).valueOrNull, [...left, kept]);
      expect(await events.watchNight(otherDay).first, [kept]);
      expect(other.existsSync(), isTrue);
    });

    group('quiet noise', () {
      late List<File> files;
      final quiet = sound(
        'e000',
        kind: SoundKind.noise,
        peak: -60,
        clip: 'a.m4a',
        clipDeleted: true,
      );
      final loud = sound('e001', kind: SoundKind.noise, clip: 'b.m4a');
      final snore = sound('e002', peak: -60, clip: 'c.m4a');
      final cough = sound(
        'e003',
        kind: SoundKind.cough,
        peak: -60,
        clip: 'd.m4a',
      );
      final speech = sound(
        'e004',
        kind: SoundKind.speech,
        peak: -60,
        clip: 'e.m4a',
      );

      setUp(() {
        files = [
          for (final name in ['a', 'b', 'c', 'd', 'e'])
            File('${folder.path}/$name.m4a')..writeAsStringSync('aac'),
        ];
      });

      test('a dropped clip loses its file and keeps its row with no clip, '
          'no backup due', () async {
        await events.replaceNight(soundDay, [
          quiet,
          loud,
          snore,
          cough,
          speech,
        ]);
        // Marked deleted from the start, the backup never sees it.
        expect((await events.backupsDue()).valueOrNull, [
          loud,
          snore,
          cough,
          speech,
        ]);

        expect((await events.dropDeletedClips([quiet])).isOk, isTrue);

        expect(files.map((f) => f.existsSync()), [
          false,
          true,
          true,
          true,
          true,
        ]);
        final left = await night();
        expect(
          left.first,
          quiet.copyWith(clip: () => null, clipDeleted: false),
        );
        expect(left.skip(1), [loud, snore, cough, speech]);
        expect((await events.backupsDue()).valueOrNull, [
          loud,
          snore,
          cough,
          speech,
        ]);
      });

      test('drop leaves clips a backup may have seen to the purge', () async {
        final undoing = sound('e001', clip: 'b.m4a', clipDeleted: true);
        final backedUp = quiet.copyWith(backedUp: true);
        await events.replaceNight(soundDay, [backedUp, undoing]);
        await events.dropDeletedClips([backedUp]);
        expect(files.first.existsSync(), isTrue);
        expect(await night(), [backedUp, undoing]);
      });

      test('a quiet clip kept before the change is settled at launch, its '
          'backup removed', () async {
        final kept = sound(
          'e000',
          kind: SoundKind.noise,
          peak: -60,
          clip: 'a.m4a',
          backedUp: true,
        );
        await events.replaceNight(soundDay, [kept, loud, snore, cough, speech]);
        final backUp = _MockBackUp();
        when(() => backUp()).thenAnswer((_) async => const Ok(null));

        expect((await SettleClips(events, backUp)()).isOk, isTrue);

        expect(files.map((f) => f.existsSync()), [
          false,
          true,
          true,
          true,
          true,
        ]);
        final settled = (await night()).first;
        expect(settled.id, 'e000');
        expect(settled.clip, isNull);
        expect(settled.playable, isFalse);
        expect((await events.backupsDue()).valueOrNull, [
          settled,
          loud,
          snore,
          cough,
          speech,
        ]);
        expect((await night()).skip(1), [loud, snore, cough, speech]);
      });

      test('a quiet clip kept before the change and never backed up is '
          'settled at launch, its backup removed: an upload may have '
          'started', () async {
        final kept = sound(
          'e000',
          kind: SoundKind.noise,
          peak: -60,
          clip: 'a.m4a',
        );
        await events.replaceNight(soundDay, [kept, loud, snore, cough, speech]);
        final backUp = _MockBackUp();
        when(() => backUp()).thenAnswer((_) async => const Ok(null));

        expect((await SettleClips(events, backUp)()).isOk, isTrue);

        expect(files.first.existsSync(), isFalse);
        final settled = (await night()).first;
        expect(settled.clip, isNull);
        expect(settled.clipDeleted && settled.backedUp, isTrue);
        expect((await events.backupsDue()).valueOrNull, [
          settled,
          loud,
          snore,
          cough,
          speech,
        ]);
      });

      test('a quiet clip whose drop never ran is dropped at launch, no '
          'backup due', () async {
        // The night was kept; the app died before dropDeletedClips.
        await events.replaceNight(soundDay, [
          quiet,
          loud,
          snore,
          cough,
          speech,
        ]);
        final backUp = _MockBackUp();
        when(() => backUp()).thenAnswer((_) async => const Ok(null));

        expect((await SettleClips(events, backUp)()).isOk, isTrue);

        expect(files.map((f) => f.existsSync()), [
          false,
          true,
          true,
          true,
          true,
        ]);
        expect(
          (await night()).first,
          quiet.copyWith(clip: () => null, clipDeleted: false),
        );
        expect((await events.backupsDue()).valueOrNull, [
          loud,
          snore,
          cough,
          speech,
        ]);
      });

      test('deleteNight drops quiet clips no backup saw and purges those '
          'kept before the change', () async {
        final old = sound(
          'e001',
          kind: SoundKind.noise,
          peak: -60,
          clip: 'b.m4a',
        );
        await events.replaceNight(soundDay, [quiet, old]);

        expect((await events.deleteNight(soundDay)).isOk, isTrue);

        expect(files[0].existsSync() || files[1].existsSync(), isFalse);
        final left = (await night()).single;
        expect(left.id, 'e001');
        expect(left.clip, isNull);
        expect((await events.backupsDue()).valueOrNull, [left]);
      });
    });

    test('clipFile is the file beside the logs, when it is there', () async {
      final clip = sound('e000');
      expect(
        (await events.clipFile(clip)).failureOrNull,
        isA<NotFoundFailure>(),
      );
      File('${folder.path}/clip.m4a').writeAsStringSync('aac');
      expect(
        (await events.clipFile(clip)).valueOrNull,
        '${folder.path}/clip.m4a',
      );
      expect(
        (await events.clipFile(sound('e001', clip: null))).failureOrNull,
        isA<NotFoundFailure>(),
      );
    });

    test('deleteClipFiles deletes what is there', () async {
      final file = File('${folder.path}/a.m4a')..writeAsStringSync('aac');
      expect(
        (await events.deleteClipFiles(['a.m4a', 'gone.m4a'])).isOk,
        isTrue,
      );
      expect(file.existsSync(), isFalse);
    });
  });

  test('DriftSoundSettingsRepository defaults to Save clips on', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final settings = DriftSoundSettingsRepository(db);
    expect((await settings.get()).valueOrNull, const SoundSettings());
    await settings.save(const SoundSettings(saveClips: false));
    expect(
      (await settings.get()).valueOrNull,
      const SoundSettings(saveClips: false),
    );
    await db.close();
  });

  group('FirebaseClipBackupRepository', () {
    late FakeFirebaseFirestore firestore;
    late _FakeFiles files;
    String? uid;

    setUp(() {
      firestore = FakeFirebaseFirestore();
      files = _FakeFiles();
      uid = 'u1';
    });

    FirebaseClipBackupRepository backup() =>
        FirebaseClipBackupRepository(firestore, files, uid: () => uid);

    test('backup is on until the user turns it off', () async {
      expect((await backup().enabled()).valueOrNull, isTrue);
      await firestore.doc('users/u1').set({'backup': false});
      expect((await backup().enabled()).valueOrNull, isFalse);
    });

    test('with nobody signed in there is no backup', () async {
      uid = null;
      expect((await backup().enabled()).valueOrNull, isFalse);
      expect(
        (await backup().upload(sound('e000'), '/clip.m4a')).failureOrNull,
        isA<AuthFailure>(),
      );
    });

    test('uploads the clip and writes its event', () async {
      final clip = sound('e004', kind: SoundKind.speech);
      expect((await backup().upload(clip, '/clips/a.m4a')).isOk, isTrue);
      expect(files.uploads, {'users/u1/clips/2026-12-06/e004': '/clips/a.m4a'});
      final doc = await firestore
          .doc('users/u1/nights/2026-12-06/sounds/e004')
          .get();
      expect(doc.data(), {
        'at': Timestamp.fromDate(clip.at),
        'kind': 'speech',
        'seconds': 12.0,
        'peak': -30.0,
        'deleted': false,
      });
    });

    test('removing deletes the clip and leaves a tombstone', () async {
      final clip = sound('e000');
      await backup().upload(clip, '/clips/a.m4a');
      expect((await backup().remove(clip)).isOk, isTrue);
      expect(files.deletes, ['users/u1/clips/2026-12-06/e000']);
      final doc = await firestore
          .doc('users/u1/nights/2026-12-06/sounds/e000')
          .get();
      expect(doc.data()?['deleted'], isTrue);
    });
  });

  test('AudioClipPlayer.levels takes each share\'s loudest pixel', () {
    // Pixels as min/max pairs: loudest 100, then 50, 20, 0.
    final waveform = Waveform(
      version: 1,
      flags: 0,
      sampleRate: 100,
      samplesPerPixel: 1,
      length: 4,
      data: Int16List.fromList([-100, 20, -10, 50, 0, 20, 0, 0]),
    );
    expect(AudioClipPlayer.levels(waveform, 2), [1.0, .2]);
    expect(AudioClipPlayer.levels(waveform, 4), [1.0, .5, .2, 0.0]);
    // More bars than pixels repeat them.
    expect(AudioClipPlayer.levels(waveform, 8), hasLength(8));
  });

  group('AudioClipPlayer.loudnessGain', () {
    // Pixels whose peaks are all [peak] (16-bit), and one at [loudest].
    Waveform wave(int peak, {int? loudest, int pixels = 100}) => Waveform(
      version: 1,
      flags: 0,
      sampleRate: 16000,
      samplesPerPixel: 160,
      length: pixels,
      data: Int16List.fromList([
        for (var i = 0; i < pixels; i++) ...[
          -peak,
          i == 0 && loudest != null ? loudest : peak,
        ],
      ]),
    );
    double db(int sample) => 20 * math.log(sample / 32768) / math.ln10;

    test('brings a clip to the target loudness', () {
      // -40 dBFS throughout: 20 dB up to -20.
      expect(
        AudioClipPlayer.loudnessGain(wave(328)),
        closeTo(AudioClipPlayer.targetLoudness - db(328), 1e-9),
      );
      // A loud clip comes down.
      expect(AudioClipPlayer.loudnessGain(wave(16384)), lessThan(0));
    });

    test('raises a quiet clip by at most 36 dB', () {
      expect(AudioClipPlayer.loudnessGain(wave(10)), AudioClipPlayer.maxGain);
    });

    test('keeps the peak under the ceiling', () {
      final gain = AudioClipPlayer.loudnessGain(wave(100, loudest: 20000));
      expect(gain, closeTo(AudioClipPlayer.peakCeiling - db(20000), 1e-9));
      expect(db(20000) + gain, lessThan(0));
    });

    test('leaves a silent clip as it is', () {
      expect(AudioClipPlayer.loudnessGain(wave(0)), 0);
      expect(AudioClipPlayer.loudnessGain(wave(0, pixels: 0)), 0);
    });
  });
}
