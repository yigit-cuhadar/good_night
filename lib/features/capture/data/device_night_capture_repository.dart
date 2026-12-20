import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../../../core/database/app_database.dart';
import '../../sounds/domain/sound_event.dart';
import '../domain/capture_entities.dart';
import '../domain/night_capture_repository.dart';
import '../domain/sound_model_repository.dart';

/// Opens the share sheet with one file.
typedef ShareFile = Future<void> Function(String path);

/// `forge_night_capture` over the folder [_folder] gives, with
/// [_notification] making the words of Android's capture notification
/// when a night starts. While
/// [recover]
/// runs, the session reports finishing and [start] waits for it. That the
/// microphone was asked for, and how often it was refused since it was
/// last granted, is a row of the `settings` table, [askedKey]: the plugin
/// cannot tell whether the system still prompts, so the app counts (iOS
/// prompts once, Android until two refusals in a row).
///
/// Sound cutting is muted while any holder holds it ([setSoundsMuted]).
/// Holds last one session: a native session starts unmuted, so [start],
/// [stop], [discard] and [recover] drop them once the native call succeeds,
/// and a holder that never released does not mute the next night. A call
/// that fails keeps them, so their release still unmutes a session left
/// running.
///
/// Before [start], [stop] and [recover] it gives the plugin the sound
/// model kept then ([SoundModelRepository.kept]), so every morning pass,
/// the one at the 14-hour limit too, classifies with the newest one.
///
/// A discarded night's log is marked by an empty file beside it,
/// `<log>.discarded`, from before its session stops until its files are
/// gone: the stop completes only after the morning pass, which iOS runs
/// only in the foreground, and an app ended meanwhile would leave a log
/// that recovery keeps as a night. A marked log is in neither [logs] nor
/// what [recover] gives.
class DeviceNightCaptureRepository implements NightCaptureRepository {
  DeviceNightCaptureRepository(
    this._capture,
    this._db,
    this._soundModels, {
    required this._folder,
    required this._notification,
    required this._share,
    required this._android,
  });

  static const askedKey = 'microphone';

  /// What a discarded log's mark adds to the log's path.
  static const _discarded = '.discarded';

  final NightCapture _capture;
  final AppDatabase _db;
  final SoundModelRepository _soundModels;
  final Future<String> Function() _folder;
  final CaptureNotification Function() _notification;
  final ShareFile _share;
  final bool _android;
  Future<void>? _recovering;
  final _muters = <Object>{};

  static Failure? _mapError(Object error) => error is NightCaptureException
      ? CaptureFailure(switch (error.code) {
          NightCaptureError.alreadyRunning =>
            CaptureFailureReason.alreadyRunning,
          NightCaptureError.microphoneDenied =>
            CaptureFailureReason.microphoneDenied,
          NightCaptureError.audioUnavailable =>
            CaptureFailureReason.audioUnavailable,
        }, error.message ?? error.code.name)
      : null;

  static SoundKind _soundKind(HeardKind kind) => switch (kind) {
    HeardKind.snoring => SoundKind.snoring,
    HeardKind.cough => SoundKind.cough,
    HeardKind.speech => SoundKind.speech,
  };

  Future<Result<T>> _guard<T>(Future<T> Function() body) =>
      guard(body, mapper: _mapError);

  /// A grant made in the system settings resets the refusals too, so a
  /// later revoke is asked for again.
  @override
  Future<Result<bool>> microphoneGranted() => _guard(() async {
    final granted = await _capture.microphoneGranted();
    if (granted) {
      await _note(() async {
        if ((await _refusals() ?? 0) > 0) await _putRefusals(0);
      });
    }
    return granted;
  });

  @override
  Future<Result<bool>> requestMicrophone() => _guard(() async {
    final granted = await _capture.requestMicrophone();
    await _note(
      () async => _putRefusals(granted ? 0 : (await _refusals() ?? 0) + 1),
    );
    return granted;
  });

  /// Only the banner reads the note; the answer stands without it.
  static Future<void> _note(Future<void> Function() write) async {
    try {
      await write();
    } on Object catch (error) {
      Log.e('capture', 'Microphone answer not noted: $error');
    }
  }

  Future<void> _putRefusals(int refusals) => _db
      .into(_db.settings)
      .insertOnConflictUpdate(
        SettingsCompanion.insert(
          key: askedKey,
          value: jsonEncode({'refusals': refusals}),
        ),
      );

  @override
  Future<Result<bool>> microphoneAsked() =>
      _guard(() async => await _refusals() != null);

  @override
  Future<Result<bool>> microphoneAskable() => _guard(() async {
    final refusals = await _refusals();
    return refusals == null || (_android && refusals < 2);
  });

