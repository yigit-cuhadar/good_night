import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/native.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/night/data/drift_night_repository.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/sounds/data/audio_clip_player.dart';
import 'package:good_night/features/sounds/data/drift_sound_event_repository.dart';
import 'package:good_night/features/sounds/data/drift_sound_settings_repository.dart';
import 'package:good_night/features/sounds/data/firebase_clip_backup_repository.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:just_waveform/just_waveform.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/storage/fake_upload_task.dart';
import '../night/night_fixtures.dart';
import '../tracked_night/night_logs.dart';
import 'sound_fixtures.dart';

class _MockBackUp extends Mock implements BackUpClips {}

class _MockFirestore extends Mock implements FirebaseFirestore {}

// Mocked only here, to never answer.
// ignore: subtype_of_sealed_class
class _MockDocument extends Mock
    implements DocumentReference<Map<String, dynamic>> {}

// ignore: subtype_of_sealed_class
class _MockSnapshot extends Mock
    implements DocumentSnapshot<Map<String, dynamic>> {}

class _MockStorage extends Mock implements FirebaseStorage {}

class _MockReference extends Mock implements Reference {}

class _FakeFiles implements ClipFiles {
  final uploads = <String, String>{};
  final deletes = <String>[];
  int cancelled = 0;

  /// Holds each deletion until it completes, when given.
  Completer<void>? deleting;

  @override
  Future<void> upload(String path, String file) async => uploads[path] = file;

  @override
  void cancelUpload() => cancelled++;

  @override
  Future<void> delete(String path) async {
    await deleting?.future;
    deletes.add(path);
  }

  @override
  Future<void> download(String path, String file) async =>
      File(file).writeAsStringSync(path);
}

