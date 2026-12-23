import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_health/forge_health.dart' show SleepVitals;
import 'package:forge_sleep/forge_sleep.dart' show SleepScore;

import '../../../core/database/app_database.dart';
import '../domain/night.dart';
import '../domain/night_repository.dart';
import '../domain/night_tag.dart';

class DriftNightRepository implements NightRepository {
  const DriftNightRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Night>> watchMonth(int year, int month) {
    final prefix = '${_pad(year, 4)}-${_pad(month, 2)}-';
    final query = _db.select(_db.nights)
      ..where((n) => n.deleted.not() & n.day.like('$prefix%'))
      ..orderBy([(n) => OrderingTerm.desc(n.day)]);
    return query.watch().map((rows) => rows.map(_toNight).toList());
  }

  @override
  Stream<List<NightMonth>> watchMonthsWithNights() {
    final month = _db.nights.day.substr(1, 7);
    final query = _db.selectOnly(_db.nights, distinct: true)
      ..addColumns([month])
      ..where(_db.nights.deleted.not())
      ..orderBy([OrderingTerm.desc(month)]);
    return query.watch().map(
      (rows) => [
        for (final row in rows)
          (
            year: int.parse(row.read(month)!.substring(0, 4)),
            month: int.parse(row.read(month)!.substring(5)),
          ),
      ],
    );
  }

  @override
  Stream<DateTime?> watchFirstScoredDay() {
    final n = _db.nights;
    final first = n.day.min();
    // [Night.scored] in SQL: not interrupted and not a too-short phone
    // night. Julian days keep the times' milliseconds, as [Night.short]
    // does; half a millisecond absorbs their floating-point error.
    final lengthMs =
        (n.endAt.julianday - n.startAt.julianday) *
        const Constant(Duration.millisecondsPerDay * 1.0);
    final short =
        n.source.equalsValue(NightSource.phone) &
        lengthMs.isSmallerThanValue(Night.shortest.inMilliseconds - .5);
    final query = _db.selectOnly(n)
      ..addColumns([first])
      ..where(n.deleted.not() & n.interrupted.not() & short.not());
    return query.watchSingle().map(
      (row) => switch (row.read(first)) {
        final day? => DateTime.parse('${day}T00:00:00Z'),
        null => null,
      },
    );
  }

  @override
  Stream<List<Night>> watchSince(DateTime day) {
    final query = _db.select(_db.nights)
      ..where((n) => n.deleted.not() & n.day.isBiggerOrEqualValue(_key(day)))
      ..orderBy([(n) => OrderingTerm.desc(n.day)]);
    return query.watch().map((rows) => rows.map(_toNight).toList());
  }

  @override
  Future<Result<Night>> get(DateTime day) => guard(() async {
    final row =
        await (_db.select(_db.nights)
              ..where((n) => n.day.equals(_key(day)) & n.deleted.not()))
            .getSingleOrNull();
    if (row == null) throw const NotFoundFailure('No night on this day');
    return _toNight(row);
  });

  @override
  Future<Result<void>> save(Night night) =>
      guard(() => _db.into(_db.nights).insertOnConflictUpdate(_toRow(night)));

  @override
  Future<Result<Night?>> upsert(
    DateTime day,
    Night? Function(Night? existing, NightDeletion? deletion) change, {
    SleepVitals? vitals,
    bool dropVitals = false,
  }) => guard(
    () => _db.transaction(() async {
      final row = await (_db.select(
        _db.nights,
      )..where((n) => n.day.equals(_key(day)))).getSingleOrNull();
      final held = row == null || row.deleted ? null : _toNight(row);
      final night = change(
        held,
        row != null && row.deleted ? _deletion(row) : null,
      );
      if (night == null) return null;
      await _db.into(_db.nights).insertOnConflictUpdate(_toRow(night));
      if (dropVitals ||
          night.source == NightSource.phone ||
          held != null && !night.overlapsMostly(held)) {
        await (_db.delete(
          _db.nightVitals,
        )..where((v) => v.day.equals(_key(night.day)))).go();
      }
      if (vitals != null) {
        await _db
            .into(_db.nightVitals)
            .insertOnConflictUpdate(
              NightVitalsCompanion.insert(
                day: _key(night.day),
                lowestHeartRate: Value(vitals.lowestHeartRate),
                averageHeartRate: Value(vitals.averageHeartRate),
                hrvSdnn: Value(vitals.hrvSdnn),
                hrvRmssd: Value(vitals.hrvRmssd),
                respiratoryRate: Value(vitals.respiratoryRate),
                oxygenSaturation: Value(vitals.oxygenSaturation),
                wristTemperature: Value(vitals.wristTemperatureCelsius),
              ),
            );
      }
      return night;
    }),
  );

  @override
  Future<Result<SleepVitals?>> vitals(DateTime day) => guard(() async {
    final row = await (_db.select(
      _db.nightVitals,
    )..where((v) => v.day.equals(_key(day)))).getSingleOrNull();
    if (row == null) return null;
    return SleepVitals(
      lowestHeartRate: row.lowestHeartRate,
      averageHeartRate: row.averageHeartRate,
      hrvSdnn: row.hrvSdnn,
      hrvRmssd: row.hrvRmssd,
      respiratoryRate: row.respiratoryRate,
      oxygenSaturation: row.oxygenSaturation,
      wristTemperatureCelsius: row.wristTemperature,
    );
  });

