import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/replay_sky.dart';

void main() {
  test('a sound pops up as the playhead reaches its time', () {
    const night = Duration(hours: 7, minutes: 25);
    expect(replaySoundAt(Duration.zero, night), .42);
    expect(
      replaySoundAt(const Duration(minutes: 180), night),
      closeTo(2.84, .01),
    );
    expect(
      replaySoundAt(const Duration(minutes: 258), night),
      closeTo(3.89, .01),
    );
    expect(replaySoundAt(night, night), closeTo(6.41, 1e-9));
  });

  test('a chip grows to 130% in 0.16 s and settles to 100% by 0.32 s', () {
    expect(replayChipScale(-.01), 0);
    expect(replayChipScale(.16), closeTo(1.3, 1e-5));
    expect(replayChipScale(.32), closeTo(1, 1e-5));
    expect(replayChipScale(5), 1);
  });
}
