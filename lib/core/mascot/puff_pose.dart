import 'dart:ui' show lerpDouble;

/// What Puff's state looks like as plain numbers, so any two states blend
/// by interpolating them. Lengths are in the 150 x 150 drawing's units, at
/// face scale 1; the painter scales them.
enum PuffState { idle, sleepy, asleep, waking, happy, concerned, celebrating }

double _l(double a, double b, double t) => lerpDouble(a, b, t)!;

/// One eye: a dot with a highlight, a stroked curve (closed, happy, lid) and
/// the half pupil under a lid. Parts a state does not use have alpha or
/// radius 0.
class EyePose {
  const EyePose({
    this.dotR = 0,
    this.arcAlpha = 0,
    this.arc = _closedArc,
    this.pupilAlpha = 0,
  });

  /// Radius of the dot at the face's scale; the highlight is a third of it.
  final double dotR;
  final double arcAlpha;

  /// Start x, start y, control y, end x, end y, relative to the eye.
  final List<double> arc;
  final double pupilAlpha;

  static const _closedArc = [-4.5, -1.0, 3.5, 4.5, -1.0];
  static const _happyArc = [-4.5, 1.5, -5.0, 4.5, 1.5];
  static const _lid = [-5.0, -.5, -.5, 5.0, -.5];

  static const dot = EyePose(dotR: 5.2);
  static const closed = EyePose(arcAlpha: 1);
  static const happy = EyePose(arcAlpha: 1, arc: _happyArc);
  static const lidded = EyePose(arcAlpha: 1, arc: _lid, pupilAlpha: 1);
  static const squint = EyePose(arcAlpha: 1, arc: [-5.0, 0, 0, 5.0, 0]);

  static EyePose lerp(EyePose a, EyePose b, double t) => EyePose(
    dotR: _l(a.dotR, b.dotR, t),
    arcAlpha: _l(a.arcAlpha, b.arcAlpha, t),
    arc: [for (var i = 0; i < 5; i++) _l(a.arc[i], b.arc[i], t)],
    pupilAlpha: _l(a.pupilAlpha, b.pupilAlpha, t),
  );
}

/// The mouth: a stroked curve, a wavy line, a small oval or an open smile.
class MouthPose {
  const MouthPose({
    this.curveAlpha = 0,
    this.curve = _smile,
    this.wavyAlpha = 0,
    this.ovalAlpha = 0,
    this.oval = const [2.6, 3.4],
    this.openAlpha = 0,
  });

  final double curveAlpha;

  /// Start x, start y, control x, control y, end x, end y.
  final List<double> curve;
  final double wavyAlpha;
  final double ovalAlpha;

  /// Radii x, y.
  final List<double> oval;
  final double openAlpha;

  static const _smile = [-6.0, 8.0, 0.0, 13.0, 6.0, 8.0];

  static const smile = MouthPose(curveAlpha: 1);
  static const sleepy = MouthPose(ovalAlpha: 1);
  static const calm = MouthPose(
    curveAlpha: 1,
    curve: [-3.0, 10.0, 0.0, 11.5, 3.0, 10.0],
  );
  static const yawn = MouthPose(ovalAlpha: 1, oval: [3.2, 4.2]);
  static const grin = MouthPose(
    curveAlpha: 1,
    curve: [-8.0, 7.0, 0.0, 15.0, 8.0, 7.0],
  );
  static const worried = MouthPose(wavyAlpha: 1);
  static const cheer = MouthPose(openAlpha: 1);

  static MouthPose lerp(MouthPose a, MouthPose b, double t) => MouthPose(
    curveAlpha: _l(a.curveAlpha, b.curveAlpha, t),
    curve: [for (var i = 0; i < 6; i++) _l(a.curve[i], b.curve[i], t)],
    wavyAlpha: _l(a.wavyAlpha, b.wavyAlpha, t),
    ovalAlpha: _l(a.ovalAlpha, b.ovalAlpha, t),
    oval: [for (var i = 0; i < 2; i++) _l(a.oval[i], b.oval[i], t)],
    openAlpha: _l(a.openAlpha, b.openAlpha, t),
  );
}

