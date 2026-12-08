import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/opening_film.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/_harness.dart';

void main() {
  test('the dark lifts from 1.2 s to 2.8 s', () {
    expect(openingDarkAt(1.2), 1);
    expect(openingDarkAt(2), allOf(greaterThan(0), lessThan(1)));
    expect(openingDarkAt(2.8), closeTo(0, 1e-5));
  });

  test('the hills come out of the dusk ground 2.75-3.45 s', () {
    expect(hillsVeilAt(2.75), openingDusk.colors.last);
    expect(hillsVeilAt(3.1).a, allOf(greaterThan(0), lessThan(1)));
    expect(hillsVeilAt(3.45).a, closeTo(0, 1e-5));
  });

  test('Puff appears in place from 3.0 s, rising 6 px from 90%', () {
    final hidden = openingPuffAt(3);
    expect((hidden.opacity, hidden.rise, hidden.scale), (0, 6, .9));
    final shown = openingPuffAt(3.7);
    expect(shown.opacity, closeTo(1, 1e-5));
    expect(shown.rise, closeTo(0, 1e-5));
    expect(shown.scale, closeTo(1, 1e-5));
  });

  test('the wordmark forms from 3.2 s to 4.4 s', () {
    final hidden = wordmarkAt(3.2);
    expect((hidden.opacity, hidden.blur, hidden.spacing), (0, 10, .2));
    final formed = wordmarkAt(4.4);
    expect(formed.opacity, closeTo(1, 1e-5));
    expect(formed.blur, closeTo(0, 1e-5));
    expect(formed.spacing, closeTo(-.01, 1e-5));
  });

  test('the subtitle comes 3.7-4.4 s, the buttons 4.2-4.9 s', () {
    expect(openingTextAt(3.7).subtitle, 0);
    expect(openingTextAt(4.4).subtitle, closeTo(1, 1e-5));
    expect(openingTextAt(4.2).actions, 0);
    expect(openingTextAt(4.9).actions, closeTo(1, 1e-5));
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
          onDone: () => log.add('done'),
        ),
      ),
      width: 390,
    );

    testWidgets('plays 4.9 s by itself, then its buttons work', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await tester.pump(const Duration(milliseconds: 4800));
      expect(log, isEmpty);
      await tester.pump(const Duration(milliseconds: 200));
      expect(log, ['done']);
      await tester.pump();
      await tester.tap(find.text('Get started'));
      expect(log, ['done', 'started']);
    });

    testWidgets('Get started does nothing at 2 s', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await tester.pump(const Duration(seconds: 2));
      await tester.tap(find.text('Get started'), warnIfMissed: false);
      await tester.pump();
      expect(log, isEmpty);
      await tester.pump(const Duration(seconds: 3));
      expect(log, ['done']);
    });

    testWidgets('a tap does nothing to it', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.byType(OpeningFilm), warnIfMissed: false);
      await tester.pump();
      expect(log, isEmpty);
      await tester.pump(const Duration(milliseconds: 4000));
      expect(log, ['done']);
    });
  });
}
