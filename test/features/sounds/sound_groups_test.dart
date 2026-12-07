import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_groups.dart';

import 'sound_fixtures.dart';

void main() {
  // Each fixture sound lasts 12 s from its minute.
  group('groupSounds', () {
    test('groups a kind while each starts within 2 minutes of the last '
        'one\'s end', () {
      final a = sound('e000', minute: 10);
      // 1:48 after a's end.
      final b = sound('e001', minute: 12);
      // 2:48 after b's end.
      final c = sound('e002', minute: 15);
      expect(groupSounds([a, b, c]), [
        SoundGroup([a, b]),
        SoundGroup([c]),
      ]);
    });

    test('exactly 2 minutes apart is two rows', () {
      final a = sound('e000', minute: 10);
      final b = SoundEvent(
        day: a.day,
        id: 'e001',
        at: a.at.add(a.length).add(soundGroupGap),
        length: a.length,
        kind: a.kind,
        peak: a.peak,
      );
      expect(groupSounds([a, b]), hasLength(2));
    });

    test('each kind is grouped on its own, whatever lies between; rows '
        'are in order of their start', () {
      final a = sound('e000', minute: 10);
      final cough = sound('e001', minute: 10, kind: SoundKind.cough);
      final noise = sound('e002', minute: 11, kind: SoundKind.noise);
      final b = sound('e003', minute: 11);
      final cough2 = sound('e004', minute: 12, kind: SoundKind.cough);
      final c = sound('e005', minute: 20);
      expect(groupSounds([a, cough, noise, b, cough2, c]), [
        SoundGroup([a, b]),
        SoundGroup([cough, cough2]),
        SoundGroup([noise]),
        SoundGroup([c]),
      ]);
    });

    test('quiet noise is no row', () {
      final a = sound('e000', minute: 10);
      final quiet = sound(
        'e001',
        minute: 11,
        kind: SoundKind.noise,
        peak: listedNoisePeak - .1,
      );
      final b = sound('e002', minute: 12);
      final loud = sound(
        'e003',
        minute: 20,
        kind: SoundKind.noise,
        peak: listedNoisePeak,
      );
      expect(groupSounds([a, quiet, b, loud]), [
        SoundGroup([a, b]),
        SoundGroup([loud]),
      ]);
    });

    test('quiet snoring is a row: only noise has a floor', () {
      final snore = sound('e000', peak: -70);
      expect(groupSounds([snore]), [
        SoundGroup([snore]),
      ]);
    });

    test('nothing gives no rows', () => expect(groupSounds([]), isEmpty));
  });

  group('SoundGroup', () {
    test('spans its sounds and sums their lengths', () {
      final a = sound('e000', minute: 10);
      final b = sound('e001', minute: 11);
      final group = SoundGroup([a, b]);
      expect(group.id, 'e000');
      expect(group.kind, SoundKind.snoring);
      expect(group.at, a.at);
      expect(group.end, b.at.add(b.length));
      expect(group.length, const Duration(seconds: 24));
    });

    test('plays the playable clip of highest confidence, then peak', () {
      final sure = sound('e000', confidence: .9, peak: -50);
      final unsure = sound('e001', confidence: .7, peak: -10);
      final surerGone = sound('e002', confidence: .95, clip: null);
      final deleted = sound('e003', confidence: .99, clipDeleted: true);
      expect(SoundGroup([unsure, sure, surerGone, deleted]).best, sure);

      final quiet = sound('e004', confidence: .9, peak: -40);
      final loud = sound('e005', confidence: .9, peak: -20);
      expect(SoundGroup([quiet, loud]).best, loud);

      // Noise has no confidence: the loudest.
      final n1 = sound('e006', kind: SoundKind.noise, peak: -45);
      final n2 = sound('e007', kind: SoundKind.noise, peak: -30);
      expect(SoundGroup([n1, n2]).best, n2);
    });

    test('without a playable clip it plays nothing', () {
      final group = SoundGroup([sound('e000', clip: null)]);
      expect(group.best, isNull);
      expect(group.playable, isFalse);
      expect(group.clips, isEmpty);
    });

    test('its clips are the playable ones', () {
      final a = sound('e000');
      final gone = sound('e001', clip: null);
      final b = sound('e002');
      expect(SoundGroup([a, gone, b]).clips, [a, b]);
    });
  });
}