/// A whole pose. [PuffPose.of] is the resting pose of a state; [lerp] blends
/// two, so a state change never pops.
class PuffPose {
  const PuffPose({
    this.squash = 0,
    this.breathFast = 0,
    this.breathSlow = 0,
    this.leftEye = EyePose.dot,
    this.rightEye = EyePose.dot,
    this.mouth = MouthPose.smile,
    this.cheeks = 0,
    this.brows = 0,
    this.drop = 0,
    this.zs = 0,
    this.sparkles = 0,
    this.ear = 0,
  });

  /// 0 upright, 1 the body settled and flattened.
  final double squash;

  /// How far the wool rises on the 4 s and on the 6 s breath.
  final double breathFast;
  final double breathSlow;
  final EyePose leftEye;
  final EyePose rightEye;
  final MouthPose mouth;
  final double cheeks;
  final double brows;
  final double drop;
  final double zs;
  final double sparkles;

  /// The ears' turn from their inner end, in degrees; positive lowers the
  /// tips.
  final double ear;

  static const _breath = .02;

  /// The resting pose of [state]. [lively] is Morning check-in's Puff,
  /// whose ears turn with the mood: Awful 12° lower, Great 14° higher.
  static PuffPose of(PuffState state, {bool lively = false}) {
    final pose = _of(state);
    if (!lively) return pose;
    final ear = switch (state) {
      PuffState.concerned => 12.0,
      PuffState.sleepy => 6.0,
      PuffState.happy => -8.0,
      PuffState.celebrating => -14.0,
      _ => 0.0,
    };
    return PuffPose(
      squash: pose.squash,
      breathFast: pose.breathFast,
      breathSlow: pose.breathSlow,
      leftEye: pose.leftEye,
      rightEye: pose.rightEye,
      mouth: pose.mouth,
      cheeks: pose.cheeks,
      brows: pose.brows,
      drop: pose.drop,
      zs: pose.zs,
      sparkles: pose.sparkles,
      ear: ear,
    );
  }

  static PuffPose _of(PuffState state) => switch (state) {
    PuffState.idle => const PuffPose(
      breathFast: _breath,
      cheeks: 1,
      leftEye: EyePose.dot,
      rightEye: EyePose.dot,
      mouth: MouthPose.smile,
    ),
    PuffState.sleepy => const PuffPose(
      breathFast: _breath,
      leftEye: EyePose.lidded,
      rightEye: EyePose.lidded,
      mouth: MouthPose.sleepy,
    ),
    PuffState.asleep => const PuffPose(
      squash: 1,
      breathSlow: _breath,
      leftEye: EyePose.closed,
      rightEye: EyePose.closed,
      mouth: MouthPose.calm,
      zs: 1,
    ),
    PuffState.waking => const PuffPose(
      cheeks: 1,
      leftEye: EyePose.dot,
      rightEye: EyePose.squint,
      mouth: MouthPose.yawn,
    ),
    PuffState.happy => const PuffPose(
      cheeks: 1,
      leftEye: EyePose.happy,
      rightEye: EyePose.happy,
      mouth: MouthPose.grin,
    ),
    PuffState.concerned => const PuffPose(
      brows: 1,
      drop: 1,
      leftEye: EyePose.dot,
      rightEye: EyePose.dot,
      mouth: MouthPose.worried,
    ),
    PuffState.celebrating => const PuffPose(
      cheeks: 1,
      sparkles: 1,
      leftEye: EyePose.happy,
      rightEye: EyePose.happy,
      mouth: MouthPose.cheer,
    ),
  };

  static PuffPose lerp(PuffPose a, PuffPose b, double t) => PuffPose(
    squash: _l(a.squash, b.squash, t),
    breathFast: _l(a.breathFast, b.breathFast, t),
    breathSlow: _l(a.breathSlow, b.breathSlow, t),
    leftEye: EyePose.lerp(a.leftEye, b.leftEye, t),
    rightEye: EyePose.lerp(a.rightEye, b.rightEye, t),
    mouth: MouthPose.lerp(a.mouth, b.mouth, t),
    cheeks: _l(a.cheeks, b.cheeks, t),
    brows: _l(a.brows, b.brows, t),
    drop: _l(a.drop, b.drop, t),
    zs: _l(a.zs, b.zs, t),
    sparkles: _l(a.sparkles, b.sparkles, t),
    ear: _l(a.ear, b.ear, t),
  );
}
