import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/animation.dart' show Curve, Curves;

import 'puff_pose.dart';

/// How far Puff is moved from its pose at one moment, in the 150 x 150
/// drawing's units and degrees. Motions add up.
class PuffMotion {
  const PuffMotion({
    this.hop = 0,
    this.sway = 0,
    this.stretchX = 0,
    this.stretchY = 0,
    this.breath = 0,
    this.head = 0,
    this.earLeft = 0,
    this.earRight = 0,
  });

  /// Up is negative.
  final double hop;

  /// Rocking on the feet, clockwise positive.
  final double sway;

  /// Squash on landing, added to a scale of 1 about the feet.
  final double stretchX;
  final double stretchY;

  /// How much taller the breath makes the body.
  final double breath;

  /// The head sinking, down positive.
  final double head;

  /// Each ear's turn from its inner end; positive lowers the tip.
  final double earLeft;
  final double earRight;

  static const zero = PuffMotion();

  PuffMotion operator +(PuffMotion o) => PuffMotion(
    hop: hop + o.hop,
    sway: sway + o.sway,
    stretchX: stretchX + o.stretchX,
    stretchY: stretchY + o.stretchY,
    breath: breath + o.breath,
    head: head + o.head,
    earLeft: earLeft + o.earLeft,
    earRight: earRight + o.earRight,
  );

  PuffMotion operator *(double k) => PuffMotion(
    hop: hop * k,
    sway: sway * k,
    stretchX: stretchX * k,
    stretchY: stretchY * k,
    breath: breath * k,
    head: head * k,
    earLeft: earLeft * k,
    earRight: earRight * k,
  );
}

/// A value over time: keys of (seconds, value), eased between them by
/// [curve] (in and out unless named), held before the first and after the
/// last.
class PuffKeys {
  const PuffKeys(this.keys, {this.curve = Curves.easeInOut});

  final List<(double, double)> keys;
  final Curve curve;

  double at(double t) {
    if (t <= keys.first.$1) return keys.first.$2;
    for (var i = 1; i < keys.length; i++) {
      final (t1, v1) = keys[i];
      if (t <= t1) {
        final (t0, v0) = keys[i - 1];
        final eased = curve.transform((t - t0) / (t1 - t0));
        return lerpDouble(v0, v1, eased)!;
      }
    }
    return keys.last.$2;
  }

  double get length => keys.last.$1;
}

/// One motion as keyframes; a missing track stays at rest.
class _Move {
  const _Move({
    this.hop,
    this.sway,
    this.stretchX,
    this.stretchY,
    this.head,
    this.ears,
    this.rightEarLead = 0,
  });

  final PuffKeys? hop;
  final PuffKeys? sway;
  final PuffKeys? stretchX;
  final PuffKeys? stretchY;
  final PuffKeys? head;
  final PuffKeys? ears;

  /// How far ahead the right ear runs in a loop, in seconds.
  final double rightEarLead;

  double get length => [
    for (final k in [hop, sway, stretchX, stretchY, head, ears])
      if (k != null) k.length,
  ].fold<double>(0, math.max);

  PuffMotion at(double t, {double? loop}) {
    double of(PuffKeys? k, [double lead = 0]) {
      if (k == null) return 0;
      final at = loop == null ? t + lead : (t + lead) % loop;
      return k.at(at);
    }

    return PuffMotion(
      hop: of(hop),
      sway: of(sway),
      stretchX: of(stretchX),
      stretchY: of(stretchY),
      head: of(head),
      earLeft: of(ears),
      earRight: of(ears, rightEarLead),
    );
  }
}

/// Morning check-in's lively Puff (GoodNight Studio › Puff › Mood): the
/// five moods are concerned (Awful), sleepy (Poor), idle (Okay), happy
/// (Good) and celebrating (Great); their ear turn is in [PuffPose.of].
/// Other states breathe as Okay and do not react.
abstract final class PuffMood {
  /// Seconds per breath: slow at Awful, quick at Great.
  static double breathSeconds(PuffState state) => switch (state) {
    PuffState.concerned => 6,
    PuffState.sleepy => 5,
    PuffState.happy => 3.4,
    PuffState.celebrating => 2.6,
    _ => 4,
  };

  /// A breath at [phase] 0..1: the body 3.5% taller and the ears 9° up at
  /// its top.
  static PuffMotion breathing(double phase) {
    final rise = .5 - .5 * math.cos(2 * math.pi * phase);
    return PuffMotion(
      breath: .035 * rise,
      earLeft: -9 * rise,
      earRight: -9 * rise,
    );
  }

