import 'dart:convert';
import 'dart:io';

import 'package:forge_core/forge_core.dart';
import 'package:forge_night_capture/forge_night_capture.dart';

import '../domain/capture_entities.dart';
import '../domain/night_capture_repository.dart';

/// Opens the share sheet with one file.
typedef ShareFile = Future<void> Function(String path);

/// `forge_night_capture` over the folder [_folder] gives.
class DeviceNightCaptureRepository implements NightCaptureRepository {
  DeviceNightCaptureRepository(
    this._capture, {
    required this._folder,
    required this._share,
  });

  final NightCapture _capture;
  final Future<String> Function() _folder;
  final ShareFile _share;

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
  Future<Result<void>> start() =>
      _guard(() async => _capture.start(folder: await _folder()));

  @override
  Future<Result<void>> stop() => _guard(_capture.stop);

  @override
  Future<Result<CaptureSession>> session() => _guard(() async {
    final status = await _capture.status();
    return CaptureSession(
      running: status.running,
      startedAt: status.startedAt,
      epochs: status.epochs,
      lastWrite: status.lastWrite,
      events: status.events,
      clips: status.clips,
      paused: status.paused,
    );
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
      logs.add(
        NightLogFile(
          path: entry.path,
          name: entry.uri.pathSegments.last,
          bytes: bytes.length,
          end: _end(utf8.decode(bytes, allowMalformed: true)),
        ),
      );
    }
    // Names carry the start time.
    return logs..sort((a, b) => b.name.compareTo(a.name));
  });

  /// The `end` line is always the last whole one.
  static NightLogEnd _end(String text) {
    final lines = const LineSplitter().convert(text);
    for (final line in lines.reversed) {
      if (line.trim().isEmpty) continue;
      try {
        final json = jsonDecode(line);
        if (json is! Map || json['type'] != 'end') return NightLogEnd.open;
        return switch (json['reason']) {
          'stopped' => NightLogEnd.stopped,
          'limit' => NightLogEnd.limit,
          'interrupted' => NightLogEnd.interrupted,
          _ => NightLogEnd.open,
        };
      } on FormatException {
        return NightLogEnd.open;
      }
    }
    return NightLogEnd.open;
  }

  @override
  Future<Result<List<String>>> recover() =>
      _guard(() async => _capture.recover(await _folder()));

  @override
  Future<Result<void>> export(NightLogFile log) =>
      _guard(() => _share(log.path));
}
