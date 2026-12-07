import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/widgets/listening_ring.dart';

typedef G = ListeningRingGeometry;

void main() {
  group('the level ring', () {
    test("sits at Puff's edge at 30 dB and on the dashed ring at 90", () {
      expect(G.levelDiameter(30), G.puffEdge);
      expect(G.levelDiameter(90), G.size);
    });

    test("grows evenly between, as the studio's figures draw it", () {
      expect(G.levelDiameter(34), closeTo(143, 1));
      expect(G.levelDiameter(42), closeTo(166, 1));
      expect(G.levelDiameter(68), closeTo(238, 1));
    });

    test('stays within Puff and the dashed ring', () {
      expect(G.levelDiameter(0), G.puffEdge);
      expect(G.levelDiameter(120), G.size);
    });

    test("is wider than Puff and fits the component's width", () {
      expect(G.puffEdge, greaterThan(G.puff));
      expect(G.readoutTop, greaterThanOrEqualTo(G.size));
      expect(G.height, greaterThan(G.readoutTop));
    });
  });

  group('the pulses', () {
    test('grow from 70 % to 230 % and fade out', () {
      final start = G.pulseAt(0, 0);
      expect(start.scale, closeTo(.7, 1e-9));
      expect(start.opacity, closeTo(.7, 1e-9));
      final end = G.pulseAt(0, .999999);
      expect(end.scale, closeTo(2.3, 1e-4));
      expect(end.opacity, closeTo(0, 1e-4));
    });

    test('each a third of the loop, 0.8 s, after the one before', () {
      final third = 800 / G.pulseLoop.inMilliseconds;
      expect(G.pulseAt(1, third).scale, closeTo(.7, 1e-9));
      expect(G.pulseAt(2, 2 * third).scale, closeTo(.7, 1e-9));
      expect(G.pulseAt(1, .5), G.pulseAt(0, .5 - third));
    });

    test('ease out: most of the growth comes first', () {
      expect(G.pulseAt(0, .5).scale, greaterThan(1.5));
    });
  });
}
