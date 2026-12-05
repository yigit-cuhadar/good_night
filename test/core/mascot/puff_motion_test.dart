import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/mascot/puff_motion.dart';
import 'package:good_night/core/mascot/puff_pose.dart';

Matcher near(num value) => closeTo(value, 1e-3);

void main() {
  group('PuffKeys', () {
    const keys = PuffKeys([(1, 0), (2, 10), (4, -10)]);

    test('holds before the first key and after the last', () {
      expect(keys.at(0), 0);
      expect(keys.at(5), -10);
      expect(keys.length, 4);
    });

    test('eases in and out between keys', () {
      expect(keys.at(2), 10);
      expect(keys.at(1.5), closeTo(5, 1e-9));
      expect(keys.at(1.1), lessThan(1));
      expect(keys.at(3), closeTo(0, 1e-9));
    });
  });

  group('PuffPose.of', () {
    test('turns the lively ears with the mood', () {
      final ears = [
        for (final state in [
          PuffState.concerned,
          PuffState.sleepy,
          PuffState.idle,
          PuffState.happy,
          PuffState.celebrating,
        ])
          PuffPose.of(state, lively: true).ear,
      ];
      expect(ears, [12, 6, 0, -8, -14]);
    });

    test('keeps the ears still elsewhere', () {
      for (final state in PuffState.values) {
        expect(PuffPose.of(state).ear, 0);
      }
    });

    test('blends the ear turn', () {
      final pose = PuffPose.lerp(
        PuffPose.of(PuffState.concerned, lively: true),
        PuffPose.of(PuffState.celebrating, lively: true),
        .5,
      );
      expect(pose.ear, closeTo(-1, 1e-9));
    });
  });

  group('PuffMood', () {
    test('breathes slow at Awful and quick at Great', () {
      expect(PuffMood.breathSeconds(PuffState.concerned), near(6));
      expect(PuffMood.breathSeconds(PuffState.idle), near(4));
      expect(PuffMood.breathSeconds(PuffState.celebrating), near(2.6));
      expect(PuffMood.breathSeconds(PuffState.asleep), near(4));
    });

    test('a breath lifts the body 3.5% and the ears 9° at its top', () {
      final top = PuffMood.breathing(.5);
      expect(top.breath, closeTo(.035, 1e-9));
      expect((top.earLeft, top.earRight), (-9, -9));
      expect(PuffMood.breathing(0).breath, near(0));
    });

    test('flicks the left ear twice, then the right, every 7 s', () {
      expect(PuffMood.flick(1).earLeft, near(0));
      expect(PuffMood.flick(2.12).earLeft, near(-18));
      expect(PuffMood.flick(2.38).earLeft, near(-11));
      expect(PuffMood.flick(5.32).earRight, near(-16));
      expect(PuffMood.flick(7 + 2.12).earLeft, near(-18));
      expect(PuffMood.flick(2.12).earRight, near(0));
    });

    test('each mood reacts, then rests or keeps moving', () {
      final awful = PuffMood.act(PuffState.concerned, .8);
      expect((awful.head, awful.earLeft), (3, 16));
      expect(PuffMood.act(PuffState.sleepy, .5).head, near(2));
      expect(PuffMood.act(PuffState.idle, .15).head, near(3));
      expect(PuffMood.act(PuffState.happy, .18).hop, near(-9));
      final great = PuffMood.act(PuffState.celebrating, .25);
      expect(great.hop, near(-20));
      expect(PuffMood.act(PuffState.celebrating, .55).stretchY, -.08);
      for (final state in [
        PuffState.concerned,
        PuffState.sleepy,
        PuffState.idle,
      ]) {
        final rest = PuffMood.act(state, 10);
        expect((rest.hop, rest.sway, rest.head, rest.earLeft), (0, 0, 0, 0));
      }
    });

    test('nothing happens before a pick or for other states', () {
      expect(PuffMood.act(PuffState.celebrating, -1).hop, near(0));
      expect(PuffMood.reactionSeconds(PuffState.asleep), near(0));
      expect(PuffMood.act(PuffState.asleep, 3).sway, near(0));
    });

    test('Good rocks every 1.2 s, the right ear half a beat ahead', () {
      final after = PuffMood.reactionSeconds(PuffState.happy);
      final rock = PuffMood.act(PuffState.happy, after + .3);
      expect(rock.sway, near(-6));
      expect(rock.earLeft, near(-10));
      expect(rock.earRight, near(8));
      expect(PuffMood.act(PuffState.happy, after + 1.5).sway, near(-6));
    });

    test('Great bounces every 1.1 s and rocks every 2.2 s', () {
      final after = PuffMood.reactionSeconds(PuffState.celebrating);
      expect(PuffMood.act(PuffState.celebrating, after + .25).hop, near(-7));
      expect(PuffMood.act(PuffState.celebrating, after + 1.35).hop, near(-7));
      expect(PuffMood.act(PuffState.celebrating, after + 1.65).sway, near(6));
    });

    test('motions add and scale', () {
      const a = PuffMotion(hop: -2, earLeft: 4);
      final sum = a + a * .5;
      expect((sum.hop, sum.earLeft, sum.sway), (-3, 6, 0));
    });
  });
}