  /// Refusals since the microphone was last granted; null if never asked.
  Future<int?> _refusals() async {
    final row = await (_db.select(
      _db.settings,
    )..where((s) => s.key.equals(askedKey))).getSingleOrNull();
    if (row == null) return null;
    return (jsonDecode(row.value) as Map<String, dynamic>)['refusals'] as int;
  }

  @override
  Stream<RoomMoment> listen() => _capture
      .listen()
      .map(
        (moment) => RoomMoment(
          level: moment.level,
          kinds: {for (final kind in moment.kinds.keys) _soundKind(kind)},
        ),
      )
      .handleError(
        (Object error) =>
            throw _mapError(error) ?? UnknownFailure('$error', error),
      );

  @override
  Future<Result<void>> start() => _guard(() async {
    await _recovering;
    await _useSoundModel();
    await _dropHolds(
      () async => _capture.start(
        folder: await _folder(),
        notification: _notification(),
      ),
    );
  });

  @override
  Future<Result<void>> stop() => _guard(() async {
    await _useSoundModel();
    await _dropHolds(_capture.stop);
  });

  /// No sound model is given: the sounds it would classify are deleted.
  @override
  Future<Result<void>> discard() => _guard(() async {
    final status = await _capture.status();
    final path = status.logPath;
    if (!status.running || path == null) return;
    final mark = File('$path$_discarded');
    try {
      await mark.create();
    } on FileSystemException catch (error) {
      // Such as a full disk. Unmarked, the discard holds all the same
      // unless the app ends before the log is gone.
      Log.e('capture', 'Discarded log not marked: $error');
    }
    try {
      await _dropHolds(_capture.stop);
    } on Object {
      // Not stopped: the night records on, to be kept.
      if (await mark.exists()) await mark.delete();
      rethrow;
    }
    try {
      await _delete(path);
    } on FileSystemException catch (error) {
      // Still marked: the next launch's recovery deletes what is left.
      Log.e('capture', 'Discarded log not deleted: $error');
    }
  });

  /// A model that cannot be given leaves the plugin with the one it has;
  /// the events record which one classified them.
  Future<void> _useSoundModel() async {
    try {
      final model = (await _soundModels.kept()).valueOrNull;
      model == null
          ? await _capture.useBuiltInSoundModel()
          : await _capture.setSoundModel(id: model.id, path: model.path);
    } on Object catch (error) {
      Log.e('capture', 'Sound model not given: $error');
    }
  }

  /// Runs [end] and then drops the holds held before it. A hold taken
  /// while it ran stays, so its release still unmutes.
  Future<T> _dropHolds<T>(Future<T> Function() end) async {
    final held = {..._muters};
    final result = await end();
    _muters.removeAll(held);
    return result;
  }

  @override
  Future<Result<CaptureSession>> session() => _guard(() async {
    final status = await _capture.status();
    return CaptureSession(
      running: status.running,
      finishing: status.finishing || _recovering != null,
      startedAt: status.startedAt,
      logPath: status.logPath,
      epochs: status.epochs,
      lastWrite: status.lastWrite,
      sounds: status.sounds,
      paused: status.paused,
    );
  });

  @override
  Future<Result<void>> setSoundsMuted(Object holder, bool muted) =>
      _guard(() async {
        final before = Set.of(_muters);
        muted ? _muters.add(holder) : _muters.remove(holder);
        if (_muters.isNotEmpty == before.isNotEmpty) return;
        try {
          await _capture.setSoundsMuted(_muters.isNotEmpty);
        } catch (_) {
          // Not applied: the holder's retry must reach the plugin again.
          _muters
            ..clear()
            ..addAll(before);
          rethrow;
        }
      });

  @override
  Future<Result<List<String>>> soundLabels() => _guard(_capture.soundLabels);

  @override
  Future<Result<List<NightLogFile>>> logs() => _guard(() async {
    final folder = Directory(await _folder());
    if (!await folder.exists()) return const <NightLogFile>[];
    final logs = <NightLogFile>[];
    final entries = await folder.list().toList();
    final marked = _marked(entries);
    for (final entry in entries) {
      if (entry is! File ||
          !entry.path.endsWith('.jsonl') ||
          marked.contains(entry.path)) {
        continue;
      }
      final bytes = await entry.readAsBytes();
      final lines = const LineSplitter()
          .convert(utf8.decode(bytes, allowMalformed: true))
          .map(_json)
          .nonNulls
          .toList();
      logs.add(
        NightLogFile(
          path: entry.path,
          name: entry.uri.pathSegments.last,
          bytes: bytes.length,
          end: _end(lines),
          startedAt: _startedAt(lines),
          sounds: _sounds(lines),
        ),
      );
    }
    // Names carry the start time.
    return logs..sort((a, b) => b.name.compareTo(a.name));
  });