void main() {
  setUpAll(() {
    registerFallbackValue(File(''));
    registerFallbackValue(SettableMetadata());
  });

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
        clip: null,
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

    test('a sound keeps its model, and the user\'s label', () async {
      final event = SoundEvent(
        day: soundDay,
        id: 'e000',
        at: DateTime.utc(2026, 12, 6, 1),
        length: const Duration(seconds: 3),
        kind: SoundKind.snoring,
        peak: -30,
        confidence: .64,
        model: 'apple-sound-v1',
      );
      final other = sound('e001', minute: 180);
      await events.replaceNight(soundDay, [event, other]);
      expect((await night()).first, event);
      expect((await events.setLabel(event, SoundKind.cough)).isOk, isTrue);
      expect(await night(), [event.copyWith(label: SoundKind.cough), other]);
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

    test('a label makes a backed-up kept clip due again; a label set during '
        'its upload keeps it due', () async {
      final kept = sound('e000', backedUp: true);
      final purged = sound('e001', clip: null, clipDeleted: true);
      await events.replaceNight(soundDay, [kept, purged]);
      await events.setLabel(kept, SoundKind.cough);
      await events.setLabel(purged, SoundKind.cough);
      final due = (await events.backupsDue()).valueOrNull!;
      expect(due.map((e) => e.id), ['e000']);

      // Uploaded with cough, but answered speech meanwhile.
      await events.setLabel(kept, SoundKind.speech);
      await events.setBackedUp(due.single, true);
      expect(
        (await events.backupsDue()).valueOrNull!.single.label,
        SoundKind.speech,
      );
      await events.setBackedUp(kept.copyWith(label: SoundKind.speech), true);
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
      expect(await night(), isEmpty);
      final due = (await events.backupsDue()).valueOrNull!;
      final left = due.where((e) => e.day == soundDay);
      expect(left.map((e) => (e.id, e.backedUp)), [
        ('e000', true),
        ('e001', false),
        ('e003', true),
      ]);
      expect(left.every((e) => e.clip == null && e.clipDeleted), isTrue);
      // The other night's clip is still due for upload.
      expect(due.last, kept);
      expect(await events.watchNight(otherDay).first, [kept]);
      expect(other.existsSync(), isTrue);

      // Once its backup is removed, a deleted night's event is gone.
      await events.setBackedUp(left.first, false);
      expect((await events.backupsDue()).valueOrNull, hasLength(3));
      final rows = await db.select(db.soundEvents).get();
      expect(rows.map((r) => r.id), ['e001', 'e003', 'e000']);
    });

    test('backups are due for every deleted night\'s event, backed up or '
        'not', () async {
      await events.replaceNight(soundDay, [
        sound('e000', clip: 'a.m4a', backedUp: true),
        sound('e001', clip: 'b.m4a'),
        sound('e002', clip: null, clipDeleted: true, backedUp: true),
      ]);
      final otherDay = soundDay.add(const Duration(days: 1));
      await events.replaceNight(otherDay, [
        sound('e000', day: otherDay, clip: 'c.m4a', backedUp: true),
      ]);
      await events.deleteNight(soundDay);

      final due = (await events.backupsDue()).valueOrNull!;
      expect(due.map((e) => (e.day, e.id, e.backedUp)), [
        (soundDay, 'e000', true),
        (soundDay, 'e001', false),
        (soundDay, 'e002', true),
      ]);
      expect(due.every((e) => e.clip == null && e.clipDeleted), isTrue);

      for (final e in due) {
        await events.setBackedUp(e, false);
      }
      expect((await events.backupsDue()).valueOrNull, isEmpty);
    });

    test('an upload that ends after its night was deleted leaves its '
        'removal due', () async {
      final clip = sound('e000', clip: 'a.m4a');
      await events.replaceNight(soundDay, [clip]);
      await events.deleteNight(soundDay);

      await events.setBackedUp(clip, true);

      final due = (await events.backupsDue()).valueOrNull!.single;
      expect(
        (due.id, due.clip, due.clipDeleted, due.backedUp),
        ('e000', null, true, true),
      );
    });

    group('a new night on the day of a deleted one', () {
      setUp(() async {
        await events.replaceNight(soundDay, [
          sound('e000', clip: 'a.m4a', backedUp: true),
          sound('e001', clip: null),
          sound('e002', clip: 'a.m4a', backedUp: true),
        ]);
        await events.deleteNight(soundDay);
      });

      test('keeps the deleted clips\' backups to remove, and numbers its '
          'events after them', () async {
        File('${folder.path}/n.m4a').writeAsStringSync('aac');
        final written = (await events.replaceNight(soundDay, [
          sound('e000', clip: 'n.m4a'),
          sound('e001', minute: 90, clip: null),
        ])).valueOrNull!;

        expect(written.map((e) => e.id), ['e003', 'e004']);
        expect(written.first.clip, 'n.m4a');
        expect(await night(), written);
        final due = (await events.backupsDue()).valueOrNull!;
        expect(due.map((e) => (e.id, e.clipDeleted)), [
          ('e000', true),
          ('e002', true),
          ('e003', false),
        ]);

        // Removing the old backups leaves the new night alone.
        for (final old in due.take(2)) {
          await events.setBackedUp(old, false);
        }
        expect(await night(), written);
        expect((await events.backupsDue()).valueOrNull, [written.first]);
      });

      test('a night written again keeps the backups to remove of the night '
          'it replaces, and leaves the files', () async {
        final a = File('${folder.path}/a.m4a')..writeAsStringSync('aac');
        final first = (await events.replaceNight(soundDay, [
          sound('e000', clip: 'a.m4a', backedUp: true),
        ])).valueOrNull!;
        final again = (await events.replaceNight(soundDay, [
          sound('e000', clip: 'a.m4a'),
        ])).valueOrNull!;

        expect(first.single.id, 'e003');
        expect(again.single.id, 'e004');
        expect(await night(), again);
        expect(a.existsSync(), isTrue);
        final due = (await events.backupsDue()).valueOrNull!;
        expect(due.map((e) => (e.id, e.clipDeleted)), [
          ('e000', true),
          ('e002', true),
          ('e003', true),
          ('e004', false),
        ]);
      });
    });

    test('settleDeletedNights deletes the sounds of every day without a '
        'phone night, leaving their files to the log', () async {
      final nights = DriftNightRepository(db);
      final phone = phoneNight();
      final day = phone.day;
      final manualDay = day.add(const Duration(days: 1));
      final deletedDay = day.add(const Duration(days: 2));
      final bareDay = day.add(const Duration(days: 3));
      await nights.save(phone);
      await nights.save(manualNight(manualDay));
      await nights.save(manualNight(deletedDay));
      await nights.delete(deletedDay);
      for (final d in [day, manualDay, deletedDay, bareDay]) {
        await events.replaceNight(d, [
          sound('e000', day: d, clip: 'a.m4a'),
          sound('e001', day: d, clip: null),
        ]);
      }
      final file = File('${folder.path}/a.m4a')..writeAsStringSync('aac');

      expect((await events.settleDeletedNights()).isOk, isTrue);

      expect(await night(), hasLength(2));
      for (final d in [manualDay, deletedDay, bareDay]) {
        expect(await events.watchNight(d).first, isEmpty);
      }
      final due = (await events.backupsDue()).valueOrNull!;
      expect(due.where((e) => e.day == day).single.clipDeleted, isFalse);
      expect(
        due
            .where((e) => e.day != day)
            .map((e) => (e.id, e.clip, e.clipDeleted, e.backedUp)),
        List.filled(3, ('e000', null, true, false)),
      );
      expect(file.existsSync(), isTrue);

      // Settled already, they stay as they are.
      expect((await events.settleDeletedNights()).isOk, isTrue);
      expect((await events.backupsDue()).valueOrNull, due);
    });

    test("settleDeletedNights keeps a merged night's sounds", () async {
      final nights = DriftNightRepository(db);
      final phone = phoneNight();
      await nights.save(phone.keeping(phone, updatedAt: phone.updatedAt));
      final merged = (await nights.get(phone.day)).valueOrNull!;
      expect(merged.source, NightSource.merged);
      await events.replaceNight(phone.day, [
        sound('e000', day: phone.day, clip: 'a.m4a'),
      ]);

      expect((await events.settleDeletedNights()).isOk, isTrue);

      expect((await events.watchNight(phone.day).first).map((e) => e.id), [
        'e000',
      ]);
      expect(
        (await events.backupsDue()).valueOrNull!.single.clipDeleted,
        isFalse,
      );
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
        expect(await night(), isEmpty);
        final left = (await events.backupsDue()).valueOrNull!.single;
        expect(left.id, 'e001');
        expect(left.clip, isNull);
        expect(await db.select(db.soundEvents).get(), hasLength(1));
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

    test('keepRestored moves the files beside the logs and keeps their '
        'events backed up, on a day holding none', () async {
      final restored = [
        for (final id in ['e002', 'e005'])
          (
            event: sound(id, clip: null),
            file: (File('${folder.path}/tmp-$id')..writeAsStringSync(id)).path,
          ),
      ];
      expect((await events.holdsDay(soundDay)).valueOrNull, isFalse);
      expect((await events.keepRestored(soundDay, restored)).valueOrNull, true);

      final kept = await night();
      expect([for (final e in kept) e.id], ['e002', 'e005']);
      expect(kept.every((e) => e.backedUp && e.playable), isTrue);
      expect(
        File('${folder.path}/${kept.first.clip}').readAsStringSync(),
        'e002',
      );
      expect(File(restored.first.file).existsSync(), isFalse);
      expect((await events.backupsDue()).valueOrNull, isEmpty);
      expect((await events.holdsDay(soundDay)).valueOrNull, isTrue);
    });

    test('keepRestored keeps nothing on a day that holds events, and '
        'deletes the downloads', () async {
      await events.replaceNight(soundDay, [sound('e000')]);
      final file = File('${folder.path}/tmp')..writeAsStringSync('aac');
      final kept = await events.keepRestored(soundDay, [
        (event: sound('e000', clip: null), file: file.path),
      ]);
      expect(kept.valueOrNull, isFalse);
      expect(file.existsSync(), isFalse);
      expect((await night()).single.clip, 'clip.m4a');
    });

    test('forgetBackups makes every kept clip due for upload and drops what '
        'was due for removal', () async {
      await events.replaceNight(soundDay, [
        sound('e000', backedUp: true),
        sound('e001', clip: null, clipDeleted: true, backedUp: true),
      ]);
      final other = DateTime.utc(2026, 12, 7);
      await events.replaceNight(other, [
        sound('e000', day: other, backedUp: true),
      ]);
      await events.deleteNight(other);
      expect((await events.backupsDue()).valueOrNull, hasLength(2));

      expect((await events.forgetBackups()).isOk, isTrue);
      final due = (await events.backupsDue()).valueOrNull!;
      expect([for (final e in due) (e.day, e.id)], [(soundDay, 'e000')]);
      expect(due.single.backedUp, isFalse);
      expect((await events.holdsDay(other)).valueOrNull, isFalse);
      expect(
        [for (final e in await night()) (e.id, e.clipDeleted, e.backedUp)],
        [('e000', false, false), ('e001', false, false)],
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
    late Directory temporary;
    String? uid;

    setUp(() async {
      firestore = FakeFirebaseFirestore();
      files = _FakeFiles();
      temporary = await Directory.systemTemp.createTemp('restore');
      uid = 'u1';
    });

    tearDown(() => temporary.delete(recursive: true));

    FirebaseClipBackupRepository backup() => FirebaseClipBackupRepository(
      firestore,
      files,
      uid: () => uid,
      temporary: () async => temporary.path,
    );

    test('with nobody signed in there is no backup', () async {
      expect(backup().user, 'u1');
      uid = null;
      expect(backup().user, isNull);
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

    test('the event carries its model and label, and comes back with '
        'them', () async {
      final clip = SoundEvent(
        day: soundDay,
        id: 'e005',
        at: DateTime.utc(2026, 12, 6, 1),
        length: const Duration(seconds: 3),
        kind: SoundKind.snoring,
        peak: -30,
        model: 'apple-sound-v1',
        label: SoundKind.speech,
      );
      await backup().upload(clip, '/clips/a.m4a');
      final doc = await firestore
          .doc('users/u1/nights/2026-12-06/sounds/e005')
          .get();
      expect(doc.data()?['model'], 'apple-sound-v1');
      expect(doc.data()?['label'], 'speech');
      final restored = (await backup().restore(soundDay)).valueOrNull!;
      expect(restored.single.event.model, 'apple-sound-v1');
      expect(restored.single.event.label, SoundKind.speech);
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

    test("removing leaves another night's clip that took the id "
        'alone', () async {
      // The day's night of another phone, whose clips are numbered from
      // e000 too.
      final theirs = sound('e000');
      await backup().upload(theirs, '/clips/a.m4a');
      final replaced = SoundEvent(
        day: soundDay,
        id: 'e000',
        at: theirs.at.subtract(const Duration(hours: 2)),
        length: const Duration(seconds: 3),
        kind: SoundKind.snoring,
        peak: -30,
      );
      expect((await backup().remove(replaced)).isOk, isTrue);
      expect(files.deletes, isEmpty);
      final doc = await firestore
          .doc('users/u1/nights/2026-12-06/sounds/e000')
          .get();
      expect(doc.data()?['deleted'], isFalse);
    });

    test('a write that never ends, as offline, fails once '
        'cancelled', () async {
      final offline = _MockFirestore();
      final document = _MockDocument();
      when(() => offline.doc(any())).thenReturn(document);
      when(() => document.set(any()))
          .thenAnswer((_) => Completer<void>().future);
      final snapshot = _MockSnapshot();
      when(snapshot.data).thenReturn(null);
      when(() => document.get()).thenAnswer((_) async => snapshot);
      final clips = FirebaseClipBackupRepository(
        offline,
        files,
        uid: () => uid,
        temporary: () async => temporary.path,
      );
      for (final write in [
        () => clips.upload(sound('e000'), '/clips/a.m4a'),
        () => clips.remove(sound('e000')),
      ]) {
        final result = write();
        await pumpEventQueue();
        clips.cancel();
        expect(
          (await result.timeout(const Duration(seconds: 5))).isOk,
          isFalse,
        );
      }
      expect(files.cancelled, 2);
      verify(() => document.set(any())).called(2);

      // Cut while the file is still being deleted, the event is not written.
      files.deleting = Completer();
      final removal = clips.remove(sound('e000'));
      await pumpEventQueue();
      clips.cancel();
      expect((await removal.timeout(const Duration(seconds: 5))).isOk, isFalse);
      files.deleting!.complete();
      await pumpEventQueue();
      verifyNever(() => document.set(any()));

      // Nor cut while the event is still being read, the file deleted.
      when(() => document.get())
          .thenAnswer((_) => Completer<_MockSnapshot>().future);
      files.deletes.clear();
      final reading = clips.remove(sound('e000'));
      await pumpEventQueue();
      clips.cancel();
      expect((await reading.timeout(const Duration(seconds: 5))).isOk, isFalse);
      expect(files.deletes, isEmpty);
    });

    test('StorageClipFiles uploads a clip until cancelled', () async {
      final storage = _MockStorage();
      final reference = _MockReference();
      var task = FakeUploadTask();
      when(() => storage.ref(any())).thenReturn(reference);
      when(() => reference.putFile(any(), any())).thenAnswer((_) => task);
      final clips = StorageClipFiles(storage);
      final sent = clips.upload('users/u1/clips/2026-12-06/e000', '/a.m4a');
      task.finish();
      await sent;
      verify(() => storage.ref('users/u1/clips/2026-12-06/e000'));

      task = FakeUploadTask();
      final cut = clips.upload('users/u1/clips/2026-12-06/e001', '/b.m4a');
      clips.cancelUpload();
      await expectLater(cut, throwsA(isA<UnknownFailure>()));
      expect(task.cancelled, isTrue);
    });

    test('restore downloads the kept clips of a night with their events, '
        'not the deleted ones', () async {
      final kept = sound('e001', kind: SoundKind.cough, clip: null);
      await backup().upload(kept, '/clips/a.m4a');
      await backup().upload(sound('e000'), '/clips/b.m4a');
      await backup().remove(sound('e000'));
      await firestore.doc('users/u1/nights/2026-12-06/sounds/e002').set({
        'kind': 'music',
      });

      final restored = (await backup().restore(soundDay)).valueOrNull!;
      expect(restored.single.event, kept);
      expect(
        File(restored.single.file).readAsStringSync(),
        'users/u1/clips/2026-12-06/e001',
      );

      // Of a night that began after them, none.
      final later = kept.at.add(const Duration(minutes: 1));
      expect(
        (await backup().restore(soundDay, from: later)).valueOrNull,
        isEmpty,
      );
      expect(
        (await backup().restore(soundDay, from: kept.at)).valueOrNull,
        hasLength(1),
      );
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
