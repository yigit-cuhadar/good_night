import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/panorama.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('panoramaWindow', () {
    test('a short window draws at 0.8 and keeps the bottom edge', () {
      final w = panoramaWindow(const Size(390, 150), 0);
      expect(w.left, 0);
      expect(w.width, closeTo(487.5, .01));
      expect(w.height, closeTo(187.5, .01));
      expect(w.bottom, closeTo(300, .01));
    });

    test('a tall window scales up to its height', () {
      final w = panoramaWindow(const Size(390, 420), 1);
      expect(w.top, closeTo(0, .01));
      expect(w.width, closeTo(278.6, .1));
      expect(w.right, closeTo(1185, .01));
    });

    test('position runs over the overflow, as the studio places step 9', () {
      final w = panoramaWindow(const Size(390, 260), panoramaPosition(9));
      expect(w.left, closeTo(161.7, .1));
    });
  });

  group('panoramaPosition', () {
    test('dusk steps walk on from the opening', () {
      expect(panoramaPosition(2), closeTo(.0275, 1e-5));
      expect(panoramaPosition(5), closeTo(.11, 1e-5));
      expect(panoramaPosition(9), closeTo(.22, 1e-5));
    });

    test('the closing steps stand at the dawn end', () {
      expect(panoramaPosition(17), closeTo(.9, 1e-5));
      expect(panoramaPosition(18), closeTo(.95, 1e-5));
      expect(panoramaPosition(19), 1);
    });
  });

  test('Puff lifts 6 px and tilts to 2° halfway through its step', () {
    final start = puffWalkAt(0);
    final top = puffWalkAt(.5);
    expect(start.lift, 0);
    expect(start.tilt, -2);
    expect(top.lift, closeTo(6, 1e-5));
    expect(top.tilt, closeTo(2, 1e-5));
    expect(puffWalkAt(1).lift, closeTo(0, 1e-5));
  });
}
