import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/opening_wave.dart';
import 'package:good_night/core/scene/panorama.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('smoothstep eases 0 to 1 across its span', () {
    expect(smoothstep(1, 3, .5), 0);
    expect(smoothstep(1, 3, 2), .5);
    expect(smoothstep(1, 3, 1.5), closeTo(.15625, 1e-9));
    expect(smoothstep(1, 3, 4), 1);
  });

  group('OpeningWaveShape', () {
    final flat = OpeningWaveShape((_) => 700);

    test('the line runs from -6 to 396, 6 apart', () {
      expect(OpeningWaveShape.xs.first, -6);
      expect(OpeningWaveShape.xs.last, 396);
      expect(OpeningWaveShape.xs[1] - OpeningWaveShape.xs[0], 6);
    });

    test('it swells to 64 by 0.7 s and calms to nothing by 2.8 s', () {
      expect(OpeningWaveShape.amplitude(0), 0);
      expect(OpeningWaveShape.amplitude(.75), closeTo(64, 1e-9));
      expect(OpeningWaveShape.amplitude(1.8), closeTo(64 * .125, 1e-9));
      expect(OpeningWaveShape.amplitude(2.8), closeTo(0, 1e-9));
    });

    test('it swings nowhere at the ends of the line', () {
      expect(OpeningWaveShape.envelope(-6), closeTo(0, 1e-9));
      expect(OpeningWaveShape.envelope(195), closeTo(1, 1e-9));
      expect(OpeningWaveShape.envelope(396), closeTo(0, 1e-6));
    });

    test('a still line lies at 470 and settles on the ridge by 3.0 s', () {
      expect(flat.y(100, 0), 470);
      expect(flat.y(-6, 1), 470);
      expect(flat.y(100, 3), closeTo(700, 1e-9));
      expect(flat.y(100, 5), 700);
    });

    test('the formula at 1.0 s', () {
      const x = 120.0, t = 1.0;
      final a = OpeningWaveShape.amplitude(t);
      final expected =
          (1 - OpeningWaveShape.settled(t)) * 470 +
          OpeningWaveShape.settled(t) * 700 +
          a *
              OpeningWaveShape.envelope(x) *
              (.72 * math.sin(.034 * x - 5.2 * t) +
                  .28 * math.sin(.081 * x + 3.1 * t + 1.3));
      expect(flat.y(x, t), closeTo(expected, 1e-9));
    });

    test('it warms and dims to the ridge’s rim', () {
      final start = OpeningWaveShape.look(0);
      expect(start.opacity, 0);
      expect(start.colour, waveCool);
      final lit = OpeningWaveShape.look(1);
      expect(lit.opacity, 1);
      final rim = OpeningWaveShape.look(3.8);
      expect(rim.colour, waveWarm);
      expect(rim.opacity, closeTo(.55, 1e-9));
    });

    test('a crest is the highest point between lower ones', () {
      for (final s in openingSparks) {
        final x = flat.crestNear(s.near, s.at);
        expect(flat.y(x, s.at), lessThan(flat.y(x - 1, s.at)));
        expect(flat.y(x, s.at), lessThanOrEqualTo(flat.y(x + 1, s.at)));
      }
    });

    test('the crest nearest the first spark’s place is taken', () {
      final x = flat.crestNear(70, .9);
      // The wave's main swing repeats every 2π / 0.034 ≈ 185.
      expect((x - 70).abs(), lessThan(185 / 2));
    });

    test('a still line has no crest', () {
      expect(flat.crestNear(70, 0), 70);
    });

    test('a spark leaves its crest and stays at its star', () {
      final s = openingSparks.first;
      final x = flat.crestNear(s.near, s.at);
      expect(flat.sparkAt(0, s.at - .1).opacity, 0);
      final left = flat.sparkAt(0, s.at);
      expect(left.at.dx, closeTo(x, 1e-9));
      expect(left.at.dy, closeTo(flat.y(x, s.at), 1e-9));
      expect(flat.sparkAt(0, s.at + .12).opacity, 1);
      expect(flat.sparkAt(0, s.at + sparkFlight).at, s.star);
      expect(flat.sparkAt(0, 9).at, s.star);
    });

    test('halfway it bends toward a point 140 above where it left', () {
      final s = openingSparks[2];
      final from = flat.sparkAt(2, s.at).at;
      final mid = flat.sparkAt(2, s.at + sparkFlight / 2).at;
      final straight = (from.dy + s.star.dy) / 2;
      expect(mid.dy, lessThan(straight));
    });
  });

  group('openingRidge', () {
    test('on the design frame it is the back hill under the panorama', () {
      final ridge = openingRidge(const Size(390, 844));
      // The window starts 60 units in and draws them 460 / 300 high.
      final window = panoramaWindow(const Size(390, 460), panoramaPosition(1));
      final scale = 460 / 300;
      expect(window.left, closeTo(60.03, .01));
      expect(ridge(0), closeTo(384 + panoramaRidge(window.left) * scale, 1e-9));
      expect(
        ridge(195),
        closeTo(384 + panoramaRidge(window.left + 195 / scale) * scale, 1e-9),
      );
    });

    test('it follows the screen, back on the frame', () {
      final ridge = openingRidge(const Size(430, 932));
      for (final x in const [0.0, 100.0, 390.0]) {
        expect(ridge(x), inInclusiveRange(600, 844));
      }
    });
  });

  test('panoramaRidge joins the back hill’s points', () {
    expect(panoramaRidge(0), 213);
    expect(panoramaRidge(15), 218);
    expect(panoramaRidge(7.5), 215.5);
    expect(panoramaRidge(1185), 222);
    expect(panoramaRidge(-10), 213);
  });
}
