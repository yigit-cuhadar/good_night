import 'package:forge_health/domain.dart' show SleepVitals;

import '../../night/domain/night.dart';
import 'training_entities.dart';

/// The version of [trainingManifest]'s layout; raise it when the layout
/// changes, so training reads each manifest right.
const trainingManifestVersion = 2;

/// What the training store gets of a night (`spec/training-store.md`): its times, stages and source, the health store's
/// vitals, its sounds with their models and labels, and its night log
/// (epochs, segments, notes on the audio, events) as written. Nothing else
/// of the night goes: no score, check-in, user's note, tags or alarm
/// settings, nor the source's name, which can hold the user's ("Anna's Apple
/// Watch"). [night] is null for a night deleted before its first manifest:
/// its log alone goes. Times are UTC ISO 8601.
Map<String, Object?> trainingManifest({
  required DateTime day,
  required Night? night,
  required SleepVitals? vitals,
  required List<TrainingSound> sounds,
  required String? log,
}) => {
  'version': trainingManifestVersion,
  'day': trainingDay(day),
  'night': night == null
      ? null
      : {
          'source': night.source.name,
          'start': _time(night.start),
          'startOffsetMinutes': night.startOffset.inMinutes,
          'end': _time(night.end),
          'endOffsetMinutes': night.endOffset.inMinutes,
          'phoneStart': night.phoneStart == null
              ? null
              : _time(night.phoneStart!),
          'edited': night.edited,
          'interrupted': night.interrupted,
          'lowSignal': night.lowSignal,
          'minutesAsleep': night.minutesAsleep,
          'latencyMinutes': night.latencyMinutes,
          'awakeMinutes': night.awakeMinutes,
          'lightMinutes': night.lightMinutes,
          'deepMinutes': night.deepMinutes,
          'remMinutes': night.remMinutes,
          'timeline': [
            for (final segment in night.timeline)
              {
                'start': _time(segment.start),
                'end': _time(segment.end),
                'stage': segment.stage.name,
              },
          ],
        },
  'vitals': vitals == null
      ? null
      : {
          'lowestHeartRate': vitals.lowestHeartRate,
          'averageHeartRate': vitals.averageHeartRate,
          'hrvSdnn': vitals.hrvSdnn,
          'hrvRmssd': vitals.hrvRmssd,
          'respiratoryRate': vitals.respiratoryRate,
          'oxygenSaturation': vitals.oxygenSaturation,
        },
  'sounds': [
    for (final sound in sounds)
      {
        'id': sound.event.id,
        'at': _time(sound.event.at),
        'seconds': sound.event.length.inMilliseconds / 1000,
        'kind': sound.event.kind.name,
        'confidence': sound.event.confidence,
        'peak': sound.event.peak,
        'model': sound.model,
        'label': sound.label?.name,
        // Its file's name in segments.zip while the phone keeps the clip;
        // the log's event line of the same time names it always.
        'clip': sound.event.clip,
      },
  ],
  'log': log,
};

String _time(DateTime time) => time.toUtc().toIso8601String();
