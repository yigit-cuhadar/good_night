import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_sleep/forge_sleep.dart' show SleepScore;

import '../../night/domain/night.dart';
import '../../night/domain/night_repository.dart';
import '../../night/domain/night_tag.dart';

/// A night at `users/{uid}/nights/{day}`, as `firestore.rules` checks it:
/// the summary without what only the device keeps (the report's flag,
/// whether it was restored, the vitals). A field without a value, and an
/// empty list of when the app's sounds played, are left out, and a note is
/// cut to what the rules take ([Night.maxNote]). A tombstone keeps its
/// source, times and when it was deleted.
abstract final class CloudNightMap {
  static Map<String, Object> toMap(NightEntry entry) => switch (entry) {
    DeletedNight(:final deletion) => {
      'source': deletion.source.name,
      'start': _time(deletion.start),
      'end': _time(deletion.end),
      'updatedAt': _time(deletion.at),
      'deleted': true,
    },
    LiveNight(:final night) => {
      'start': _time(night.start),
      'startOffset': night.startOffset.inMinutes,
      'end': _time(night.end),
      'endOffset': night.endOffset.inMinutes,
      'source': night.source.name,
      'minutesAsleep': night.minutesAsleep,
      'minutesAwakeAfterOnset': ?night.minutesAwakeAfterOnset,
      'latency': ?night.latencyMinutes,
      'awakenings': ?night.awakenings,
      'efficiency': ?night.efficiency,
      'awakeMinutes': ?night.awakeMinutes,
      'lightMinutes': ?night.lightMinutes,
      'deepMinutes': ?night.deepMinutes,
      'remMinutes': ?night.remMinutes,
      'timeline': [
        for (final s in night.timeline)
          {'start': _time(s.start), 'end': _time(s.end), 'stage': s.stage.name},
      ],
      'score': {
        'total': night.score.total,
        'partial': night.score.partial,
        'duration': night.score.duration,
        'efficiency': ?night.score.efficiency,
        'continuity': ?night.score.continuity,
        'latency': ?night.score.latency,
        'regularity': night.score.regularity,
      },
      'scoreVersion': night.scoreVersion,
      'edited': night.edited,
      'interrupted': night.interrupted,
      'lowSignal': night.lowSignal,
      if (night.alarm case final alarm?)
        'alarm': {
          'at': _time(alarm.at),
          'window': ?alarm.window?.inMinutes,
          'rangAt': ?_maybeTime(alarm.rangAt),
          'snoozes': alarm.snoozes,
        },
      if (night.sounds case final sounds?)
        'sounds': {
          'snoringMinutes': sounds.snoringMinutes,
          'coughs': sounds.coughs,
          'talking': sounds.talking,
          'meanNoise': ?sounds.meanNoise,
        },
      'mood': ?night.mood,
      if (night.note case final note?) 'note': Night.cutNote(note),
      'sourceName': ?night.sourceName,
      'phoneStart': ?_maybeTime(night.phoneStart),
      'sunrise': ?_maybeTime(night.sunrise),
      'sunset': ?_maybeTime(night.sunset),
      'civilDawn': ?_maybeTime(night.civilDawn),
      'civilDusk': ?_maybeTime(night.civilDusk),
      'tags': [
        for (final t in NightTag.values)
          if (night.tags.contains(t)) t.name,
      ],
      if (night.soundsPlayed.isNotEmpty)
        'soundsPlayed': [
          for (final p in night.soundsPlayed)
            {'from': _time(p.from), 'to': _time(p.to)},
        ],
      'updatedAt': _time(night.updatedAt),
      'deleted': false,
    },
  };