  static const _flickLoop = 7.0;
  static const _flickLeft = PuffKeys([
    (2.0, 0),
    (2.12, -18),
    (2.26, 0),
    (2.38, -11),
    (2.52, 0),
  ]);
  static const _flickRight = PuffKeys([(5.2, 0), (5.32, -16), (5.5, 0)]);

  /// Every 7 s the left ear flicks twice, then the right once.
  static PuffMotion flick(double seconds) {
    final t = seconds % _flickLoop;
    return PuffMotion(earLeft: _flickLeft.at(t), earRight: _flickRight.at(t));
  }

  static const _reactions = {
    // A sigh: head and ears sink, the body settles.
    PuffState.concerned: _Move(
      head: PuffKeys([(0, 0), (.6, 3), (1, 3), (1.7, 0)]),
      stretchX: PuffKeys([(0, 0), (.6, .035), (1, .035), (1.7, 0)]),
      stretchY: PuffKeys([(0, 0), (.6, -.05), (1, -.05), (1.7, 0)]),
      ears: PuffKeys([(0, 0), (.6, 16), (1.1, 16), (1.9, 0)]),
    ),
    // A slump.
    PuffState.sleepy: _Move(
      head: PuffKeys([(0, 0), (.5, 2), (1.2, 0)]),
      ears: PuffKeys([(0, 0), (.5, 8), (1.3, 0)]),
    ),
    // Two nods.
    PuffState.idle: _Move(
      head: PuffKeys([(0, 0), (.15, 3), (.33, 0), (.5, 3), (.7, 0)]),
    ),
    // A small hop.
    PuffState.happy: _Move(
      hop: PuffKeys([(0, 0), (.18, -9), (.36, 0)]),
      stretchX: PuffKeys([(.36, 0), (.42, .04), (.58, 0)]),
      stretchY: PuffKeys([(.36, 0), (.42, -.05), (.58, 0)]),
      ears: PuffKeys([(0, 0), (.18, -10), (.42, 0)]),
    ),
    // A high jump and a bounce, the ears flapping.
    PuffState.celebrating: _Move(
      hop: PuffKeys([(0, 0), (.25, -20), (.5, 0), (.68, -9), (.85, 0)]),
      stretchX: PuffKeys([
        (.5, 0),
        (.55, .06),
        (.66, 0),
        (.85, 0),
        (.89, .03),
        (.98, 0),
      ]),
      stretchY: PuffKeys([
        (.5, 0),
        (.55, -.08),
        (.66, 0),
        (.85, 0),
        (.89, -.04),
        (.98, 0),
      ]),
      ears: PuffKeys([(0, 0), (.15, -22), (.5, 10), (.7, -14), (.95, 0)]),
    ),
  };

  static const _rock = PuffKeys([(0, 0), (.3, -6), (.9, 6), (1.2, 0)]);

  /// What a mood keeps doing after its reaction: loops and their lengths.
  static const _keeps = {
    // Rocks side to side, the ears swinging the other way.
    PuffState.happy: [
      (
        _Move(
          sway: _rock,
          ears: PuffKeys([(0, 0), (.3, -10), (.9, 8), (1.2, 0)]),
          rightEarLead: .6,
        ),
        1.2,
      ),
    ],
    // Bounces, landing squashed with the ears flapping, and rocks slower.
    PuffState.celebrating: [
      (
        _Move(
          hop: PuffKeys([(0, 0), (.25, -7), (.5, 0)]),
          stretchX: PuffKeys([(.5, 0), (.56, .04), (.7, 0)]),
          stretchY: PuffKeys([(.5, 0), (.56, -.05), (.7, 0)]),
          ears: PuffKeys([(0, 0), (.25, -8), (.52, 5), (.8, 0)]),
        ),
        1.1,
      ),
      (_Move(sway: PuffKeys([(0, 0), (.55, -6), (1.65, 6), (2.2, 0)])), 2.2),
    ],
  };

  /// How long a mood's reaction lasts, in seconds.
  static double reactionSeconds(PuffState state) =>
      _reactions[state]?.length ?? 0;

  /// [state] picked [since] seconds ago: its reaction, then what it keeps
  /// doing.
  static PuffMotion act(PuffState state, double since) {
    if (since < 0) return PuffMotion.zero;
    final reaction = _reactions[state];
    final length = reaction?.length ?? 0;
    if (reaction != null && since < length) return reaction.at(since);
    var motion = PuffMotion.zero;
    for (final (move, loop) in _keeps[state] ?? const <(_Move, double)>[]) {
      motion += move.at(since - length, loop: loop);
    }
    return motion;
  }
}
