import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/night_scene.dart';
import 'package:good_night/features/tonight/presentation/tonight_moment.dart';

void main() {
  // 2026-12-01 is a Tuesday.
  TonightMoment at(int hour, int minute) =>
      TonightMoment.at(DateTime(2026, 12, 1, hour, minute));

  test('the evening is dusk with a sleepy Puff', () {
    final m = at(20, 0);
    expect(m.phase, ScenePhase.dusk);
    expect(m.puff, PuffState.sleepy);
    expect(m.greeting, 'Good evening');
    expect(m.weekday, 'Tuesday');
  });

  test('after bedtime it is night, still greeted as the evening', () {
    final m = at(23, 30);
    expect(m.phase, ScenePhase.night);
    expect(m.puff, PuffState.sleepy);
    expect(m.greeting, 'Good evening');
  });

  test('the hour before waking is dawn and Puff wakes', () {
    final m = at(6, 15);
    expect(m.phase, ScenePhase.dawn);
    expect(m.puff, PuffState.waking);
    expect(m.greeting, 'Good morning');
  });

  test('the afternoon is day with an idle Puff', () {
    final m = at(14, 0);
    expect(m.phase, ScenePhase.day);
    expect(m.puff, PuffState.idle);
    expect(m.greeting, 'Good afternoon');
  });
}