  /// The night [toMap] wrote on [day]; null when it cannot be read. A tag
  /// no longer known reads as no tag; a document without sounds played,
  /// from before they were backed up, as none.
  static NightEntry? fromMap(DateTime day, Map<String, dynamic> data) {
    try {
      if (data['deleted'] == true) {
        return DeletedNight(day, (
          source: NightSource.values.byName(data['source'] as String),
          at: _date(data['updatedAt']),
          start: _date(data['start']),
          end: _date(data['end']),
        ));
      }
      final score = data['score'] as Map<String, dynamic>;
      final alarm = data['alarm'] as Map<String, dynamic>?;
      final sounds = data['sounds'] as Map<String, dynamic>?;
      return LiveNight(
        Night(
          day: day,
          start: _date(data['start']),
          startOffset: Duration(minutes: data['startOffset'] as int),
          end: _date(data['end']),
          endOffset: Duration(minutes: data['endOffset'] as int),
          source: NightSource.values.byName(data['source'] as String),
          minutesAsleep: data['minutesAsleep'] as int,
          minutesAwakeAfterOnset: data['minutesAwakeAfterOnset'] as int?,
          latencyMinutes: data['latency'] as int?,
          awakenings: data['awakenings'] as int?,
          efficiency: (data['efficiency'] as num?)?.toDouble(),
          awakeMinutes: data['awakeMinutes'] as int?,
          lightMinutes: data['lightMinutes'] as int?,
          deepMinutes: data['deepMinutes'] as int?,
          remMinutes: data['remMinutes'] as int?,
          timeline: [
            for (final s
                in (data['timeline'] as List<dynamic>)
                    .cast<Map<String, dynamic>>())
              NightSegment(
                _date(s['start']),
                _date(s['end']),
                NightStage.values.byName(s['stage'] as String),
              ),
          ],
          score: SleepScore(
            total: score['total'] as int,
            partial: score['partial'] as bool,
            duration: (score['duration'] as num).toDouble(),
            efficiency: (score['efficiency'] as num?)?.toDouble(),
            continuity: (score['continuity'] as num?)?.toDouble(),
            latency: (score['latency'] as num?)?.toDouble(),
            regularity: (score['regularity'] as num).toDouble(),
          ),
          scoreVersion: data['scoreVersion'] as int,
          edited: data['edited'] as bool,
          interrupted: data['interrupted'] as bool,
          lowSignal: data['lowSignal'] as bool,
          alarm: alarm == null
              ? null
              : WakeAlarm(
                  at: _date(alarm['at']),
                  window: switch (alarm['window']) {
                    final int minutes => Duration(minutes: minutes),
                    _ => null,
                  },
                  rangAt: _maybeDate(alarm['rangAt']),
                  snoozes: alarm['snoozes'] as int,
                ),
          sounds: sounds == null
              ? null
              : SoundSummary(
                  snoringMinutes: sounds['snoringMinutes'] as int,
                  coughs: sounds['coughs'] as int,
                  talking: sounds['talking'] as int,
                  meanNoise: (sounds['meanNoise'] as num?)?.toDouble(),
                ),
          mood: data['mood'] as int?,
          note: data['note'] as String?,
          sourceName: data['sourceName'] as String?,
          phoneStart: _maybeDate(data['phoneStart']),
          sunrise: _maybeDate(data['sunrise']),
          sunset: _maybeDate(data['sunset']),
          civilDawn: _maybeDate(data['civilDawn']),
          civilDusk: _maybeDate(data['civilDusk']),
          tags: {
            for (final name in data['tags'] as List<dynamic>)
              ?NightTag.values.asNameMap()[name],
          },
          soundsPlayed: [
            for (final p
                in (data['soundsPlayed'] as List<dynamic>? ?? const [])
                    .cast<Map<String, dynamic>>())
              (from: _date(p['from']), to: _date(p['to'])),
          ],
          updatedAt: _date(data['updatedAt']),
        ),
      );
    } catch (error, stack) {
      Log.e('backup', 'unreadable night $day', error, stack);
      return null;
    }
  }

  /// [entry] as [toMap] gives it, in one string: two entries with the same
  /// one hold the same in the cloud.
  static String fingerprint(NightEntry entry) =>
      jsonEncode(toMap(entry), toEncodable: _encodable);

  static Object? _encodable(Object? value) => value is Timestamp
      ? value.millisecondsSinceEpoch
      : throw UnsupportedError('$value');

  /// Firestore keeps microseconds; the device's milliseconds are what
  /// both sides compare.
  static Timestamp _time(DateTime at) =>
      Timestamp.fromMillisecondsSinceEpoch(at.millisecondsSinceEpoch);

  static Timestamp? _maybeTime(DateTime? at) => at == null ? null : _time(at);

  static DateTime _date(Object? value) => (value as Timestamp).toDate().toUtc();

  static DateTime? _maybeDate(Object? value) =>
      value == null ? null : _date(value);
}
