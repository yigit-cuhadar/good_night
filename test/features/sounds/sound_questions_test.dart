import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/sounds/domain/sound_event.dart';
import 'package:good_night/features/sounds/domain/sound_questions.dart';

import 'sound_fixtures.dart';

List<String> _asked(List<SoundEvent> events) =>
    soundQuestions(events).map((e) => e.id).toList();

void main() {
  test('no named sound with a clip: nothing to ask', () {
    expect(_asked([]), isEmpty);
    expect(
      _asked([
        sound('e000', kind: SoundKind.noise),
        sound('e001', confidence: .7, clip: null),
        sound('e002', minute: 90, confidence: .7, clipDeleted: true),
      ]),
      isEmpty,
    );
  });

  test('one row asks about its least sure sound', () {
    expect(
      _asked([
        sound('e000', confidence: .9),
        sound('e001', minute: 61, confidence: .62),
        sound('e002', minute: 62, confidence: .8),
      ]),
      ['e001'],
    );
  });

  test('the three least sure rows, least sure first', () {
    expect(
      _asked([
        sound('e000', minute: 0, confidence: .9),
        sound('e001', minute: 10, confidence: .7),
        sound('e002', minute: 20, kind: SoundKind.cough, confidence: .61),
        sound('e003', minute: 30, kind: SoundKind.speech, confidence: .95),
        sound('e004', minute: 40, confidence: .66),
      ]),
      ['e002', 'e004', 'e001'],
    );
  });

  test('answered sounds still count, so a night asks three at most', () {
    final events = [
      sound('e000', minute: 0, confidence: .61, label: SoundKind.snoring),
      sound('e001', minute: 10, confidence: .62, label: SoundKind.noise),
      sound('e002', minute: 20, confidence: .63),
      sound('e003', minute: 30, confidence: .64),
    ];
    expect(_asked(events), ['e002']);
  });
}
