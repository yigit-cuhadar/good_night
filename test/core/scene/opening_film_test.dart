import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/mascot/puff.dart';
import 'package:good_night/core/scene/firefly_wordmark.dart';
import 'package:good_night/core/scene/opening_film.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/_harness.dart';

void main() {
  group('fireflyAt', () {
    test('a firefly fades in in the garden from 0.1 s', () {
      expect(fireflyAt(0, .1).opacity, 0);
      expect(fireflyAt(0, .1).at, const Offset(112.6, 649.1));
      expect(fireflyAt(0, .4).opacity, 1);
    });

    test('the last is fully lit at 0.92 s', () {
      expect(fireflyAt(13, .9).opacity, lessThan(1));
      expect(fireflyAt(13, .92).opacity, closeTo(1, 1e-5));
    });

    test('they hold their line 3.2-4.0 s and settle in the ring by 5.2 s', () {
      expect(fireflyAt(0, 3.2).at, const Offset(86, 190));
      expect(fireflyAt(0, 4).at, const Offset(86, 190));
      expect(fireflyAt(0, 4).opacity, closeTo(.9, 1e-5));
      final settled = fireflyAt(3, 5.2);
      expect(settled.at.dx, closeTo(fireflyRing(3).dx, 1e-5));
      expect(settled.at.dy, closeTo(fireflyRing(3).dy, 1e-5));
      expect(settled.opacity, closeTo(.8, 1e-5));
    });

    test('the ring is the studio’s', () {
      expect(fireflyRing(0), const Offset(347, 188));
      expect(fireflyRing(1).dx, closeTo(331.9, .05));
      expect(fireflyRing(1).dy, closeTo(214.9, .05));
      expect(fireflyRing(7).dx, closeTo(43, .05));
    });
  });

  test('the wordmark forms from 3.0 s to 4.2 s', () {
    final hidden = wordmarkAt(3);
    expect((hidden.opacity, hidden.blur, hidden.spacing), (0, 10, .2));
    final formed = wordmarkAt(4.2);
    expect(formed.opacity, closeTo(1, 1e-5));
    expect(formed.blur, closeTo(0, 1e-5));
    expect(formed.spacing, closeTo(-.01, 1e-5));
  });

  test('each breeze stroke follows the one before by 0.3 s', () {
    expect(breezeAt(0, 1.9).opacity, 0);
    expect(breezeAt(0, 2.2), (x: -60.0, opacity: .5));
    expect(breezeAt(0, 3).x, closeTo(120, 1e-5));
    expect(breezeAt(1, 2.5), (x: -60.0, opacity: .5));
    expect(breezeAt(2, 4.4).x, closeTo(300, 1e-5));
    expect(breezeAt(0, 4.2).opacity, 0);
  });

  test('Puff rides in from 2.1 s, home by 5.0 s and happy from 4.65 s', () {
    expect(openingPuffAt(2).opacity, 0);
    final arriving = openingPuffAt(2.2);
    expect(arriving.offset, const Offset(-330, -70));
    expect(arriving.turn, -14);
    expect(arriving.opacity, closeTo(1, 1e-5));
    expect(openingPuffAt(4.6).state, PuffState.idle);
    expect(openingPuffAt(4.7).state, PuffState.happy);
    expect(openingPuffAt(5).offset, Offset.zero);
  });

  test('the subtitle comes 4.8-5.5 s, the buttons 5.6-6.3 s', () {
    expect(openingTextAt(4.8).subtitle, 0);
    expect(openingTextAt(5.5).subtitle, closeTo(1, 1e-5));
    expect(openingTextAt(5.6).actions, 0);
    expect(openingTextAt(6.3).actions, closeTo(1, 1e-5));
    expect(openingTextAt(1).skipHint, 1);
    expect(openingTextAt(5.35).skipHint, closeTo(0, 1e-5));
  });

  group('OpeningFilm', () {
    Widget film(List<String> log) => gnHarness(
      SizedBox(
        height: 560,
        child: OpeningFilm(
          subtitle: const Text('Sleep, gently measured'),
          actions: TextButton(
            onPressed: () => log.add('started'),
            child: const Text('Get started'),
          ),
          onSkip: () => log.add('skip'),
          onDone: () => log.add('done'),
        ),
      ),
      width: 390,
    );

    testWidgets('plays 6.3 s by itself, then its buttons work', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await tester.pump(const Duration(milliseconds: 6200));
      expect(log, isEmpty);
      await tester.pump(const Duration(milliseconds: 200));
      expect(log, ['done']);
      await tester.pump();
      await tester.tap(find.text('Get started'));
      expect(log, ['done', 'started']);
    });

    testWidgets('a tap jumps to the settled frame', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.byType(OpeningFilm));
      await tester.pump();
      expect(log, ['skip', 'done']);
      await tester.pump();
      await tester.tap(find.text('Get started'));
      expect(log, ['skip', 'done', 'started']);
    });
  });
}