  @override
  Future<Result<void>> replace(DateTime day, Night night) => guard(
    () => _db.transaction(() async {
      await _tombstone(day, night.updatedAt);
      await _db.into(_db.nights).insertOnConflictUpdate(_toRow(night));
    }),
  );

  @override
  Future<Result<void>> delete(DateTime day) =>
      guard(() => _tombstone(day, DateTime.now().toUtc()));

  @override
  Future<Result<List<DateTime>>> deletedPhoneStarts() => guard(() async {
    final query = _db.selectOnly(_db.nights)
      ..addColumns([_db.nights.startAt, _db.nights.phoneStart])
      ..where(
        _db.nights.deleted &
            _db.nights.source.isInValues([
              NightSource.phone,
              NightSource.merged,
            ]),
      );
    return [
      for (final row in await query.get())
        row.read(_db.nights.phoneStart) ?? row.read(_db.nights.startAt)!,
    ];
  });

  @override
  Future<Result<NightDeletion?>> deletion(DateTime day) => guard(() async {
    final row = await (_db.select(
      _db.nights,
    )..where((n) => n.day.equals(_key(day)) & n.deleted)).getSingleOrNull();
    return row == null ? null : _deletion(row);
  });

  @override
  Future<Result<List<NightEntry>>> entries() => guard(() async {
    final rows = await (_db.select(
      _db.nights,
    )..orderBy([(n) => OrderingTerm.asc(n.day)])).get();
    return [
      for (final row in rows)
        row.deleted
            ? DeletedNight(
                DateTime.parse('${row.day}T00:00:00Z'),
                _deletion(row),
              )
            : LiveNight(_toNight(row)),
    ];
  });

  @override
  Stream<void> watchChanges() =>
      _db.tableUpdates(TableUpdateQuery.onTable(_db.nights));

  NightDeletion _deletion(NightRow row) => (
    source: row.source,
    at: row.updatedAt,
    start: row.startAt,
    end: row.endAt,
  );

  /// Keeps the day, times and source (with a wearable's name and a merged
  /// night's phone start), which tell the night's log apart, clears
  /// everything the night measured or the user said, and deletes its
  /// vitals.
  Future<void> _tombstone(DateTime day, DateTime at) =>
      _db.transaction(() async {
        await (_db.update(
          _db.nights,
        )..where((n) => n.day.equals(_key(day)))).write(
          NightsCompanion(
            minutesAsleep: const Value(0),
            minutesAwakeAfterOnset: const Value(null),
            latency: const Value(null),
            awakenings: const Value(null),
            efficiency: const Value(null),
            awakeMinutes: const Value(null),
            lightMinutes: const Value(null),
            deepMinutes: const Value(null),
            remMinutes: const Value(null),
            timeline: const Value('[]'),
            scoreTotal: const Value(0),
            scoreParts: const Value('{}'),
            partial: const Value(false),
            edited: const Value(false),
            interrupted: const Value(false),
            lowSignal: const Value(false),
            mood: const Value(null),
            note: const Value(null),
            alarmAt: const Value(null),
            alarmWindow: const Value(null),
            alarmRangAt: const Value(null),
            alarmSnoozes: const Value(null),
            snoringMinutes: const Value(null),
            coughs: const Value(null),
            talking: const Value(null),
            meanNoise: const Value(null),
            reportSeen: const Value(false),
            restored: const Value(false),
            tags: const Value('[]'),
            soundsPlayed: const Value('[]'),
            updatedAt: Value(at),
            deleted: const Value(true),
          ),
        );
        await (_db.delete(
          _db.nightVitals,
        )..where((v) => v.day.equals(_key(day)))).go();
      });

  static String _pad(int value, int width) =>
      value.toString().padLeft(width, '0');

  static String _key(DateTime day) =>
      '${_pad(day.year, 4)}-${_pad(day.month, 2)}-${_pad(day.day, 2)}';

