import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/scene/sleep_wave.dart';

void main() {
  group('the wave', () {
    test('starts at the bed in light sleep and wakes in a deep valley', () {
      expect(sleepWaveY(0), 70);
      expect(sleepWaveY(sleepWaveWakeX), 148);
      // The first valley is the deepest.
      expect(sleepWaveY(91), 184);
      expect(sleepWaveY(91), greaterThan(sleepWaveY(sleepWaveWakeX)));
    });

    test('eases between a crest and a valley', () {
      expect(sleepWaveY(915.6), 65);
      final middle = sleepWaveY((915.6 + sleepWaveWakeX) / 2);
      expect(middle, closeTo((65 + 148) / 2, 1e-9));
    });

    test('is clamped to its box', () {
      expect(sleepWaveY(-20), sleepWaveY(0));
      expect(sleepWaveY(2000), sleepWaveY(sleepWaveSize.width));
    });

    test('runs 2 px a minute back from the wake', () {
      expect(sleepWaveX(0), sleepWaveWakeX);
      expect(sleepWaveX(30), 900);
      expect(sleepWaveX(8 * 60), 0);
    });
  });

  group('where smart wake rings', () {
    const wake = 7 * 60;

    test('30 min: at the light crest, 06:38', () {
      expect(sleepWaveRingX(const Duration(minutes: 30)), 915.6);
      expect(
        sleepWaveRingMinute(wake, const Duration(minutes: 30)),
        6 * 60 + 38,
      );
    });

    test('45 min reaches the same crest', () {
      expect(
        sleepWaveRingMinute(wake, const Duration(minutes: 45)),
        6 * 60 + 38,
      );
    });

    test('20 and 10 min: past the crest, at the window\'s start', () {
      expect(
        sleepWaveRingMinute(wake, const Duration(minutes: 20)),
        6 * 60 + 40,
      );
      expect(
        sleepWaveRingMinute(wake, const Duration(minutes: 10)),
        6 * 60 + 50,
      );
    });

    test('Off: at the wake, in the valley', () {
      expect(sleepWaveRingX(Duration.zero), sleepWaveWakeX);
      expect(sleepWaveRingMinute(wake, Duration.zero), wake);
    });

    test('across midnight for an early wake', () {
      expect(
        sleepWaveRingMinute(10, const Duration(minutes: 30)),
        24 * 60 - 12,
      );
    });
  });

  group('the hours', () {
    test('from the bed to an hour after a 07:00 wake', () {
      final hours = sleepWaveHours(7 * 60);
      expect(hours.first, (0.0, 23 * 60));
      expect(hours[1], (120.0, 0));
      expect(hours.last, (1080.0, 8 * 60));
      expect(hours, hasLength(10));
    });

    test('off the hour for a 06:45 wake', () {
      final hours = sleepWaveHours(6 * 60 + 45);
      expect(hours.first, (30.0, 23 * 60));
      expect(hours.last, (990.0, 7 * 60));
    });
  });

  group('the acts', () {
    test('the night runs 444 px from the bed until the show takes over', () {
      expect(SleepWaveFrame.night(0).camera, (x: 87.0, y: 360.0, scale: 1.0));
      expect(
        SleepWaveFrame.night(sleepWaveNightLength / 2).camera.x,
        closeTo(-135, 1e-9),
      );
      expect(SleepWaveFrame.night(sleepWaveNightLength).camera.x, -357);
      expect(SleepWaveFrame.night(3).legend, 1);
    });

    test('the show leaves at about the speed the night arrives with', () {
      // The night runs 55.5 px a second; an ease-in from rest would cover
      // under 10 px in the show's first half second.
      final run =
          SleepWaveFrame.show(0).camera.x - SleepWaveFrame.show(.5).camera.x;
      expect(run, inInclusiveRange(24, 40));
    });

    test('the show glides on and in from where the night stopped', () {
      expect(SleepWaveFrame.show(0).camera, (x: -357.0, y: 360.0, scale: 1.0));
      expect(SleepWaveFrame.show(6.08).camera, (
        x: -1137.0,
        y: 240.0,
        scale: 1.5,
      ));
      expect(SleepWaveFrame.show(.2).legend, closeTo(.5, 1e-9));
      expect(SleepWaveFrame.show(.4).legend, 0);
    });

    test('the plain alarm shows from 5.52 s to 8.56 s', () {
      expect(SleepWaveFrame.show(5.5).whatIf, 0);
      expect(SleepWaveFrame.show(6).whatIf, 1);
      expect(SleepWaveFrame.show(8.56).whatIf, 0);
    });

    test('the curtain opens 8.64 to 9.92 s, the marker rides to 11.52 s', () {
      expect(SleepWaveFrame.show(8.64).curtain, 0);
      expect(SleepWaveFrame.show(9.28).curtain, closeTo(.5, 1e-3));
      expect(SleepWaveFrame.show(9.92).curtain, 1);
      expect(SleepWaveFrame.show(9.5).marker, 0);
      expect(SleepWaveFrame.show(10.52).travel, closeTo(.5, 1e-9));
      expect(SleepWaveFrame.show(11.52).travel, 1);
    });

    test('dawn: rings, sun, glow, sky and Puff awake by their times', () {
      final before = SleepWaveFrame.show(11.2);
      expect(
        [before.rings, before.sun, before.glow, before.dawn, before.awake],
        [0, 0, 0, 0, false],
      );
      final after = SleepWaveFrame.show(sleepWaveShowLength);
      expect(
        [after.rings, after.sun, after.glow, after.dawn, after.awake],
        [1, 1, 1, 1, true],
      );
      expect(SleepWaveFrame.show(11.9).awake, isFalse);
      expect(SleepWaveFrame.show(11.92).awake, isTrue);
    });

    test('the choice holds the dawn; Off sinks the sun and wakes groggy', () {
      final smart = SleepWaveFrame.choice(1);
      expect([smart.sun, smart.rings, smart.awake], [1, 1, true]);
      final off = SleepWaveFrame.choice(0);
      expect([off.sun, off.rings, off.awake, off.dawn], [0, 0, false, 1]);
    });
  });

  group('beats', () {
    test('each beat plays once, at its time', () {
      expect(sleepWaveBeats(0, 5.5), isEmpty);
      expect(sleepWaveBeats(5.5, 5.52), [SleepWaveBeat.hardRing]);
      expect(sleepWaveBeats(5.52, 5.6), isEmpty);
      expect(sleepWaveBeats(8.6, 12), [
        SleepWaveBeat.dawnCurtain,
        SleepWaveBeat.puffWakes,
      ]);
    });
  });

  group('captions and loops', () {
    test('a caption fades in, holds and fades out', () {
      expect(sleepWaveCaption(0, .06, 3.36, .18), 0);
      expect(sleepWaveCaption(.15, .06, 3.36, .18), closeTo(.5, 1e-9));
      expect(sleepWaveCaption(2, .06, 3.36, .18), 1);
      expect(sleepWaveCaption(3.54, .06, 3.36, .18), 0);
      expect(sleepWaveCaption(60, 12.24, null, .24), 1);
    });

    test('the deep valleys glow 0.8 to 0.35 every 4 s', () {
      expect(sleepWaveDeepGlow(0), closeTo(.8, 1e-9));
      expect(sleepWaveDeepGlow(2), closeTo(.35, 1e-9));
      expect(sleepWaveDeepGlow(4), closeTo(.8, 1e-9));
    });

    test('a crest ring grows from 0.7 to 2.3 and fades every 2.4 s', () {
      expect(sleepWavePulse(0), (.7, .7));
      final (grown, faded) = sleepWavePulse(2.4 - 1e-9);
      expect(grown, closeTo(2.3, 1e-3));
      expect(faded, closeTo(0, 1e-3));
      expect(sleepWavePulse(2.4), sleepWavePulse(0));
    });
  });
}
