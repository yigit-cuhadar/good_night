import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:forge_health/domain.dart' show SleepVitals;
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/training/domain/training_entities.dart';
import 'package:good_night/features/training/domain/training_manifest.dart';

import '../sounds/sound_fixtures.dart';
import 'training_fixtures.dart';

void main() {
  final day = DateTime.utc(2026, 12, 6);

  test('holds the night, vitals, sounds with labels and the log', () {
    final manifest = trainingManifest(
      day: day,
      night: measuredNight(day, NightSource.merged),
      vitals: const SleepVitals(lowestHeartRate: 48, hrvSdnn: 52.5),
      sounds: [
        TrainingSound(
          event: sound('e000', confidence: 0.8),
          model: 'apple-sound-v1',
          label: SoundKind.cough,
        ),
      ],
      log: '{"type":"start"}\n',
    );
    expect(manifest['version'], trainingManifestVersion);
    expect(manifest['day'], '2026-12-06');
    final night = manifest['night']! as Map<String, Object?>;
    expect(night['source'], 'merged');
    expect(night['start'], '2026-12-05T23:00:00.000Z');
    expect(night['endOffsetMinutes'], 60);
    expect(night['remMinutes'], 60);
    expect(night['timeline'], [
      {
        'start': '2026-12-05T23:00:00.000Z',
        'end': '2026-12-06T07:00:00.000Z',
        'stage': 'light',
      },
    ]);
    expect((manifest['vitals']! as Map)['lowestHeartRate'], 48);
    expect(manifest['sounds'], [
      {
        'id': 'e000',
        'at': '2026-12-06T00:00:00.000Z',
        'seconds': 12.0,
        'kind': 'snoring',
        'confidence': 0.8,
        'peak': -30.0,
        'model': 'apple-sound-v1',
        'label': 'cough',
        'clip': 'clip.m4a',
      },
    ]);
    expect(manifest['log'], '{"type":"start"}\n');
  });

  test('leaves out the score, check-in, note, tags and alarm', () {
    final night =
        trainingManifest(
              day: day,
              night: measuredNight(day, NightSource.phone),
              vitals: null,
              sounds: const [],
              log: null,
            )['night']!
            as Map<String, Object?>;
    for (final key in ['score', 'mood', 'note', 'tags', 'alarm']) {
      expect(night.containsKey(key), isFalse, reason: key);
    }
  });

  test("leaves out the source's name, which can hold the user's", () {
    final night = measuredNight(day, NightSource.merged);
    final manifest = trainingManifest(
      day: day,
      night: night,
      vitals: null,
      sounds: const [],
      log: null,
    );
    expect(night.sourceName, 'Apple Watch');
    expect((manifest['night']! as Map)['source'], 'merged');
    expect(jsonEncode(manifest), isNot(contains(night.sourceName)));
  });

  test('a night deleted before its first manifest sends its log alone', () {
    final manifest = trainingManifest(
      day: day,
      night: null,
      vitals: null,
      sounds: const [],
      log: 'log',
    );
    expect(manifest['night'], isNull);
    expect(manifest['log'], 'log');
  });
}
