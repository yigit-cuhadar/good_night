import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/admin/night_activity.dart';

void main() {
  const activity = NightActivity();

  test('facts read the nights, the last night and its source', () {
    final facts = activity.facts({
      'nights': 12,
      'lastNightMillis': DateTime.utc(2026, 12, 9, 22).millisecondsSinceEpoch,
      'lastNightSource': 'merged',
    });

    expect(facts[1], ('Nights kept', '12'));
    expect(facts[2], ('Last night from', 'Phone and Health'));
    expect(facts[0].$2, isNot('—'));
  });

  test('a user with no nights reads none', () {
    final facts = activity.facts({
      'nights': 0,
      'lastNightMillis': null,
      'lastNightSource': null,
    });

    expect(facts[1], ('Nights kept', '0'));
    expect(facts[2], ('Last night from', '—'));
    expect(activity.columnValue({'lastNightMillis': null}), facts[0].$2);
  });
}
