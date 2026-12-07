import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/film.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/_harness.dart';
import '_play.dart';

void main() {
  test('filmSpan eases from 0 before its start to 1 after its end', () {
    expect(filmSpan(0, 1, 2), 0);
    expect(filmSpan(1.5, 1, 2), closeTo(.5, 1e-5));
    expect(filmSpan(1.25, 1, 2, Curves.linear), .25);
    expect(filmSpan(3, 1, 2), 1);
  });

  test('the moments between two seconds are those after the first', () {
    const moments = [
      (1.0, FilmMoment.phoneRing),
      (2.0, FilmMoment.phoneRing),
      (3.0, FilmMoment.soundLands),
    ];
    expect(filmMomentsBetween(moments, 0, 1), [FilmMoment.phoneRing]);
    expect(filmMomentsBetween(moments, 1, 2.5), [FilmMoment.phoneRing]);
    expect(filmMomentsBetween(moments, 2.5, 9), [FilmMoment.soundLands]);
    expect(filmMomentsBetween(moments, 3, 9), isEmpty);
  });

  test('the frame fits the width and is centred in the height', () {
    final fit = filmFit(const Size(195, 500));
    expect(fit.scale, .5);
    expect(fit.top, 39);
    expect(
      filmPoint(const Size(390, 844), const Offset(10, 20)),
      const Offset(10, 20),
    );
    expect(
      filmPoint(const Size(195, 500), const Offset(10, 20)),
      const Offset(5, 49),
    );
  });

  group('FilmPlayer', () {
    Widget player({
      required List<String> log,
      double Function(double)? skipTo,
    }) => gnHarness(
      SizedBox(
        height: 400,
        child: FilmPlayer(
          length: const Duration(seconds: 4),
          skipTo: skipTo,
          moments: const [
            (1.0, FilmMoment.phoneRing),
            (2.5, FilmMoment.phoneRing),
            (3.5, FilmMoment.soundLands),
          ],
          onMoment: (moment) => log.add(moment.name),
          onSkip: () => log.add('skip'),
          onDone: () => log.add('done'),
          builder: (context, seconds) => TextButton(
            onPressed: () => log.add('pressed'),
            child: const Text('Go'),
          ),
        ),
      ),
    );

    testWidgets('plays its moments in time, then is done', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(player(log: log));
      await play(tester, const Duration(milliseconds: 900));
      expect(log, isEmpty);
      await play(tester, const Duration(milliseconds: 200));
      expect(log, ['phoneRing']);
      await play(tester, const Duration(seconds: 3));
      expect(log, ['phoneRing', 'phoneRing', 'soundLands', 'done']);
    });

    testWidgets('a tap skips to its end silently; what it shows works then', (
      tester,
    ) async {
      final log = <String>[];
      await tester.pumpWidget(player(log: log));
      await play(tester, const Duration(milliseconds: 1100));
      await tester.tap(find.byType(FilmPlayer));
      await tester.pump();
      expect(log, ['phoneRing', 'skip', 'done']);
      await tester.pump(const Duration(seconds: 4));
      expect(log, ['phoneRing', 'skip', 'done']);
      await tester.tap(find.text('Go'));
      expect(log.last, 'pressed');
    });

    testWidgets('a tap jumps to where skipTo says and plays on from there', (
      tester,
    ) async {
      final log = <String>[];
      await tester.pumpWidget(player(log: log, skipTo: (_) => 3));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.tap(find.byType(FilmPlayer));
      await tester.pump();
      expect(log, ['skip']);
      await play(tester, const Duration(milliseconds: 600));
      expect(log, ['skip', 'soundLands']);
      await play(tester, const Duration(milliseconds: 500));
      expect(log, ['skip', 'soundLands', 'done']);
    });

    testWidgets('moments passed while the app was away stay silent', (
      tester,
    ) async {
      final log = <String>[];
      await tester.pumpWidget(player(log: log));
      await play(tester, const Duration(milliseconds: 500));
      // One frame over three moments, as after a resume.
      await tester.pump(const Duration(milliseconds: 3200));
      expect(log, isEmpty);
      await play(tester, const Duration(milliseconds: 400));
      expect(log, ['done']);
    });
  });
}
