import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'puff_motion.dart';
import 'puff_pose.dart';

/// Length of the loop every ambient motion divides into: the 4 s and 6 s
/// breaths, the z's and the sparkles all repeat within it.
const puffLoop = Duration(seconds: 12);

const _wool = Color(0xFFF8F5FF);
const _ink = Color(0xFF2C2448);
const _cheek = Color(0xFFF2A2B4);
const _spark = Color(0xFFF4B56A);
const _faceScale = .82;

/// Where Puff stands: the bottom of its legs, which it rocks and squashes
/// about.
const _feet = 52.0;

/// Draws Puff in the 150 x 150 drawing (viewBox -75 -82) of the studio's
/// direction, blending [from] into [to] by [blend]. With [motion] (the
/// lively Puff) that breath and movement replace the pose's breath.
class PuffPainter extends CustomPainter {
  PuffPainter({
    required this.from,
    required this.to,
    required this.blend,
    required this.ambient,
    this.motion,
  }) : super(repaint: Listenable.merge([blend, ambient, motion]));

  final PuffPose from;
  final PuffPose to;
  final Animation<double> blend;
  final Animation<double> ambient;
  final ValueListenable<PuffMotion>? motion;

  @override
  void paint(Canvas canvas, Size size) {
    final pose = PuffPose.lerp(
      from,
      to,
      Curves.easeInOut.transform(blend.value),
    );
    final seconds = ambient.value * puffLoop.inSeconds;
    canvas
      ..scale(size.width / 150, size.height / 150)
      ..translate(75, 82);

    final m = motion?.value ?? PuffMotion.zero;
    final rise = .5 - .5 * math.cos(2 * math.pi * seconds / 4); // 0..1 over 4 s
    final riseSlow = .5 - .5 * math.cos(2 * math.pi * seconds / 6);
    final breath = motion != null
        ? m.breath
        : pose.breathFast * rise + pose.breathSlow * riseSlow;

    canvas.save();
    canvas.translate(0, m.hop);
    canvas.save();
    canvas.translate(0, _feet);
    canvas.rotate(m.sway * math.pi / 180);
    canvas.scale(1 + m.stretchX, 1 + m.stretchY);
    canvas.translate(0, -_feet);
    canvas.translate(0, 4 * pose.squash);
    canvas.scale(1 + .04 * pose.squash, 1 - .05 * pose.squash);
    canvas.translate(0, 50);
    canvas.scale(1, 1 + breath);
    canvas.translate(0, -50);
    _body(canvas);
    canvas.translate(0, m.head);
    _head(canvas, pose.ear + m.earLeft, pose.ear + m.earRight);
    canvas.translate(0, 6);
    _face(canvas, pose);
    canvas.restore();

    _extras(canvas, pose, seconds);
    canvas.restore();
  }

