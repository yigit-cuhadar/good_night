import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/design/design.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/listening_ring.dart';
import 'package:good_night/core/widgets/sound_glyph.dart';
import 'package:material_ui/material_ui.dart';

typedef G = ListeningRingGeometry;

void main() {
  group('the kinds', () {
    test('sit centred on the dashed ring, the label under the lowest', () {
      expect(G.kindsWidth, G.size + G.kind);
      expect(G.kindsHeight, G.size + G.kind + G.kindGap + G.kindLabel);
    });

    test("the resting level's ring lies between Puff and the dashed ring", () {
      expect(G.resting, greaterThan(G.puff));
      expect(G.resting, lessThan(G.size));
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

  group('ListeningRing', () {
    Future<void> pump(WidgetTester tester, ListeningRing ring) =>
        tester.pumpWidget(
          MaterialApp(
            theme: gnTheme(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Center(child: ring),
          ),
        );

    testWidgets('alone before the ask, without kinds', (tester) async {
      await pump(tester, const ListeningRing());
      expect(
        tester.getSize(find.byType(ListeningRing)),
        const Size(G.size, G.size),
      );
      expect(find.text('Snoring'), findsNothing);
    });

    testWidgets('with kinds, names the four and tells which are heard', (
      tester,
    ) async {
      await pump(tester, const ListeningRing(kinds: {GnSound.noise}));
      expect(
        tester.getSize(find.byType(ListeningRing)),
        const Size(G.kindsWidth, G.kindsHeight),
      );
      for (final name in ['Snoring', 'Cough', 'Talking']) {
        expect(find.bySemanticsLabel(name), findsOneWidget);
      }
      expect(find.bySemanticsLabel('Noise, heard'), findsOneWidget);
    });
  });
}
