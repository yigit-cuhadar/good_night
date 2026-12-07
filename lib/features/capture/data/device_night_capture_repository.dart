import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';
import 'package:forge_sleep/forge_sleep.dart';

import '../domain/capture_entities.dart';
import '../domain/night_capture_repository.dart';

/// Opens the share sheet with one file.
typedef ShareFile = Future<void> Function(String path);

/// `forge_night_capture` over the folder [_folder] gives. While [recover]
/// runs, the session reports finishing and [start] waits for it.
///
/// Sound cutting is muted while any holder holds it ([setSoundsMuted]).
/// Holds last one session: a native session starts unmuted, so [start],
/// [stop] and [recover] drop them once the native call succeeds, and a
/// holder that never released does not mute the next night. A call that
/// fails keeps them, so their release still unmutes a session left running.
class DeviceNightCaptureRepository implements NightCaptureRepository {
  DeviceNightCaptureRepository(
    this._capture, {
    required this._folder,
    required this._share,
  });

  final NightCapture _capture;
  final Future<String> Function() _folder;
  final ShareFile _share;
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

  Future<Result<T>> _guard<T>(Future<T> Function() body) =>
      guard(body, mapper: _mapError);

  @override
  Future<Result<bool>> microphoneGranted() =>
      _guard(_capture.microphoneGranted);

  @override
  Future<Result<bool>> requestMicrophone() =>
      _guard(_capture.requestMicrophone);

  @override
  Future<Result<void>> start() => _guard(() async {
    await _recovering;
    await _dropHolds(() async => _capture.start(folder: await _folder()));
  });

  @override
  Future<Result<void>> stop() => _guard(() => _dropHolds(_capture.stop));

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
    await for (final entry in folder.list()) {
      if (entry is! File || !entry.path.endsWith('.jsonl')) continue;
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
      return await _guard(
        () => _dropHolds(() async => _capture.recover(await _folder())),
      );
    } finally {
      _recovering = null;
      done.complete();
    }
  }

  @override
  Future<Result<NightLog>> readLog(String path) =>
      _guard(() async => NightLog.parse(await File(path).readAsString()));

  @override
  Future<Result<void>> deleteLog(String path) => _guard(() async {
    final log = File(path);
    // Sound files share the log's name: `<name>-<suffix>.<ext>`.
    final stem = log.uri.pathSegments.last.replaceAll('.jsonl', '-');
    await for (final entry in log.parent.list()) {
      if (entry is File && entry.uri.pathSegments.last.startsWith(stem)) {
        await entry.delete();
      }
    }
    if (await log.exists()) await log.delete();
  });

  @override
  Future<Result<void>> export(NightLogFile log) =>
      _guard(() => _share(log.path));
}
