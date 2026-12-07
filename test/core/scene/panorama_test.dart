import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/panorama.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/_harness.dart';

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

  group('Panorama', () {
    const box = Size(358, 150);

    Widget panorama(double position, {bool shown = true}) => gnHarness(
      SizedBox.fromSize(
        size: box,
        child: Panorama(
          position: position,
          shown: shown,
          moon: const SceneMoon(lit: .75, litOnRight: true),
        ),
      ),
    );

    double? left(WidgetTester tester) {
      final paint = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is PanoramaPainter,
      );
      if (paint.evaluate().isEmpty) return null;
      final painter = tester.widget<CustomPaint>(paint).painter!;
      return (painter as PanoramaPainter).window.left;
    }

    double leftAt(double position) => panoramaWindow(box, position).left;

    testWidgets('a step change glides there in 800 ms', (tester) async {
      await tester.pumpWidget(panorama(panoramaPosition(2)));
      await tester.pumpWidget(panorama(panoramaPosition(9)));
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        left(tester),
        inExclusiveRange(
          leftAt(panoramaPosition(2)),
          leftAt(panoramaPosition(9)),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(left(tester), closeTo(leftAt(panoramaPosition(9)), 1e-5));
    });

    testWidgets('sinking keeps its window, then jumps out of sight', (
      tester,
    ) async {
      await tester.pumpWidget(panorama(panoramaPosition(9)));
      await tester.pumpWidget(panorama(panoramaPosition(17), shown: false));
      await tester.pump(const Duration(milliseconds: 500));
      expect(left(tester), closeTo(leftAt(panoramaPosition(9)), 1e-5));
      await tester.pump(const Duration(milliseconds: 500));
      expect(left(tester), isNull);

      await tester.pumpWidget(panorama(panoramaPosition(17)));
      await tester.pump(const Duration(milliseconds: 100));
      expect(left(tester), closeTo(leftAt(panoramaPosition(17)), 1e-5));
    });

    testWidgets('shown again mid-sink, it jumps to its new place', (
      tester,
    ) async {
      await tester.pumpWidget(panorama(panoramaPosition(9)));
      await tester.pumpWidget(panorama(panoramaPosition(17), shown: false));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pumpWidget(panorama(panoramaPosition(17)));
      await tester.pump();
      expect(left(tester), closeTo(leftAt(panoramaPosition(17)), 1e-5));
    });
  });
}
