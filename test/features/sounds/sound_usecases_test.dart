import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/analytics/domain/analytics.dart';
import 'package:good_night/features/capture/domain/capture_usecases.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/sounds/domain/night_sounds_lock.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../tracked_night/night_logs.dart';
import 'sound_fixtures.dart';

import '../analytics/recording_telemetry.dart';

class _MockEvents extends Mock implements SoundEventRepository {}

class _MockSettings extends Mock implements SoundSettingsRepository {}

class _MockBackup extends Mock implements ClipBackupRepository {}

class _MockPlayer extends Mock implements ClipPlayerRepository {}

class _MockBackUp extends Mock implements BackUpClips {}

class _MockDeleteNight extends Mock implements DeleteNight {}

class _MockPurgeLogs extends Mock implements PurgeDeletedNightLogs {}

final telemetry = RecordingTelemetry();

void main() {
  late _MockEvents events;
  late _MockBackup backup;
  const failure = UnknownFailure('x');

  setUpAll(() {
    registerFallbackValue(sound('e000'));
    registerFallbackValue(<SoundEvent>[]);
    registerFallbackValue(DateTime.utc(2026));
    registerFallbackValue(SoundKind.noise);
  });

  setUp(() {
    events = _MockEvents();
    backup = _MockBackup();
    when(() => events.setBackedUp(any(), any()))
        .thenAnswer((_) async => const Ok(null));
  });

  test('soundEvents names each event by its place in the log', () {
    final log = nightLog(
      events: [
        soundLine('cough', at: 90.5, seconds: 3.25, clip: 'a.m4a'),
        soundLine('whistle', at: 120),
      ],
    );
    final kept = soundEvents(soundDay, log, clips: true);
    expect(kept, [
      SoundEvent(
        day: soundDay,
        id: 'e000',
        at: DateTime.utc(2026, 12, 5, 23, 1, 30, 500),
        length: const Duration(milliseconds: 3250),
        kind: SoundKind.cough,
        peak: -30,
        confidence: .8,
        model: 'apple-sound-v1',
        clip: 'a.m4a',
      ),
      SoundEvent(
        day: soundDay,
        id: 'e001',
        at: DateTime.utc(2026, 12, 5, 23, 2),
        length: const Duration(seconds: 12),
        // A kind the app does not know is a loud noise.
        kind: SoundKind.noise,
        peak: -30,
        confidence: .8,
        model: 'apple-sound-v1',
      ),
    ]);
    expect(soundEvents(soundDay, log, clips: false).map((e) => e.clip), [
      null,
      null,
    ]);
  });

  test('WatchSoundQuestions asks about the least sure sounds', () async {
    when(() => events.watchNight(soundDay)).thenAnswer(
      (_) => Stream.value([
        sound('e000', confidence: .9),
        sound('e001', kind: SoundKind.cough, minute: 90, confidence: .65),
      ]),
    );
    expect(
      (await WatchSoundQuestions(events)(soundDay).first).map((e) => e.id),
      ['e001', 'e000'],
    );
  });

  test('LabelSound notes the answer on the event and backs it up', () async {
    final backUp = _MockBackUp();
    when(() => backUp()).thenAnswer((_) async => const Ok(null));
    when(() => events.setLabel(any(), any()))
        .thenAnswer((_) async => const Ok(null));
    final event = sound('e000', confidence: .7);
    final label = LabelSound(events, backUp, Analytics(telemetry));
    expect((await label((event: event, label: SoundKind.cough))).isOk, isTrue);
    verify(() => events.setLabel(event, SoundKind.cough)).called(1);
    verify(() => backUp()).called(1);
  });

  test('soundEvents marks only quiet noise\'s clips deleted', () {
    final log = nightLog(
      events: [
        soundLine('noise', peak: -60, clip: 'a.m4a'),
        soundLine('noise', at: 3700, peak: -50, clip: 'b.m4a'),
        soundLine('snoring', at: 3800, peak: -60, clip: 'c.m4a'),
        soundLine('speech', at: 3900, peak: -60, clip: 'd.m4a'),
        soundLine('cough', at: 4000, peak: -60, clip: 'e.m4a'),
        soundLine('noise', at: 4100, peak: -60),
      ],
    );
    final kept = soundEvents(soundDay, log, clips: true);
    expect(kept.map((e) => e.clip), [
      'a.m4a',
      'b.m4a',
      'c.m4a',
      'd.m4a',
      'e.m4a',
      null,
    ]);
    expect(kept.map((e) => e.clipDeleted), [
      true,
      false,
      false,
      false,
      false,
      false,
    ]);
    expect(
      soundEvents(soundDay, log, clips: false).any((e) => e.clipDeleted),
      isFalse,
    );
  });

  test('soundEvents ids grow past three digits in log order', () {
    final log = nightLog(
      events: [for (var i = 0; i < 1001; i++) soundLine('noise', at: i * 10)],
    );
    final ids = soundEvents(soundDay, log, clips: false).map((e) => e.id);
    expect(ids.skip(999), ['e999', 'e1000']);
  });

  group('DeleteNightAndSounds', () {
    late _MockDeleteNight deleteNight;
    late _MockBackUp backUp;
    late _MockPurgeLogs purgeLogs;
    late NightSoundsLock lock;

    setUp(() {
      lock = NightSoundsLock();
      deleteNight = _MockDeleteNight();
      backUp = _MockBackUp();
      purgeLogs = _MockPurgeLogs();
      when(() => purgeLogs()).thenAnswer((_) async => const Ok([]));
      when(() => deleteNight(any())).thenAnswer((_) async => const Ok(null));
      when(() => events.deleteNight(any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
    });

    DeleteNightAndSounds delete() =>
        DeleteNightAndSounds(deleteNight, events, backUp, purgeLogs, lock);

    test(
      'deletes the night, then its sounds, backs up, then its log',
      () async {
        expect((await delete()(soundDay)).isOk, isTrue);
        verifyInOrder([
          () => deleteNight(soundDay),
          () => events.deleteNight(soundDay),
          () => backUp(),
          () => purgeLogs(),
        ]);
      },
    );

    test('a night that stays keeps its sounds', () async {
      when(() => deleteNight(any()))
          .thenAnswer((_) async => const Err(failure));
      expect((await delete()(soundDay)).failureOrNull, failure);
      verifyNever(() => events.deleteNight(any()));
      verifyNever(() => backUp());
      verifyNever(() => purgeLogs());
    });

    test('sounds that fail to go do not fail the deleted night', () async {
      when(() => events.deleteNight(any()))
          .thenAnswer((_) async => const Err(failure));
      expect((await delete()(soundDay)).isOk, isTrue);
      verifyNever(() => backUp());
      verify(() => purgeLogs()).called(1);
    });

    test('a log that fails to go does not fail the deleted night', () async {
      when(() => purgeLogs()).thenAnswer((_) async => const Err(failure));
      expect((await delete()(soundDay)).isOk, isTrue);
    });

    test('its sounds wait for a night being kept', () async {
      final saved = Completer<void>();
      final keeping = lock.hold(() => saved.future);
      final deleting = delete()(soundDay);
      await pumpEventQueue();
      verify(() => deleteNight(soundDay)).called(1);
      verifyNever(() => events.deleteNight(any()));
      saved.complete();
      await keeping;
      expect((await deleting).isOk, isTrue);
      verify(() => events.deleteNight(soundDay)).called(1);
    });
  });

  group('KeepNightSounds', () {
    late _MockSettings settings;
    late _MockBackUp backUp;
    final log = nightLog(
      events: [
        soundLine('snoring', clip: 'a.m4a'),
        soundLine('noise', at: 4000),
      ],
    );

    setUp(() {
      settings = _MockSettings();
      backUp = _MockBackUp();
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
      when(() => events.replaceNight(any(), any())).thenAnswer(
        (call) async => Ok(call.positionalArguments[1] as List<SoundEvent>),
      );
      when(() => events.deleteClipFiles(any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => events.dropDeletedClips(any()))
          .thenAnswer((_) async => const Ok(null));
    });

    KeepNightSounds keep() => KeepNightSounds(events, settings, backUp);

    test('keeps the clips while Save clips is on, then backs up', () async {
      when(() => settings.get())
          .thenAnswer((_) async => const Ok(SoundSettings()));
      expect((await keep()((day: soundDay, log: log))).isOk, isTrue);
      verify(
        () => events.replaceNight(
          soundDay,
          soundEvents(soundDay, log, clips: true),
        ),
      ).called(1);
      verify(() => backUp()).called(1);
      verifyNever(() => events.deleteClipFiles(any()));
      verifyNever(() => events.dropDeletedClips(any()));
    });

    group('quiet noise', () {
      final quietLog = nightLog(
        events: [
          soundLine('snoring', clip: 'a.m4a'),
          soundLine('noise', at: 3700, peak: -60, clip: 'b.m4a'),
          soundLine('noise', at: 3800, clip: 'c.m4a'),
        ],
      );

      setUp(() {
        when(() => settings.get())
            .thenAnswer((_) async => const Ok(SoundSettings()));
      });

      test('keeps its event and drops its clip before backing up', () async {
        final kept = soundEvents(soundDay, quietLog, clips: true);
        expect((await keep()((day: soundDay, log: quietLog))).isOk, isTrue);
        verifyInOrder([
          () => events.replaceNight(soundDay, kept),
          () => events.dropDeletedClips([kept[1]]),
          () => backUp(),
        ]);
      });

      test('drops the clip by the id the store wrote', () async {
        // The day holds a deleted night's backups to remove, e000 to e004.
        when(() => events.replaceNight(any(), any())).thenAnswer(
          (call) async => Ok([
            for (final e in call.positionalArguments[1] as List<SoundEvent>)
              e.copyWith(id: 'e00${int.parse(e.id.substring(1)) + 5}'),
          ]),
        );
        await keep()((day: soundDay, log: quietLog));
        final dropped =
            verify(() => events.dropDeletedClips(captureAny())).captured.single
                as List<SoundEvent>;
        expect(dropped.map((e) => e.id), ['e006']);
      });

      test('a clip that could not be dropped does not fail the night, '
          'which launch settles', () async {
        when(() => events.dropDeletedClips(any()))
            .thenAnswer((_) async => const Err(failure));
        expect((await keep()((day: soundDay, log: quietLog))).isOk, isTrue);
        verify(() => backUp()).called(1);
      });
    });

    test(
      'with Save clips off notes the events and deletes the files',
      () async {
        when(() => settings.get())
            .thenAnswer((_) async => const Ok(SoundSettings(saveClips: false)));
        await keep()((day: soundDay, log: log));
        verifyInOrder([
          () => events.replaceNight(
            soundDay,
            soundEvents(soundDay, log, clips: false),
          ),
          () => events.deleteClipFiles(['a.m4a']),
        ]);
        verifyNever(() => backUp());
      },
    );

    test('unreadable settings keep the clips', () async {
      when(() => settings.get()).thenAnswer((_) async => const Err(failure));
      await keep()((day: soundDay, log: log));
      verify(
        () => events.replaceNight(
          soundDay,
          soundEvents(soundDay, log, clips: true),
        ),
      ).called(1);
    });

    test('a night without clips backs nothing up', () async {
      when(() => settings.get())
          .thenAnswer((_) async => const Ok(SoundSettings()));
      await keep()((day: soundDay, log: nightLog()));
      verifyNever(() => backUp());
    });

    test('events that cannot be written fail, files untouched', () async {
      when(() => settings.get())
          .thenAnswer((_) async => const Ok(SoundSettings(saveClips: false)));
      when(() => events.replaceNight(any(), any()))
          .thenAnswer((_) async => const Err(failure));
      expect((await keep()((day: soundDay, log: log))).failureOrNull, failure);
      verifyNever(() => events.deleteClipFiles(any()));
    });
  });

  group('BackUpClips', () {
    final kept = sound('e000');
    final deleted = sound(
      'e001',
      clip: null,
      clipDeleted: true,
      backedUp: true,
    );

    setUp(() {
      when(() => backup.user).thenReturn('u1');
      when(() => events.backupsDue())
          .thenAnswer((_) async => Ok([kept, deleted]));
      when(() => events.clipFile(kept))
          .thenAnswer((_) async => const Ok('/clips/clip.m4a'));
      when(() => backup.upload(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => backup.remove(any())).thenAnswer((_) async => const Ok(null));
    });

    test('uploads kept clips and removes deleted ones', () async {
      expect((await BackUpClips(events, backup)()).isOk, isTrue);
      verifyInOrder([
        () => backup.upload(kept, '/clips/clip.m4a'),
        () => events.setBackedUp(kept, true),
        () => backup.remove(deleted),
        () => events.setBackedUp(deleted, false),
      ]);
    });

    test('removes a deleted night\'s event not noted as backed up, then '
        'forgets it', () async {
      final night = sound('e002', clip: null, clipDeleted: true);
      when(() => events.backupsDue()).thenAnswer((_) async => Ok([night]));
      expect((await BackUpClips(events, backup)()).isOk, isTrue);
      verifyInOrder([
        () => backup.remove(night),
        () => events.setBackedUp(night, false),
      ]);
      verifyNever(() => backup.upload(any(), any()));
    });

    test('with nobody signed in, the deleted nights wait', () async {
      when(() => backup.user).thenReturn(null);
      expect((await BackUpClips(events, backup)()).isOk, isTrue);
      verifyNever(() => events.backupsDue());
      verifyNever(() => events.setBackedUp(any(), any()));
      verifyNever(() => backup.remove(any()));
    });

    test('tries every clip and fails with the first failure', () async {
      when(() => backup.upload(any(), any()))
          .thenAnswer((_) async => const Err(failure));
      expect((await BackUpClips(events, backup)()).failureOrNull, failure);
      verifyNever(() => events.setBackedUp(kept, any()));
      verify(() => backup.remove(deleted)).called(1);
    });

    test('a call during a run makes it go round once more', () async {
      final upload = Completer<Result<void>>();
      when(() => backup.upload(any(), any())).thenAnswer((_) => upload.future);
      final backUp = BackUpClips(events, backup);
      final first = backUp();
      final second = backUp();
      final third = backUp();
      upload.complete(const Ok(null));
      await Future.wait([first, second, third]);
      verify(() => events.backupsDue()).called(2);
    });

    test('stop cuts the write short and ends the run, whatever is due or '
        'was asked for meanwhile', () async {
      final upload = Completer<Result<void>>();
      when(() => backup.upload(any(), any())).thenAnswer((_) => upload.future);
      when(() => backup.cancel())
          .thenAnswer((_) => upload.complete(const Err(failure)));
      final backUp = BackUpClips(events, backup);
      final run = backUp();
      await pumpEventQueue();
      unawaited(backUp());
      await backUp.stop().timeout(const Duration(seconds: 5));
      expect((await run).isOk, isFalse);
      verifyNever(() => events.setBackedUp(any(), any()));
      verifyNever(() => backup.remove(any()));
      verify(() => events.backupsDue()).called(1);

      // The next run is whole.
      when(() => backup.upload(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      expect((await backUp()).isOk, isTrue);
      verify(() => backup.remove(deleted)).called(1);
      await backUp.stop();
      verify(() => backup.cancel()).called(1);
    });

    test("what was due to one user's backup is not removed from the "
        "next's", () async {
      when(() => backup.upload(any(), any())).thenAnswer((_) async {
        // Signed in to an account while the clip went up.
        when(() => backup.user).thenReturn('a1');
        return const Ok(null);
      });
      final backUp = BackUpClips(events, backup);
      final run = backUp();
      unawaited(backUp());
      expect((await run).isOk, isFalse);
      verifyNever(() => backup.remove(any()));
      verify(() => events.backupsDue()).called(1);
    });
  });

  group('SettleDeletedNightSounds', () {
    late _MockBackUp backUp;

    setUp(() {
      backUp = _MockBackUp();
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
    });

    test('settles the deleted nights\' sounds, then backs up', () async {
      when(() => events.settleDeletedNights())
          .thenAnswer((_) async => const Ok(null));
      expect(
        (await SettleDeletedNightSounds(
          events,
          backUp,
          NightSoundsLock(),
        )()).isOk,
        isTrue,
      );
      verifyInOrder([() => events.settleDeletedNights(), () => backUp()]);
    });

    test('waits for a night being kept', () async {
      when(() => events.settleDeletedNights())
          .thenAnswer((_) async => const Ok(null));
      final lock = NightSoundsLock();
      final saved = Completer<void>();
      final keeping = lock.hold(() => saved.future);
      final settling = SettleDeletedNightSounds(events, backUp, lock)();
      await pumpEventQueue();
      verifyNever(() => events.settleDeletedNights());
      saved.complete();
      await keeping;
      expect((await settling).isOk, isTrue);
      verify(() => events.settleDeletedNights()).called(1);
    });

    test('backs nothing up when they cannot be settled', () async {
      when(() => events.settleDeletedNights())
          .thenAnswer((_) async => const Err(failure));
      expect(
        (await SettleDeletedNightSounds(
          events,
          backUp,
          NightSoundsLock(),
        )()).failureOrNull,
        failure,
      );
      verifyNever(() => backUp());
    });
  });

  test('NightSoundsLock runs its holders in turn, past a failure', () async {
    final lock = NightSoundsLock();
    final order = <String>[];
    final first = Completer<void>();
    final failing = lock.hold(() async {
      await first.future;
      order.add('first');
      throw StateError('x');
    });
    final second = lock.hold(() async => order.add('second'));
    first.complete();
    await expectLater(failing, throwsStateError);
    await second;
    expect(order, ['first', 'second']);
  });

  group('SettleClips', () {
    late _MockBackUp backUp;

    setUp(() {
      backUp = _MockBackUp();
      when(() => events.deleteKeptQuietClips())
          .thenAnswer((_) async => const Ok(null));
      when(() => events.purgeDeletedClips())
          .thenAnswer((_) async => const Ok(null));
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
    });

    test('deletes quiet noise\'s kept clips, purges deleted clips, then '
        'backs up', () async {
      expect((await SettleClips(events, backUp)()).isOk, isTrue);
      verifyInOrder([
        () => events.deleteKeptQuietClips(),
        () => events.purgeDeletedClips(),
        () => backUp(),
      ]);
    });

    test('tries every step and fails with the first failure', () async {
      when(() => events.deleteKeptQuietClips())
          .thenAnswer((_) async => const Err(failure));
      when(() => backUp())
          .thenAnswer((_) async => const Err(UnknownFailure('y')));
      expect((await SettleClips(events, backUp)()).failureOrNull, failure);
      verify(() => events.purgeDeletedClips()).called(1);
      verify(() => backUp()).called(1);
    });
  });

  group('RestoreNightClips', () {
    final clips = [(event: sound('e000', clip: null), file: '/tmp/e000')];
    final night = phoneNight();

    setUp(() {
      expect(night.day, soundDay);
      when(() => events.holdsDay(any()))
          .thenAnswer((_) async => const Ok(false));
      when(() => backup.restore(any(), from: any(named: 'from')))
          .thenAnswer((_) async => Ok(clips));
      when(() => events.keepRestored(any(), any()))
          .thenAnswer((_) async => const Ok(true));
    });

    RestoreNightClips restore() =>
        RestoreNightClips(events, backup, NightSoundsLock());

    test('keeps the downloaded clips on a day without events', () async {
      expect((await restore()(night)).isOk, isTrue);
      verify(() => events.keepRestored(soundDay, clips)).called(1);
      // Clips from before it began are of a night it replaced.
      verify(() => backup.restore(soundDay, from: night.start)).called(1);
    });

    test('downloads nothing for a day that holds events', () async {
      when(() => events.holdsDay(any()))
          .thenAnswer((_) async => const Ok(true));
      expect((await restore()(night)).isOk, isTrue);
      verifyNever(() => backup.restore(any(), from: any(named: 'from')));
    });

    test('fails when the download does', () async {
      when(() => backup.restore(any(), from: any(named: 'from')))
          .thenAnswer((_) async => const Err(failure));
      expect((await restore()(night)).failureOrNull, failure);
      verifyNever(() => events.keepRestored(any(), any()));
    });
  });

  test('ForgetClipBackups ends the run under way, forgets the backups, then '
      'backs up', () async {
    final backUp = _MockBackUp();
    when(backUp.stop).thenAnswer((_) async {});
    when(backUp.call).thenAnswer((_) async => const Ok(null));
    when(events.forgetBackups).thenAnswer((_) async => const Ok(null));
    expect((await ForgetClipBackups(events, backUp)()).isOk, isTrue);
    verifyInOrder([backUp.stop, events.forgetBackups, backUp.call]);
  });

  group('deleting a clip', () {
    final clip = [sound('e000'), sound('e001')];

    test('DeleteClip and UndoDeleteClip mark and unmark them', () async {
      when(() => events.setClipDeleted(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      await DeleteClip(events)(clip);
      await UndoDeleteClip(events)(clip);
      verifyInOrder([
        () => events.setClipDeleted(clip, true),
        () => events.setClipDeleted(clip, false),
      ]);
    });

    test('FinishDeleteClip purges their files, then backs up', () async {
      final backUp = _MockBackUp();
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
      when(() => events.purgeDeletedClips(clip))
          .thenAnswer((_) async => const Ok(null));
      expect((await FinishDeleteClip(events, backUp)(clip)).isOk, isTrue);
      verify(() => backUp()).called(1);
    });

    test('a purge that fails backs nothing up', () async {
      final backUp = _MockBackUp();
      when(() => events.purgeDeletedClips(clip))
          .thenAnswer((_) async => const Err(failure));
      expect(
        (await FinishDeleteClip(events, backUp)(clip)).failureOrNull,
        failure,
      );
      verifyNever(() => backUp());
    });
  });

  group('LoadClip', () {
    late _MockPlayer player;
    final clip = sound('e000');

    setUp(() {
      player = _MockPlayer();
      when(() => events.clipFile(clip))
          .thenAnswer((_) async => const Ok('/clips/clip.m4a'));
    });

    test('gives the file and its waveform', () async {
      when(() => player.waveform('/clips/clip.m4a', 4))
          .thenAnswer((_) async => const Ok([.1, 1, .5, 0]));
      final loaded = (await LoadClip(events, player)((event: clip, bars: 4)))
          .valueOrNull!;
      expect(loaded.file, '/clips/clip.m4a');
      expect(loaded.waveform, [.1, 1, .5, 0]);
    });

    test('a waveform that cannot be read is empty', () async {
      when(() => player.waveform(any(), any()))
          .thenAnswer((_) async => const Err(failure));
      final loaded = (await LoadClip(events, player)((event: clip, bars: 4)))
          .valueOrNull!;
      expect(loaded.waveform, isEmpty);
    });

    test('a clip without its file fails', () async {
      when(() => events.clipFile(clip))
          .thenAnswer((_) async => const Err(NotFoundFailure()));
      expect(
        (await LoadClip(events, player)((event: clip, bars: 4))).failureOrNull,
        isA<NotFoundFailure>(),
      );
    });
  });
}
