import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/mattress_cut.dart';
import 'package:good_night/core/scene/night_tour_film.dart';
import 'package:good_night/core/scene/scene_moon.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/_harness.dart';
import '_play.dart';

void main() {
  test('the camera holds wide till 2.16 s and is in the cut by 3.6 s', () {
    expect(measuringViewAt(2.16), MattressView.wide);
    expect(measuringViewAt(3.6), MattressView.cut);
    expect(measuringViewAt(3).scale, inExclusiveRange(1, 1.9));
    expect(measuringOpenAt(2.4), 0);
    expect(measuringOpenAt(3.6), 1);
  });

  test('the sounds act pulls back to the sky by 1.4 s', () {
    expect(soundsViewAt(.28), MattressView.cut);
    expect(soundsViewAt(1.4), MattressView.sky);
  });

  test('a ring appears at 75% and has faded at 2.6 times its size', () {
    expect(phoneRingAt(-.01), isNull);
    expect(phoneRingAt(.06), (scale: .5, opacity: .75));
    final late = phoneRingAt(.95)!;
    expect(late.scale, closeTo(2.6, .01));
    expect(late.opacity, closeTo(0, .01));
    expect(phoneRingAt(.96), isNull);
  });

  test('the stages card shows 3.84-4.32 s, its lanes drawn by 8.64 s', () {
    expect(stagesCardAt(3.84).opacity, 0);
    expect(stagesCardAt(4.32).opacity, closeTo(1, 1e-5));
    expect(stagesCardAt(4.08).drawn, 0);
    expect(stagesCardAt(6.36).drawn, closeTo(.5, 1e-5));
    expect(stagesCardAt(measuringLength + .42).opacity, 1);
    expect(stagesCardAt(measuringLength + .84).opacity, closeTo(0, 1e-5));
  });

  group('soundGlyphAt', () {
    test('a sound is born small at Puff and full size in the sky', () {
      final born = soundGlyphAt(1, soundBornAt(1));
      expect(born.at, const Offset(147, 376));
      expect(born.scale, .3);
      expect(born.opacity, 0);
      final hanging = soundGlyphAt(1, soundBornAt(1) + 1.4);
      expect(hanging.at, const Offset(168, 160));
      expect(hanging.scale, 1);
      expect(hanging.opacity, 1);
    });

    test('each lands at its time on the timeline, at 72%', () {
      for (final (i, x) in [104.2, 163.5, 221.3, 274.7].indexed) {
        final landed = soundGlyphAt(i, soundLandedAt(i));
        expect(landed.at.dx, closeTo(x, .1));
        expect(landed.at.dy, 618);
        expect(landed.scale, .72);
      }
      expect(soundLandingAt(3), closeTo(10.08, 1e-5));
    });
  });

  test('captions cross-fade at their times', () {
    expect(measuringCaptionsAt(.06), [0, 0, 0]);
    expect(measuringCaptionsAt(1), [1, 0, 0]);
    expect(measuringCaptionsAt(5), [0, 1, 0]);
    expect(measuringCaptionsAt(11), [0, 0, 1]);
    expect(soundsCaptionsAt(2), [1, 0, 0]);
    expect(soundsCaptionsAt(12), [0, 0, 1]);
  });

  test('a ring from the phone twice a breath, and each landing', () {
    expect(
      nightTourMoments.map((m) => m.$1),
      orderedEquals([
        1.28,
        1.52,
        5.28,
        5.52,
        9.28,
        9.52,
        for (final at in [8.4, 9.24, 10.08, 10.92])
          closeTo(measuringLength + at, 1e-5),
      ]),
    );
  });

  group('NightTourFilm', () {
    Widget film(List<String> log) => gnHarness(
      SizedBox(
        height: 560,
        child: NightTourFilm(
          moon: const SceneMoon(lit: .5, litOnRight: true),
          onMoment: (moment) => log.add(moment.name),
          onSkip: () => log.add('skip'),
          onDone: () => log.add('done'),
        ),
      ),
      width: 390,
    );

    testWidgets('plays both acts by itself with its moments', (tester) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await play(tester, const Duration(milliseconds: 1300));
      expect(log, ['phoneRing']);
      await play(tester, const Duration(seconds: 11));
      expect(log, List.filled(6, 'phoneRing'));
      await play(tester, const Duration(milliseconds: 12200));
      expect(log, [
        ...List.filled(6, 'phoneRing'),
        ...List.filled(4, 'soundLands'),
        'done',
      ]);
    });

    testWidgets('a skip before the stages card hands over no card', (
      tester,
    ) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await play(tester, const Duration(seconds: 1));
      await tester.tap(find.byType(NightTourFilm));
      for (var i = 0; i < 10; i++) {
        await play(tester, const Duration(milliseconds: 100));
        expect(find.text('Breathing, movement'), findsNothing);
      }
    });

    testWidgets('a tap skips to the sounds, a second ends the film', (
      tester,
    ) async {
      final log = <String>[];
      await tester.pumpWidget(film(log));
      await play(tester, const Duration(milliseconds: 1400));
      await tester.tap(find.byType(NightTourFilm));
      await tester.pump();
      // The second ring, at 1.52 s, was skipped with the act.
      expect(log, ['phoneRing', 'skip']);
      await play(tester, const Duration(seconds: 2));
      expect(log, ['phoneRing', 'skip']);
      expect(find.text('The microphone hears the night, too.'), findsOneWidget);
      await tester.tap(find.byType(NightTourFilm));
      await tester.pump();
      expect(log, ['phoneRing', 'skip', 'skip', 'done']);
      // The sounds still to land stay silent.
      await play(tester, const Duration(seconds: 12));
      expect(log, ['phoneRing', 'skip', 'skip', 'done']);
    });
  });
}
