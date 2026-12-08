import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/storm_flash.dart';

void main() {
  group('stormFlashAt', () {
    test('rises, dips, pulses again and is dark by the end', () {
      expect(stormFlashAt(0), 0);
      expect(stormFlashAt(.09), 1);
      expect(stormFlashAt(.225), closeTo(.2, 1e-9));
      expect(stormFlashAt(.36), closeTo(.7, 1e-9));
      expect(stormFlashAt(.045), closeTo(.5, 1e-9));
      expect(stormFlashAt(1), 0);
      expect(stormFlashAt(1.5), 0);
      expect(stormFlashAt(-.1), 0);
    });
  });

  group('StormFlashes', () {
    test('the first comes after settling, within the shortest gap', () {
      for (var seed = 0; seed < 50; seed++) {
        final first = StormFlashes(math.Random(seed)).next();
        expect(first, greaterThanOrEqualTo(StormFlashes.settle));
        expect(first, lessThanOrEqualTo(StormFlashes.minGap));
      }
    });

    test('the rest keep the thunder layer gaps', () {
      final flashes = StormFlashes(math.Random(1))..next();
      for (var i = 0; i < 50; i++) {
        final gap = flashes.next();
        expect(gap, greaterThanOrEqualTo(StormFlashes.minGap));
        expect(gap, lessThanOrEqualTo(StormFlashes.maxGap));
      }
    });

    test('after a reset the next is a first one again', () {
      final flashes = StormFlashes(math.Random(2))
        ..next()
        ..next()
        ..reset();
      expect(flashes.next(), lessThanOrEqualTo(StormFlashes.minGap));
    });
  });
}