  static NightsCompanion _toRow(Night night) => NightsCompanion.insert(
    day: _key(night.day),
    startAt: night.start,
    startOffset: night.startOffset.inMinutes,
    endAt: night.end,
    endOffset: night.endOffset.inMinutes,
    source: night.source,
    minutesAsleep: night.minutesAsleep,
    minutesAwakeAfterOnset: Value(night.minutesAwakeAfterOnset),
    latency: Value(night.latencyMinutes),
    awakenings: Value(night.awakenings),
    efficiency: Value(night.efficiency),
    awakeMinutes: Value(night.awakeMinutes),
    lightMinutes: Value(night.lightMinutes),
    deepMinutes: Value(night.deepMinutes),
    remMinutes: Value(night.remMinutes),
    timeline: jsonEncode([
      for (final s in night.timeline)
        {
          'start': s.start.toIso8601String(),
          'end': s.end.toIso8601String(),
          'stage': s.stage.name,
        },
    ]),
    scoreTotal: night.score.total,
    scoreParts: jsonEncode({
      'duration': night.score.duration,
      'efficiency': night.score.efficiency,
      'continuity': night.score.continuity,
      'latency': night.score.latency,
      'regularity': night.score.regularity,
    }),
    scoreVersion: night.scoreVersion,
    partial: night.score.partial,
    edited: night.edited,
    interrupted: night.interrupted,
    lowSignal: night.lowSignal,
    alarmAt: Value(night.alarm?.at),
    alarmWindow: Value(night.alarm?.window?.inMinutes),
    alarmRangAt: Value(night.alarm?.rangAt),
    alarmSnoozes: Value(night.alarm?.snoozes),
    snoringMinutes: Value(night.sounds?.snoringMinutes),
    coughs: Value(night.sounds?.coughs),
    talking: Value(night.sounds?.talking),
    meanNoise: Value(night.sounds?.meanNoise),
    mood: Value(night.mood),
    note: Value(night.note),
    reportSeen: Value(night.reportSeen),
    restored: Value(night.restored),
    sourceName: Value(night.sourceName),
    phoneStart: Value(night.phoneStart),
    sunriseAt: Value(night.sunrise),
    sunsetAt: Value(night.sunset),
    civilDawnAt: Value(night.civilDawn),
    civilDuskAt: Value(night.civilDusk),
    tags: Value(
      jsonEncode([
        for (final t in NightTag.values)
          if (night.tags.contains(t)) t.name,
      ]),
    ),
    soundsPlayed: Value(
      jsonEncode([
        for (final p in night.soundsPlayed)
          {
            'from': p.from.toUtc().toIso8601String(),
            'to': p.to.toUtc().toIso8601String(),
          },
      ]),
    ),
    updatedAt: night.updatedAt,
    deleted: const Value(false),
  );

  static Night _toNight(NightRow row) {
    final parts = jsonDecode(row.scoreParts) as Map<String, dynamic>;
    final timeline = jsonDecode(row.timeline) as List<dynamic>;
    return Night(
      day: DateTime.parse('${row.day}T00:00:00Z'),
      start: row.startAt,
      startOffset: Duration(minutes: row.startOffset),
      end: row.endAt,
      endOffset: Duration(minutes: row.endOffset),
      source: row.source,
      minutesAsleep: row.minutesAsleep,
      minutesAwakeAfterOnset: row.minutesAwakeAfterOnset,
      latencyMinutes: row.latency,
      awakenings: row.awakenings,
      efficiency: row.efficiency,
      awakeMinutes: row.awakeMinutes,
      lightMinutes: row.lightMinutes,
      deepMinutes: row.deepMinutes,
      remMinutes: row.remMinutes,
      timeline: [
        for (final s in timeline.cast<Map<String, dynamic>>())
          NightSegment(
            DateTime.parse(s['start'] as String),
            DateTime.parse(s['end'] as String),
            NightStage.values.byName(s['stage'] as String),
          ),
      ],
      score: SleepScore(
        total: row.scoreTotal,
        partial: row.partial,
        duration: (parts['duration'] as num).toDouble(),
        efficiency: (parts['efficiency'] as num?)?.toDouble(),
        continuity: (parts['continuity'] as num?)?.toDouble(),
        latency: (parts['latency'] as num?)?.toDouble(),
        regularity: (parts['regularity'] as num).toDouble(),
      ),
      scoreVersion: row.scoreVersion,
      edited: row.edited,
      interrupted: row.interrupted,
      lowSignal: row.lowSignal,
      alarm: switch (row.alarmAt) {
        final at? => WakeAlarm(
          at: at,
          window: switch (row.alarmWindow) {
            final minutes? => Duration(minutes: minutes),
            null => null,
          },
          rangAt: row.alarmRangAt,
          snoozes: row.alarmSnoozes ?? 0,
        ),
        null => null,
      },
      sounds: switch ((row.snoringMinutes, row.coughs, row.talking)) {
        (final snoring?, final coughs?, final talking?) => SoundSummary(
          snoringMinutes: snoring,
          coughs: coughs,
          talking: talking,
          meanNoise: row.meanNoise,
        ),
        _ => null,
      },
      mood: row.mood,
      note: row.note,
      reportSeen: row.reportSeen,
      restored: row.restored,
      sourceName: row.sourceName,
      phoneStart: row.phoneStart,
      sunrise: row.sunriseAt,
      sunset: row.sunsetAt,
      civilDawn: row.civilDawnAt,
      civilDusk: row.civilDuskAt,
      // A name no longer known reads as no tag.
      tags: {
        for (final name in jsonDecode(row.tags) as List<dynamic>)
          ?NightTag.values.asNameMap()[name],
      },
      soundsPlayed: [
        for (final p in (jsonDecode(
          row.soundsPlayed,
        ) as List<dynamic>).cast<Map<String, dynamic>>())
          (
            from: DateTime.parse(p['from'] as String),
            to: DateTime.parse(p['to'] as String),
          ),
      ],
      updatedAt: row.updatedAt,
    );
  }
}
