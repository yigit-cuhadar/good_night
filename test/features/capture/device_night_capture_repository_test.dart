import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_core/forge_core.dart';
import 'package:drift/native.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:good_night/core/database/app_database.dart';
import 'package:good_night/features/capture/data/device_night_capture_repository.dart';
import 'package:good_night/features/capture/domain/capture_entities.dart';
import 'package:good_night/features/capture/domain/sound_model_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockNightCapture extends Mock implements NightCapture {}

class _MockSoundModels extends Mock implements SoundModelRepository {}

const notification = CaptureNotification(
  channelName: 'Night',
  title: 'T',
  androidIcon: 'i',
);

void main() {
  setUpAll(() => registerFallbackValue(notification));

  late _MockNightCapture capture;
  late _MockSoundModels soundModels;
  late Directory folder;
  late List<String> shared;
  late Object? shareError;
  late DeviceNightCaptureRepository repository;
  late AppDatabase db;

  DeviceNightCaptureRepository on({required bool android}) =>
      DeviceNightCaptureRepository(
        capture,
        db,
        soundModels,
        folder: () async => folder.path,
        notification: () => notification,
        share: (path) async {
          if (shareError != null) throw shareError!;
          shared.add(path);
        },
        android: android,
      );

  setUp(() async {
    capture = _MockNightCapture();
    soundModels = _MockSoundModels();
    when(() => soundModels.kept()).thenAnswer((_) async => const Ok(null));
    when(() => capture.useBuiltInSoundModel()).thenAnswer((_) async {});
    db = AppDatabase(NativeDatabase.memory());
    folder = await Directory.systemTemp.createTemp('capture_repo_test');
    shared = [];
    shareError = null;
    repository = on(android: false);
  });

  tearDown(() async {
    await db.close();
    await folder.delete(recursive: true);
  });

  /// The plugin's status while a night records into [log].
  CaptureStatus running([String log = 'night-2.jsonl']) =>
      CaptureStatus(running: true, logPath: '${folder.path}/$log');

  List<String> files() =>
      folder.listSync().map((e) => e.uri.pathSegments.last).toList()..sort();

  test('asking for the microphone is remembered, granted or not', () async {
    when(() => capture.requestMicrophone()).thenAnswer((_) async => false);
    expect((await repository.microphoneAsked()).valueOrNull, isFalse);
    expect((await repository.requestMicrophone()).valueOrNull, isFalse);
    expect((await repository.microphoneAsked()).valueOrNull, isTrue);
    when(() => capture.requestMicrophone()).thenAnswer((_) async => true);
    expect((await repository.requestMicrophone()).valueOrNull, isTrue);
    expect((await repository.microphoneAsked()).valueOrNull, isTrue);
  });

  group('the system still prompts', () {
    void answer(bool granted) =>
        when(() => capture.requestMicrophone())
            .thenAnswer((_) async => granted);

    Future<bool?> askable() async =>
        (await repository.microphoneAskable()).valueOrNull;

    test('on iOS until the first answer', () async {
      expect(await askable(), isTrue);
      answer(false);
      await repository.requestMicrophone();
      expect(await askable(), isFalse);
    });

    test('on Android until two refusals since it was granted', () async {
      repository = on(android: true);
      answer(false);
      await repository.requestMicrophone();
      expect(await askable(), isTrue);
      answer(true);
      await repository.requestMicrophone();
      answer(false);
      await repository.requestMicrophone();
      expect(await askable(), isTrue);
      await repository.requestMicrophone();
      expect(await askable(), isFalse);
    });

    test('a grant in the system settings starts the count again', () async {
      repository = on(android: true);
      answer(false);
      await repository.requestMicrophone();
      await repository.requestMicrophone();
      expect(await askable(), isFalse);
      when(() => capture.microphoneGranted()).thenAnswer((_) async => true);
      expect((await repository.microphoneGranted()).valueOrNull, isTrue);
      expect(await askable(), isTrue);
      expect((await repository.microphoneAsked()).valueOrNull, isTrue);
    });

    test('a refusal still counts while it is not granted', () async {
      answer(false);
      await repository.requestMicrophone();
      when(() => capture.microphoneGranted()).thenAnswer((_) async => false);
      await repository.microphoneGranted();
      expect(await askable(), isFalse);
    });

    test('a note not written leaves the answer', () async {
      await db.customStatement('DROP TABLE settings');
      answer(true);
      expect((await repository.requestMicrophone()).valueOrNull, isTrue);
    });
  });

  group('start', () {
    test('starts in the folder', () async {
      when(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      ).thenAnswer((_) async => '${folder.path}/night-1.jsonl');
      expect((await repository.start()).isOk, isTrue);
      verify(
        () => capture.start(folder: folder.path, notification: notification),
      ).called(1);
    });

    const reasons = {
      NightCaptureError.alreadyRunning: CaptureFailureReason.alreadyRunning,
      NightCaptureError.microphoneDenied: CaptureFailureReason.microphoneDenied,
      NightCaptureError.audioUnavailable: CaptureFailureReason.audioUnavailable,
    };
    for (final MapEntry(key: code, value: reason) in reasons.entries) {
      test('${code.name} is a CaptureFailure', () async {
        when(
          () => capture.start(
            folder: any(named: 'folder'),
            notification: any(named: 'notification'),
          ),
        ).thenThrow(NightCaptureException(code, 'why'));
        final failure = (await repository.start()).failureOrNull;
        expect(
          failure,
          isA<CaptureFailure>()
              .having((f) => f.reason, 'reason', reason)
              .having((f) => f.message, 'message', 'why'),
        );
      });
    }

    test('anything else is an UnknownFailure', () async {
      when(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      ).thenThrow(StateError('boom'));
      expect((await repository.start()).failureOrNull, isA<UnknownFailure>());
    });
  });

  test('sound cutting stays muted while any holder holds it', () async {
    when(() => capture.setSoundsMuted(any())).thenAnswer((_) async {});
    const alarm = #alarm;
    const clip = #clip;
    await repository.setSoundsMuted(alarm, true);
    await repository.setSoundsMuted(clip, true);
    // The clip ends while the alarm still rings: still muted.
    await repository.setSoundsMuted(clip, false);
    verify(() => capture.setSoundsMuted(true)).called(1);
    verifyNever(() => capture.setSoundsMuted(false));
    await repository.setSoundsMuted(alarm, false);
    verify(() => capture.setSoundsMuted(false)).called(1);
    // A release without a hold changes nothing.
    await repository.setSoundsMuted(clip, false);
    verifyNoMoreInteractions(capture);
  });

  test('a mute or unmute that fails is tried again on the next call', () async {
    const alarm = #alarm;
    when(() => capture.setSoundsMuted(any())).thenThrow(StateError('busy'));
    expect((await repository.setSoundsMuted(alarm, true)).isOk, isFalse);
    when(() => capture.setSoundsMuted(any())).thenAnswer((_) async {});
    expect((await repository.setSoundsMuted(alarm, true)).isOk, isTrue);
    verify(() => capture.setSoundsMuted(true)).called(2);

    when(() => capture.setSoundsMuted(any())).thenThrow(StateError('busy'));
    expect((await repository.setSoundsMuted(alarm, false)).isOk, isFalse);
    when(() => capture.setSoundsMuted(any())).thenAnswer((_) async {});
    expect((await repository.setSoundsMuted(alarm, false)).isOk, isTrue);
    verify(() => capture.setSoundsMuted(false)).called(2);
  });

  group('a hold left behind does not carry into the next session', () {
    const clip = #clip;
    const alarm = #alarm;

    setUp(() {
      when(() => capture.setSoundsMuted(any())).thenAnswer((_) async {});
      when(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      ).thenAnswer((_) async => '${folder.path}/night-2.jsonl');
      when(() => capture.stop()).thenAnswer((_) async {});
      when(() => capture.recover(any())).thenAnswer((_) async => const []);
      when(() => capture.status()).thenAnswer((_) async => running());
    });

    final ends =
        <String, Future<Object> Function(DeviceNightCaptureRepository)>{
          'start': (r) => r.start(),
          'stop': (r) => r.stop(),
          'discard': (r) => r.discard(),
          'recover': (r) => r.recover(),
        };
    for (final MapEntry(key: name, value: end) in ends.entries) {
      test(name, () async {
        // The clip never releases its hold.
        await repository.setSoundsMuted(clip, true);
        await end(repository);
        // The next hold mutes again, and its release unmutes.
        await repository.setSoundsMuted(alarm, true);
        await repository.setSoundsMuted(alarm, false);
        verify(() => capture.setSoundsMuted(true)).called(2);
        verify(() => capture.setSoundsMuted(false)).called(1);
        // The stale release changes nothing.
        await repository.setSoundsMuted(clip, false);
        verifyNever(() => capture.setSoundsMuted(any()));
      });
    }
  });

  test('a hold taken while a night starts outlives the start', () async {
    const alarm = #alarm;
    final started = Completer<String>();
    when(() => capture.setSoundsMuted(any())).thenAnswer((_) async {});
    when(
      () => capture.start(
        folder: any(named: 'folder'),
        notification: any(named: 'notification'),
      ),
    ).thenAnswer((_) => started.future);
    final start = repository.start();
    await pumpEventQueue();
    await repository.setSoundsMuted(alarm, true);
    started.complete('${folder.path}/night-3.jsonl');
    expect((await start).isOk, isTrue);
    await repository.setSoundsMuted(alarm, false);
    verify(() => capture.setSoundsMuted(true)).called(1);
    verify(() => capture.setSoundsMuted(false)).called(1);
  });

  group('a hold stays when the call that would drop it fails', () {
    const clip = #clip;

    setUp(() {
      when(() => capture.setSoundsMuted(any())).thenAnswer((_) async {});
      when(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      ).thenThrow(
        const NightCaptureException(NightCaptureError.alreadyRunning),
      );
      when(() => capture.stop()).thenThrow(StateError('boom'));
      when(() => capture.recover(any())).thenThrow(StateError('boom'));
      when(() => capture.status()).thenAnswer((_) async => running());
    });

    final ends =
        <
          String,
          Future<Result<Object?>> Function(DeviceNightCaptureRepository)
        >{
          'start': (r) => r.start(),
          'stop': (r) => r.stop(),
          'discard': (r) => r.discard(),
          'recover': (r) => r.recover(),
        };
    for (final MapEntry(key: name, value: end) in ends.entries) {
      test(name, () async {
        await repository.setSoundsMuted(clip, true);
        expect((await end(repository)).isOk, isFalse);
        // The session left running unmutes when the clip lets go.
        await repository.setSoundsMuted(clip, false);
        verify(() => capture.setSoundsMuted(true)).called(1);
        verify(() => capture.setSoundsMuted(false)).called(1);
      });
    }
  });

  test('the session maps the plugin status', () async {
    final at = DateTime(2026, 12, 5, 23);
    when(() => capture.status()).thenAnswer(
      (_) async => CaptureStatus(
        running: true,
        finishing: true,
        startedAt: at,
        logPath: '/n/a.jsonl',
        epochs: 4,
        lastWrite: at,
        sounds: 3,
        paused: true,
      ),
    );
    expect(
      (await repository.session()).valueOrNull,
      CaptureSession(
        running: true,
        finishing: true,
        startedAt: at,
        logPath: '/n/a.jsonl',
        epochs: 4,
        lastWrite: at,
        sounds: 3,
        paused: true,
      ),
    );
  });

  group('every night end gives the plugin the kept sound model', () {
    const model = SoundModel(id: 'gn-2', path: '/c/gn-2.mlmodel');

    setUp(() {
      when(
        () => capture.setSoundModel(
          id: any(named: 'id'),
          path: any(named: 'path'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      ).thenAnswer((_) async => '${folder.path}/night-2.jsonl');
      when(() => capture.stop()).thenAnswer((_) async {});
      when(() => capture.recover(any())).thenAnswer((_) async => const []);
    });

    final calls =
        <String, Future<Object> Function(DeviceNightCaptureRepository)>{
          'start': (r) => r.start(),
          'stop': (r) => r.stop(),
          'recover': (r) => r.recover(),
        };
    for (final MapEntry(key: name, value: call) in calls.entries) {
      test('$name: the downloaded one, before the plugin call', () async {
        when(() => soundModels.kept()).thenAnswer((_) async => const Ok(model));
        await call(repository);
        verifyInOrder([
          () => capture.setSoundModel(id: 'gn-2', path: '/c/gn-2.mlmodel'),
          () => switch (name) {
            'start' => capture.start(
              folder: folder.path,
              notification: notification,
            ),
            'stop' => capture.stop(),
            _ => capture.recover(folder.path),
          },
        ]);
      });

      test('$name: the built-in one without a download', () async {
        await call(repository);
        verify(() => capture.useBuiltInSoundModel()).called(1);
      });

      test('$name: goes on when the model cannot be given', () async {
        when(() => soundModels.kept())
            .thenAnswer((_) async => const Err(UnknownFailure()));
        when(() => capture.useBuiltInSoundModel()).thenThrow(StateError('x'));
        expect(((await call(repository)) as Result).isOk, isTrue);
      });
    }
  });

  test('recover runs in the folder', () async {
    when(() => capture.recover(any())).thenAnswer((_) async => ['a']);
    expect((await repository.recover()).valueOrNull, ['a']);
    verify(() => capture.recover(folder.path)).called(1);
  });

  group('while recover runs', () {
    late Completer<List<String>> recovering;

    setUp(() {
      recovering = Completer();
      when(() => capture.recover(any())).thenAnswer((_) => recovering.future);
      when(() => capture.status())
          .thenAnswer((_) async => const CaptureStatus(running: false));
      when(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      ).thenAnswer((_) async => '${folder.path}/night-1.jsonl');
    });

    test('the session is finishing', () async {
      final recovered = repository.recover();
      expect((await repository.session()).valueOrNull!.finishing, isTrue);
      recovering.complete([]);
      await recovered;
      expect((await repository.session()).valueOrNull!.finishing, isFalse);
    });

    test('start waits for it', () async {
      final recovered = repository.recover();
      var started = false;
      final start = repository.start().then((_) => started = true);
      await pumpEventQueue();
      expect(started, isFalse);
      verifyNever(
        () => capture.start(
          folder: any(named: 'folder'),
          notification: any(named: 'notification'),
        ),
      );
      recovering.complete([]);
      await recovered;
      await start;
      verify(
        () => capture.start(folder: folder.path, notification: notification),
      ).called(1);
    });

    test('a failed recovery lets start go on', () async {
      final recovered = repository.recover();
      // Once the plugin's recovery is under way, after the discarded logs
      // and the sound model.
      await untilCalled(() => capture.recover(any()));
      recovering.completeError(StateError('boom'));
      expect((await recovered).failureOrNull, isA<UnknownFailure>());
      expect((await repository.start()).isOk, isTrue);
      expect((await repository.session()).valueOrNull!.finishing, isFalse);
    });
  });

  group('a discarded night', () {
    const log = 'night-20261205-230000.jsonl';
    const mark = '$log.discarded';
    const sound = 'night-20261205-230000-s0001.m4a';
    const other = 'night-20261204-230000.jsonl';

    Future<void> write(Iterable<String> names) async {
      for (final name in names) {
        await File('${folder.path}/$name').writeAsString('x');
      }
    }

    /// Runs [body] with the files named [name] broken ([_Broken]).
    Future<T> broken<T>(String name, Future<T> Function() body) =>
        IOOverrides.runZoned(
          body,
          createFile: (path) {
            final file = Zone.root.run(() => File(path));
            return path.endsWith(name) ? _Broken(file) : file;
          },
        );

    setUp(() async {
      await write([log, sound, other]);
      when(() => capture.status()).thenAnswer((_) async => running(log));
      when(() => capture.stop()).thenAnswer((_) async {});
      when(() => capture.recover(any())).thenAnswer((_) async => const []);
    });

    test('is marked before its session stops, then deleted with its sounds '
        'and its mark', () async {
      List<String>? stopping;
      when(() => capture.stop()).thenAnswer((_) async => stopping = files());
      expect((await repository.discard()).isOk, isTrue);
      expect(stopping, [other, sound, log, mark]);
      expect(files(), [other]);
    });

    test('is nothing without a running session', () async {
      when(() => capture.status()).thenAnswer(
        (_) async =>
            CaptureStatus(running: false, logPath: '${folder.path}/$log'),
      );
      expect((await repository.discard()).isOk, isTrue);
      verifyNever(() => capture.stop());
      expect(files(), [other, sound, log]);
    });

    test('that does not stop keeps its log, unmarked', () async {
      when(() => capture.stop()).thenThrow(StateError('boom'));
      expect((await repository.discard()).failureOrNull, isA<UnknownFailure>());
      expect(files(), [other, sound, log]);
    });

    test('whose log cannot be deleted is discarded all the same, and stays '
        'marked for the next launch', () async {
      expect((await broken(log, repository.discard)).isOk, isTrue);
      expect(files(), [other, log, mark]);
    });

    test('that cannot be marked is stopped and deleted all the same', () async {
      expect((await broken(mark, repository.discard)).isOk, isTrue);
      verify(() => capture.stop()).called(1);
      expect(files(), [other]);
    });

    test('neither marked nor stopped keeps its log', () async {
      when(() => capture.stop()).thenThrow(StateError('boom'));
      expect(
        (await broken(mark, repository.discard)).failureOrNull,
        isA<UnknownFailure>(),
      );
      expect(files(), [other, sound, log]);
    });

    test('left marked is deleted by recover before the plugin ends the open '
        'logs', () async {
      await write([mark]);
      when(() => capture.status())
          .thenAnswer((_) async => const CaptureStatus(running: false));
      List<String>? recovering;
      when(() => capture.recover(any())).thenAnswer((_) async {
        recovering = files();
        return ['${folder.path}/$other'];
      });
      expect((await repository.recover()).valueOrNull, [
        '${folder.path}/$other',
      ]);
      expect(recovering, [other]);
    });

    test('that recover cannot delete stays marked, out of the recovered '
        'logs and of the logs, and recovery goes on', () async {
      await write([mark]);
      when(() => capture.status())
          .thenAnswer((_) async => const CaptureStatus(running: false));
      // The plugin ends it with the open ones.
      when(() => capture.recover(any())).thenAnswer(
        (_) async => ['${folder.path}/$log', '${folder.path}/$other'],
      );
      expect((await broken(log, repository.recover)).valueOrNull, [
        '${folder.path}/$other',
      ]);
      expect(files(), [other, log, mark]);
      expect((await repository.logs()).valueOrNull!.map((l) => l.name), [
        other,
      ]);
    });

    test('whose mark alone is left loses it at recover', () async {
      await write([mark]);
      await File('${folder.path}/$log').delete();
      await File('${folder.path}/$sound').delete();
      when(() => capture.status())
          .thenAnswer((_) async => const CaptureStatus(running: false));
      expect((await repository.recover()).isOk, isTrue);
      expect(files(), [other]);
    });

    test('whose session still runs is left by recover, unmarked', () async {
      await write([mark]);
      expect((await repository.recover()).isOk, isTrue);
      expect(files(), [other, sound, log]);
    });
  });

  group('logs', () {
    Future<void> write(String name, String text) =>
        File('${folder.path}/$name').writeAsString(text);
    String end(String reason) => '{"type":"end","i":2,"reason":"$reason"}\n';
    const start = '{"type":"start","version":1}\n';

    test('lists the logs newest first with how they ended', () async {
      await write('night-20261201-230000.jsonl', start + end('stopped'));
      await write('night-20261203-230000.jsonl', start + end('interrupted'));
      await write('night-20261202-230000.jsonl', start + end('limit'));
      await write('night-20261204-230000.jsonl', '$start{"type":"epo');
      await write('night-20261204-230000-s0001.m4a', 'audio');
      final logs = (await repository.logs()).valueOrNull!;
      expect(logs.map((log) => (log.name, log.end)), [
        ('night-20261204-230000.jsonl', NightLogEnd.open),
        ('night-20261203-230000.jsonl', NightLogEnd.interrupted),
        ('night-20261202-230000.jsonl', NightLogEnd.limit),
        ('night-20261201-230000.jsonl', NightLogEnd.stopped),
      ]);
      expect(logs.last.bytes, (start + end('stopped')).length);
    });

    test('reads the start time from the start line', () async {
      await write(
        'night-20261205-230000.jsonl',
        '{"type":"start","version":1,'
            '"startedAt":"2026-12-05T23:00:00.000+01:00"}\n',
      );
      await write('night-20261201-230000.jsonl', start);
      final logs = (await repository.logs()).valueOrNull!;
      expect(logs.first.startedAt, DateTime.utc(2026, 12, 5, 22));
      expect(logs.last.startedAt, isNull);
    });

    test('counts the event lines by kind', () async {
      String event(String kind) => '{"type":"event","kind":"$kind"}\n';
      await write(
        'night-20261201-230000.jsonl',
        start +
            event('snoring') +
            event('noise') +
            event('snoring') +
            event('speech') +
            event('noise') +
            event('noise') +
            end('stopped'),
      );
      final log = (await repository.logs()).valueOrNull!.single;
      expect(
        log.sounds,
        const SoundCounts(snoring: 2, cough: 0, speech: 1, noise: 3),
      );
      expect(log.end, NightLogEnd.stopped);
    });

    test('logStarts reads the start line alone', () async {
      final at =
          '{"type":"start","version":1,'
          '"startedAt":"2026-12-05T23:00:00.000+01:00"}\n';
      final whole = '${folder.path}/night-20261205-230000.jsonl';
      await write('night-20261205-230000.jsonl', '$at${end('stopped')}');
      // Only its first line can be read.
      await File('${folder.path}/night-20261206-230000.jsonl')
          .writeAsBytes([...at.codeUnits, 0xff, 0xfe, 0x00]);
      await write('night-20261201-230000.jsonl', start);
      await write('night-20261202-230000.jsonl', '');
      // Its start line is second, so it is never read.
      await write(
        'night-20261203-230000.jsonl',
        '{"type":"event","kind":"noise"}\n$at',
      );
      await write('night-20261205-230000-s0001.m4a', 'audio');
      expect((await repository.logStarts()).valueOrNull, {
        whole: DateTime.utc(2026, 12, 5, 22),
        '${folder.path}/night-20261206-230000.jsonl': DateTime.utc(
          2026,
          12,
          5,
          22,
        ),
      });
    });

    test('no folder yet is no logs', () async {
      await folder.delete(recursive: true);
      expect((await repository.logs()).valueOrNull, isEmpty);
      expect((await repository.logStarts()).valueOrNull, isEmpty);
      await folder.create();
    });
  });

  group('export', () {
    const log = NightLogFile(
      path: '/n/a.jsonl',
      name: 'a.jsonl',
      bytes: 1,
      end: NightLogEnd.stopped,
    );

    test('shares the log file alone', () async {
      expect((await repository.export(log)).isOk, isTrue);
      expect(shared, ['/n/a.jsonl']);
    });

    test('a share sheet failure is a failure', () async {
      shareError = StateError('no sheet');
      expect((await repository.export(log)).failureOrNull, isA<Failure>());
    });
  });

  group('night log files', () {
    const start =
        '{"type":"start","version":1,"startedAt":"2026-12-05T23:00:00.000+00:00",'
        '"epochSeconds":30,"platform":"ios","device":"x","battery":null,'
        '"charging":null}';

    test('reads a log', () async {
      final path = '${folder.path}/night-20261205-230000.jsonl';
      await File(path).writeAsString('$start\n');
      final log = (await repository.readLog(path)).valueOrNull!;
      expect(log.startedAt, DateTime.utc(2026, 12, 5, 23));
    });

    test('a malformed log is a failure', () async {
      final path = '${folder.path}/night-20261205-230000.jsonl';
      await File(path).writeAsString('{"type":"epoch"}\n{}\n');
      expect((await repository.readLog(path)).isOk, isFalse);
    });

    test('deleting a log deletes its sound files and its discard mark, and '
        'nothing else', () async {
      final path = '${folder.path}/night-20261205-230000.jsonl';
      for (final name in [
        'night-20261205-230000.jsonl',
        'night-20261205-230000.jsonl.discarded',
        'night-20261205-230000-e001.m4a',
        'night-20261205-230000-s002.caf',
        'night-20261206-230000.jsonl',
      ]) {
        await File('${folder.path}/$name').writeAsString('x');
      }
      expect((await repository.deleteLog(path)).isOk, isTrue);
      expect(files(), ['night-20261206-230000.jsonl']);
    });
  });
}

/// A file that can be neither created nor deleted.
class _Broken implements File {
  _Broken(this._file);

  final File _file;

  @override
  Uri get uri => _file.uri;

  @override
  Directory get parent => _file.parent;

  @override
  Future<bool> exists() => _file.exists();

  @override
  Future<File> create({bool recursive = false, bool exclusive = false}) =>
      throw const FileSystemException('full');

  @override
  Future<FileSystemEntity> delete({bool recursive = false}) =>
      throw const FileSystemException('busy');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