  @override
  Future<Result<Map<String, DateTime>>> logStarts() => _guard(() async {
    final folder = Directory(await _folder());
    if (!await folder.exists()) return const <String, DateTime>{};
    final starts = <String, DateTime>{};
    await for (final entry in folder.list()) {
      if (entry is! File || !entry.path.endsWith('.jsonl')) continue;
      final first = await entry
          .openRead()
          .transform(const Utf8Decoder(allowMalformed: true))
          .transform(const LineSplitter())
          .take(1)
          .toList();
      final at = _startedAt([?_json(first.firstOrNull ?? '')]);
      if (at != null) starts[entry.path] = at;
    }
    return starts;
  });

  static Map<String, Object?>? _json(String line) {
    try {
      final json = jsonDecode(line);
      return json is Map<String, Object?> ? json : null;
    } on FormatException {
      return null;
    }
  }

  static NightLogEnd _end(List<Map<String, Object?>> lines) {
    final end = lines.where((line) => line['type'] == 'end').firstOrNull;
    return switch (end?['reason']) {
      'stopped' => NightLogEnd.stopped,
      'limit' => NightLogEnd.limit,
      'interrupted' => NightLogEnd.interrupted,
      _ => NightLogEnd.open,
    };
  }

  static DateTime? _startedAt(List<Map<String, Object?>> lines) {
    final start = lines.where((line) => line['type'] == 'start').firstOrNull;
    final at = start?['startedAt'];
    return at is String ? DateTime.tryParse(at) : null;
  }

  static SoundCounts _sounds(List<Map<String, Object?>> lines) {
    final kinds = [
      for (final line in lines)
        if (line['type'] == 'event') line['kind'],
    ];
    int count(String kind) => kinds.where((k) => k == kind).length;
    return SoundCounts(
      snoring: count('snoring'),
      cough: count('cough'),
      speech: count('speech'),
      noise: count('noise'),
    );
  }

  @override
  Future<Result<List<String>>> recover() async {
    final done = Completer<void>();
    _recovering = done.future;
    try {
      return await _guard(() async {
        final left = await _deleteDiscarded();
        await _useSoundModel();
        final recovered = await _dropHolds(
          () async => _capture.recover(await _folder()),
        );
        return [
          for (final path in recovered)
            if (!left.contains(logName(path))) path,
        ];
      });
    } finally {
      _recovering = null;
      done.complete();
    }
  }

  /// Deletes the logs a discard left marked: the app ended before they
  /// were gone, or they could not be deleted. The names of those it could
  /// not delete now either, which stay marked: recovery goes on without
  /// them, and [recover] and [logs] leave them out, so nothing keeps their
  /// nights. A marked log whose session still runs was never stopped
  /// (under Android's service the engine can end between the mark and the
  /// stop): it loses its mark and records on, without its alarm, which the
  /// discard cancelled before it marked the log.
  Future<Set<String>> _deleteDiscarded() async {
    final folder = Directory(await _folder());
    if (!await folder.exists()) return const {};
    final marked = _marked(await folder.list().toList());
    if (marked.isEmpty) return const {};
    final status = await _capture.status();
    final running = status.running ? status.logPath : null;
    final left = <String>{};
    for (final log in marked) {
      try {
        running != null && logName(running) == logName(log)
            ? await File('$log$_discarded').delete()
            : await _delete(log);
      } on FileSystemException catch (error) {
        Log.e('capture', 'Discarded log left: $error');
        left.add(logName(log));
      }
    }
    return left;
  }

  /// The paths of the logs marked as discarded among the folder's
  /// [entries].
  static Set<String> _marked(List<FileSystemEntity> entries) => {
    for (final entry in entries)
      if (entry is File && entry.path.endsWith(_discarded))
        entry.path.substring(0, entry.path.length - _discarded.length),
  };

  @override
  Future<Result<NightLog>> readLog(String path) =>
      _guard(() async => NightLog.parse(await File(path).readAsString()));

  @override
  Future<Result<void>> deleteLog(String path) => _guard(() => _delete(path));

  /// The mark of a discard goes last: a log half deleted stays marked.
  Future<void> _delete(String path) async {
    final log = File(path);
    // Sound files share the log's name: `<name>-<suffix>.<ext>`.
    final stem = log.uri.pathSegments.last.replaceAll('.jsonl', '-');
    await for (final entry in log.parent.list()) {
      if (entry is File && entry.uri.pathSegments.last.startsWith(stem)) {
        await entry.delete();
      }
    }
    if (await log.exists()) await log.delete();
    final mark = File('$path$_discarded');
    if (await mark.exists()) await mark.delete();
  }

  @override
  Future<Result<void>> export(NightLogFile log) =>
      _guard(() => _share(log.path));
}