  void _body(Canvas canvas) {
    final legPaint = Paint()..color = const Color(0xFF6E6390);
    for (final x in const [-22.0, -8.0, 8.0, 22.0]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 4.5, 34, 9, 18),
          const Radius.circular(4.5),
        ),
        legPaint,
      );
    }
    canvas.drawPath(
      _scallop(0, 12, 52, 38, 12, .18, .2),
      Paint()..color = _wool,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 40), width: 80, height: 16),
      Paint()..color = const Color(0xFFE6DEF8).withValues(alpha: .8),
    );
  }

  /// The ears, turned [left] and [right] degrees from their inner end, the
  /// face and the tuft.
  void _head(Canvas canvas, double left, double right) {
    final ear = Paint()..color = const Color(0xFFE9C6CC);
    for (final (side, turn) in [(-1.0, left), (1.0, right)]) {
      canvas.save();
      canvas.translate(29 * side, -2);
      canvas.rotate(28 * side * math.pi / 180);
      canvas.translate(-11 * side, 0);
      canvas.rotate(turn * side * math.pi / 180);
      canvas.translate(11 * side, 0);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: 26, height: 13),
        ear,
      );
      canvas.restore();
    }
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 2), width: 52, height: 48),
      Paint()..color = const Color(0xFFF3E7DB),
    );
    final tuft = Paint()..color = _wool;
    canvas.drawCircle(const Offset(-11, -21), 10, tuft);
    canvas.drawCircle(const Offset(2, -26), 11, tuft);
    canvas.drawCircle(const Offset(14, -20), 9, tuft);
  }

  Path _scallop(
    double cx,
    double cy,
    double rx,
    double ry,
    int n,
    double bump,
    double rot,
  ) {
    Offset at(double a, double k) =>
        Offset(cx + rx * k * math.cos(a), cy + ry * k * math.sin(a));
    final path = Path();
    final start = at(rot, 1);
    path.moveTo(start.dx, start.dy);
    for (var i = 0; i < n; i++) {
      final c = at(2 * math.pi * (i + .5) / n + rot, 1 + bump);
      final p = at(2 * math.pi * (i + 1) / n + rot, 1);
      path.quadraticBezierTo(c.dx, c.dy, p.dx, p.dy);
    }
    return path..close();
  }

  void _face(Canvas canvas, PuffPose pose) {
    const s = _faceScale;
    const ex = 14 * s;
    const ey = -4 * s;
    Paint stroke(double alpha) => Paint()
      ..color = _ink.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    Paint fill(double alpha) => Paint()..color = _ink.withValues(alpha: alpha);

    if (pose.cheeks > 0) {
      final cheek = Paint()
        ..color = _cheek.withValues(alpha: .75 * pose.cheeks);
      for (final x in const [-ex - 6 * s, ex + 6 * s]) {
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(x, ey + 9 * s),
            width: 8.4 * s,
            height: 5.2 * s,
          ),
          cheek,
        );
      }
    }

    for (final (x, eye) in [(-ex, pose.leftEye), (ex, pose.rightEye)]) {
      if (eye.dotR > .01) {
        final r = eye.dotR * s;
        canvas.drawCircle(Offset(x, ey), r, fill(1));
        canvas.drawCircle(
          Offset(x - 1.6 * s * eye.dotR / 5.2, ey - 1.8 * s * eye.dotR / 5.2),
          1.7 * s * eye.dotR / 5.2,
          Paint()..color = const Color(0xFFFFFFFF),
        );
      }
      if (eye.arcAlpha > .01) {
        final a = eye.arc;
        canvas.drawPath(
          Path()
            ..moveTo(x + a[0] * s, ey + a[1] * s)
            ..quadraticBezierTo(x, ey + a[2] * s, x + a[3] * s, ey + a[4] * s),
          stroke(eye.arcAlpha),
        );
      }
      if (eye.pupilAlpha > .01) {
        canvas.drawPath(
          Path()
            ..moveTo(x - 3 * s, ey + .2 * s)
            ..quadraticBezierTo(x, ey + 3.6 * s, x + 3 * s, ey + .2 * s)
            ..close(),
          fill(eye.pupilAlpha),
        );
      }
    }

    if (pose.brows > .01) {
      canvas.drawPath(
        Path()
          ..moveTo(-19 * s, -10 * s)
          ..lineTo(-10 * s, -13 * s)
          ..moveTo(10 * s, -13 * s)
          ..lineTo(19 * s, -10 * s),
        stroke(pose.brows),
      );
    }

    final m = pose.mouth;
    if (m.curveAlpha > .01) {
      final c = m.curve;
      canvas.drawPath(
        Path()
          ..moveTo(c[0] * s, c[1] * s)
          ..quadraticBezierTo(c[2] * s, c[3] * s, c[4] * s, c[5] * s),
        stroke(m.curveAlpha),
      );
    }
    if (m.wavyAlpha > .01) {
      canvas.drawPath(
        Path()
          ..moveTo(-6 * s, 11 * s)
          ..quadraticBezierTo(-3 * s, 8 * s, 0, 11 * s)
          ..quadraticBezierTo(3 * s, 14 * s, 6 * s, 11 * s),
        stroke(m.wavyAlpha),
      );
    }
    if (m.ovalAlpha > .01) {
      canvas.drawOval(
        Rect.fromCenter(
          center: const Offset(0, 10 * s),
          width: 2 * m.oval[0] * s,
          height: 2 * m.oval[1] * s,
        ),
        fill(m.ovalAlpha),
      );
    }
    if (m.openAlpha > .01) {
      canvas.drawPath(
        Path()
          ..moveTo(-8 * s, 6 * s)
          ..quadraticBezierTo(0, 19 * s, 8 * s, 6 * s)
          ..close(),
        fill(m.openAlpha),
      );
    }
  }

  void _extras(Canvas canvas, PuffPose pose, double seconds) {
    if (pose.zs > .01) {
      // Two z's drift up and fade, half a cycle apart.
      for (final (i, z) in [
        (0, (x: 40.0, y: -44.0, size: 16.0, alpha: 1.0)),
        (1, (x: 54.0, y: -60.0, size: 11.0, alpha: .7)),
      ]) {
        final phase = (seconds / 4 + i * .5) % 1;
        final alpha = math.sin(math.pi * phase);
        final text = TextPainter(
          text: TextSpan(
            text: 'z',
            style: TextStyle(
              fontSize: z.size,
              fontWeight: FontWeight.w700,
              color: _spark.withValues(alpha: z.alpha * alpha * pose.zs),
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        text.paint(
          canvas,
          Offset(
            z.x,
            z.y -
                14 * (phase - .5) -
                text.computeDistanceToActualBaseline(TextBaseline.alphabetic),
          ),
        );
        text.dispose();
      }
    }
    if (pose.sparkles > .01) {
      const stars = [
        (-56.0, -38.0, 7.0),
        (56.0, -26.0, 6.0),
        (44.0, -60.0, 4.5),
        (-40.0, -64.0, 4.0),
      ];
      for (final (i, (x, y, r0)) in stars.indexed) {
        final twinkle =
            .65 + .35 * math.sin(2 * math.pi * (seconds / 3 + i / 4));
        final r = r0 * twinkle;
        canvas.drawPath(
          Path()
            ..moveTo(x, y - r)
            ..quadraticBezierTo(x, y, x + r, y)
            ..quadraticBezierTo(x, y, x, y + r)
            ..quadraticBezierTo(x, y, x - r, y)
            ..quadraticBezierTo(x, y, x, y - r)
            ..close(),
          Paint()..color = _spark.withValues(alpha: pose.sparkles),
        );
      }
    }
    if (pose.drop > .01) {
      canvas.drawPath(
        Path()
          ..moveTo(44, -30)
          ..quadraticBezierTo(50, -20, 44, -16)
          ..quadraticBezierTo(38, -20, 44, -30)
          ..close(),
        Paint()
          ..color = const Color(0xFFF4B56A).withValues(alpha: .8 * pose.drop),
      );
    }
  }

  @override
  bool shouldRepaint(PuffPainter old) =>
      old.from != from ||
      old.to != to ||
      old.blend != blend ||
      old.ambient != ambient ||
      old.motion != motion;
}
