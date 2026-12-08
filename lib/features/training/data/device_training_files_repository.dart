import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:archive/archive_io.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_device/forge_device.dart';

import '../domain/training_entities.dart';
import '../domain/training_repositories.dart';

/// [TrainingFilesRepository] in `<folder>/<yyyy-mm-dd>/`: `log.jsonl`,
/// `segments.zip` (the segments stored, not compressed: they are AAC) and
/// `night.json.gz`. The folder is left out of the device's own backup
/// (iOS through [BackupExclusion], Android through
/// `data_extraction_rules.xml`).
class DeviceTrainingFilesRepository implements TrainingFilesRepository {
  DeviceTrainingFilesRepository(this._backup, {required this._folder});

  final BackupExclusion _backup;
  final Future<String> Function() _folder;
  bool _excluded = false;

  static const _log = 'log.jsonl';
  static const _segments = 'segments.zip';
  static const _manifest = 'night.json.gz';

  @override
  Future<Result<void>> take(DateTime day, String logPath) => guard(() async {
    final dir = await _dayDir(day, create: true);
    final log = File(logPath);
    final files = segmentFiles(await log.readAsString());
    final zip = '${dir.path}/$_segments';
    // Off the UI isolate: a night's segments are some 25 MB.
    await Isolate.run(_packer(log.parent.path, files, zip));
    await log.copy('${dir.path}/$_log');
  });

  @override
  Future<Result<String?>> log(DateTime day) => guard(() async {
    final file = File('${(await _dayDir(day)).path}/$_log');
    return file.existsSync() ? file.readAsString() : null;
  });

  @override
  Future<Result<String?>> segments(DateTime day) => guard(() async {
    final file = File('${(await _dayDir(day)).path}/$_segments');
    return file.existsSync() ? file.path : null;
  });

  @override
  Future<Result<void>> deleteSegments(DateTime day) => guard(() async {
    final file = File('${(await _dayDir(day)).path}/$_segments');
    if (file.existsSync()) await file.delete();
  });

  @override
  Future<Result<TrainingManifestFile>> writeManifest(
    DateTime day,
    Map<String, Object?> manifest,
  ) => guard(() async {
    final dir = await _dayDir(day, create: true);
    final bytes = gzip.encode(utf8.encode(jsonEncode(manifest)));
    final file = File('${dir.path}/$_manifest');
    final temp = File('${file.path}.part');
    await temp.writeAsBytes(bytes, flush: true);
    await temp.rename(file.path);
    return (file: file.path, hash: _hash(bytes));
  });

  @override
  Future<Result<TrainingManifestFile?>> manifest(DateTime day) =>
      guard(() async {
        final file = File('${(await _dayDir(day)).path}/$_manifest');
        if (!file.existsSync()) return null;
        return (file: file.path, hash: _hash(await file.readAsBytes()));
      });

  @override
  Future<Result<List<DateTime>>> days() => guard(() async {
    final root = Directory(await _folder());
    if (!root.existsSync()) return const <DateTime>[];
    return [
      await for (final entry in root.list())
        if (entry is Directory)
          ?_day(entry.uri.pathSegments.lastWhere((s) => s.isNotEmpty)),
    ];
  });

  /// The day a folder named `yyyy-mm-dd` is for; null for any other name.
  static DateTime? _day(String name) {
    final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(name);
    if (match == null) return null;
    final [year, month, day] = [
      for (var i = 1; i <= 3; i++) int.parse(match[i]!),
    ];
    return DateTime.utc(year, month, day);
  }

  @override
  Future<Result<void>> delete(DateTime day) => guard(() async {
    final dir = await _dayDir(day);
    if (dir.existsSync()) await dir.delete(recursive: true);
  });

  Future<Directory> _dayDir(DateTime day, {bool create = false}) async {
    final root = Directory(await _folder());
    if (create && !_excluded) {
      await root.create(recursive: true);
      if (await _backup.exclude(root.path) case Err(:final failure)) {
        Log.d('training', 'Not excluded from backup: ${failure.message}');
      } else {
        _excluded = true;
      }
    }
    final dir = Directory('${root.path}/${trainingDay(day)}');
    if (create) await dir.create(recursive: true);
    return dir;
  }

  /// The segment files a night log's `sound` lines name, in log order.
  static List<String> segmentFiles(String log) => [
    for (final line in const LineSplitter().convert(log)) ?_sound(line),
  ];

  static String? _sound(String line) {
    try {
      return switch (jsonDecode(line)) {
        {'type': 'sound', 'file': final String file} => file,
        _ => null,
      };
    } on FormatException {
      // A last line a kill cut short.
      return null;
    }
  }

  /// Stores the [files] of [folder] that are there in a new zip at [zip];
  /// made here, so the closure holds only what it is given.
  static Future<void> Function() _packer(
    String folder,
    List<String> files,
    String zip,
  ) => () async {
    final temp = '$zip.part';
    final encoder = ZipFileEncoder()..create(temp, level: ZipFileEncoder.store);
    for (final name in files) {
      final file = File('$folder/$name');
      if (file.existsSync()) {
        await encoder.addFile(file, name, ZipFileEncoder.store);
      }
    }
    await encoder.close();
    await File(temp).rename(zip);
  };

  static String _hash(List<int> bytes) =>
      getCrc32(bytes).toRadixString(16).padLeft(8, '0');
}
