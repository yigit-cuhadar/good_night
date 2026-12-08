import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';

import '../../night/domain/night_repository.dart';
import '../domain/backup_repositories.dart';
import 'cloud_night_map.dart';

/// [fileName] in the temporary folder, holding [csvName], one row per
/// night, and [jsonName], each night as the backup keeps it with its
/// vitals; times in UTC, each with its offset in minutes.
class ZipNightExportRepository implements NightExportRepository {
  const ZipNightExportRepository({
    required this._temporary,
    required this._share,
  });

  static const fileName = 'goodnight-export.zip';
  static const csvName = 'nights.csv';
  static const jsonName = 'nights.json';

  final Future<String> Function() _temporary;
  final Future<void> Function(String path) _share;

  @override
  Future<Result<void>> share(List<ExportedNight> nights) => guard(() async {
    final archive = Archive()
      ..addFile(ArchiveFile.string(csvName, csv(nights)))
      ..addFile(ArchiveFile.string(jsonName, json(nights)));
    final file = File('${await _temporary()}/$fileName');
    await file.writeAsBytes(ZipEncoder().encode(archive), flush: true);
    await _share(file.path);
  });

  static const _columns = [
    'day',
    'bedtime',
    'wake',
    'source',
    'asleep_minutes',
    'score',
    'awake_minutes',
    'light_minutes',
    'deep_minutes',
    'rem_minutes',
    'latency_minutes',
    'awakenings',
    'efficiency',
    'snoring_minutes',
    'coughs',
    'talking',
    'mood',
    'tags',
    'note',
    'lowest_heart_rate',
    'average_heart_rate',
  ];

  /// Bedtime and wake on the night's own clock; an empty cell is not
  /// measured, and an unscored night has no score.
  static String csv(List<ExportedNight> nights) => [
    _columns.join(','),
    for (final (:night, :vitals) in nights)
      [
        _date(night.day),
        _clock(night.localStart),
        _clock(night.localEnd),
        night.source.name,
        night.minutesAsleep,
        night.scored ? night.score.total : null,
        night.awakeMinutes,
        night.lightMinutes,
        night.deepMinutes,
        night.remMinutes,
        night.latencyMinutes,
        night.awakenings,
        night.efficiency,
        night.sounds?.snoringMinutes,
        night.sounds?.coughs,
        night.sounds?.talking,
        night.mood,
        [for (final tag in night.tags) tag.name].join(' '),
        night.note,
        vitals?.lowestHeartRate,
        vitals?.averageHeartRate,
      ].map(_cell).join(','),
  ].map((line) => '$line\r\n').join();

  static String json(List<ExportedNight> nights) =>
      const JsonEncoder.withIndent('  ').convert({
        'nights': [
          for (final (:night, :vitals) in nights)
            {
              'day': _date(night.day),
              ..._plain(CloudNightMap.toMap(LiveNight(night)))
                ..remove('deleted'),
              if (vitals != null)
                'vitals': {
                  'lowestHeartRate': ?vitals.lowestHeartRate,
                  'averageHeartRate': ?vitals.averageHeartRate,
                  'hrvSdnn': ?vitals.hrvSdnn,
                  'hrvRmssd': ?vitals.hrvRmssd,
                  'respiratoryRate': ?vitals.respiratoryRate,
                  'oxygenSaturation': ?vitals.oxygenSaturation,
                  'wristTemperatureCelsius': ?vitals.wristTemperatureCelsius,
                },
            },
        ],
      });

  /// The backup's map with its times as ISO 8601 text.
  static Map<String, Object?> _plain(Map<String, Object?> map) => {
    for (final MapEntry(:key, :value) in map.entries) key: _value(value),
  };

  static Object? _value(Object? value) => switch (value) {
    Timestamp() => value.toDate().toUtc().toIso8601String(),
    Map<String, Object?>() => _plain(value),
    List<Object?>() => [for (final v in value) _value(v)],
    _ => value,
  };

  static String _cell(Object? value) {
    final text = value?.toString() ?? '';
    if (!text.contains(RegExp('[",\r\n]'))) return text;
    return '"${text.replaceAll('"', '""')}"';
  }

  static String _two(int n) => n.toString().padLeft(2, '0');

  static String _date(DateTime day) =>
      '${day.year}-${_two(day.month)}-${_two(day.day)}';

  static String _clock(DateTime time) =>
      '${_date(time)} ${_two(time.hour)}:${_two(time.minute)}';
}
