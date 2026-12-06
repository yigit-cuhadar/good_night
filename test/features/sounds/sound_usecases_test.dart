import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:good_night/features/night/domain/night_usecases.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_repositories.dart';
import 'package:good_night/features/sounds/domain/sound_usecases.dart';
import 'package:mocktail/mocktail.dart';

import '../tracked_night/night_logs.dart';
import 'sound_fixtures.dart';

class _MockEvents extends Mock implements SoundEventRepository {}

class _MockSettings extends Mock implements SoundSettingsRepository {}

class _MockBackup extends Mock implements ClipBackupRepository {}

class _MockPlayer extends Mock implements ClipPlayerRepository {}

class _MockBackUp extends Mock implements BackUpClips {}

class _MockDeleteNight extends Mock implements DeleteNight {}

void main() {
  late _MockEvents events;
  late _MockBackup backup;
  const failure = UnknownFailure('x');

  setUpAll(() {
    registerFallbackValue(sound('e000'));
    registerFallbackValue(<SoundEvent>[]);
    registerFallbackValue(DateTime.utc(2026));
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
      ),
    ]);
    expect(soundEvents(soundDay, log, clips: false).map((e) => e.clip), [
      null,
      null,
    ]);
  });

  test('soundEvents ids grow past three digits in log order', () {
    final log = nightLog(
      events: [for (var i = 0; i < 1001; i++) soundLine('noise', at: i * 10)],
    );
    final ids = soundEvents(soundDay, log, clips: false).map((e) => e.id);
    expect(ids.skip(999), ['e999', 'e1000']);
  });

  test('DropNightClips deletes every clip file of the log', () async {
    when(() => events.deleteClipFiles(any()))
        .thenAnswer((_) async => const Ok(null));
    final log = nightLog(
      events: [
        soundLine('snoring', clip: 'a.m4a'),
        soundLine('noise', at: 4000),
        soundLine('cough', at: 5000, clip: 'b.m4a'),
      ],
    );
    expect((await DropNightClips(events)(log)).isOk, isTrue);
    verify(() => events.deleteClipFiles(['a.m4a', 'b.m4a'])).called(1);
  });

  group('DeleteNightAndSounds', () {
    late _MockDeleteNight deleteNight;
    late _MockBackUp backUp;

    setUp(() {
      deleteNight = _MockDeleteNight();
      backUp = _MockBackUp();
      when(() => deleteNight(any())).thenAnswer((_) async => const Ok(null));
      when(() => events.deleteNight(any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => backUp()).thenAnswer((_) async => const Ok(null));
    });

    DeleteNightAndSounds delete() =>
        DeleteNightAndSounds(deleteNight, events, backUp);

    test('deletes the night, then its sounds, then backs up', () async {
      expect((await delete()(soundDay)).isOk, isTrue);
      verifyInOrder([
        () => deleteNight(soundDay),
        () => events.deleteNight(soundDay),
        () => backUp(),
      ]);
    });

    test('a night that stays keeps its sounds', () async {
      when(() => deleteNight(any()))
          .thenAnswer((_) async => const Err(failure));
      expect((await delete()(soundDay)).failureOrNull, failure);
      verifyNever(() => events.deleteNight(any()));
      verifyNever(() => backUp());
    });

    test('sounds that fail to go do not fail the deleted night', () async {
      when(() => events.deleteNight(any()))
          .thenAnswer((_) async => const Err(failure));
      expect((await delete()(soundDay)).isOk, isTrue);
      verifyNever(() => backUp());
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
      when(() => events.replaceNight(any(), any()))
          .thenAnswer((_) async => const Ok(null));
      when(() => events.deleteClipFiles(any()))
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
      when(() => backup.enabled()).thenAnswer((_) async => const Ok(true));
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

    test('does nothing while backup is off', () async {
      when(() => backup.enabled()).thenAnswer((_) async => const Ok(false));
      expect((await BackUpClips(events, backup)()).isOk, isTrue);
      verifyNever(() => events.backupsDue());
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
  });

  test('SettleClips purges deleted clips, then backs up', () async {
    final backUp = _MockBackUp();
    when(() => events.purgeDeletedClips())
        .thenAnswer((_) async => const Ok(null));
    when(() => backUp()).thenAnswer((_) async => const Ok(null));
    expect((await SettleClips(events, backUp)()).isOk, isTrue);
    verifyInOrder([() => events.purgeDeletedClips(), () => backUp()]);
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
