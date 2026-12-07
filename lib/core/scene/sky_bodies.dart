import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'scene_moon.dart';

/// The one moon and the one sun every scene draws (design/decisions.md,
/// Sky): the moon of the night's phase in the crescent's style, the sun a
/// soft glowing disc.

/// The sun's disc, also the mood slider's knob.
const sceneSun = Color(0xFFFFD9A6);

/// The top of the night sky, over the page's deep ground.
const nightSkyTop = Color(0xFF0C0920);

/// The moon's light, and the glow around the sun.
const sceneMoonlight = Color(0xFFFFE9B8);

const _crater = Color(0xFFF2D79A);

/// The lit limb's tilt.
const _tilt = 32 * math.pi / 180;

/// [moon] at [c] with radius [r]: a faint halo, the dark part barely
/// there, the lit part with its craters.
void paintMoon(
  Canvas canvas,
  Offset c,
  double r,
  SceneMoon moon, {
  double opacity = 1,
}) {
  if (opacity <= 0) return;
  canvas.saveLayer(
    Rect.fromCircle(center: c, radius: 2 * r),
    Paint()..color = Color.fromRGBO(0, 0, 0, opacity.clamp(0, 1)),
  );
  canvas.drawCircle(
    c,
    2 * r,
    Paint()
      ..shader = RadialGradient(
        colors: [
          sceneMoonlight.withValues(alpha: .16),
          sceneMoonlight.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromCircle(center: c, radius: 2 * r)),
  );
  canvas
    ..translate(c.dx, c.dy)
    ..rotate(_tilt)
    ..drawCircle(
      Offset.zero,
      r,
      Paint()..color = sceneMoonlight.withValues(alpha: .07),
    );
  final lit = moonLitPath(r, moon);
  canvas
    ..drawPath(lit, Paint()..color = sceneMoonlight)
    ..clipPath(lit);
  final crater = Paint()..color = _crater.withValues(alpha: .75);
  for (final (x, y, size) in const [
    (.36, -.3, .2),
    (-.34, .32, .15),
    (.12, .5, .1),
    (-.4, -.42, .09),
  ]) {
    canvas.drawCircle(Offset(x * r, y * r), size * r, crater);
  }
  canvas.restore();
}

/// The lit part of [moon]'s disc of radius [r] around the origin, before
/// the tilt: the limb on its lit side and the terminator, an ellipse that
/// bulges to the lit side while a crescent and to the dark side past half.
Path moonLitPath(double r, SceneMoon moon) {
  final circle = Rect.fromCircle(center: Offset.zero, radius: r);
  final path = Path()
    ..moveTo(0, -r)
    ..arcTo(circle, -math.pi / 2, moon.litOnRight ? math.pi : -math.pi, false);
  final rx = r * (1 - 2 * moon.lit).abs();
  if (rx < .01) {
    path.lineTo(0, -r);
  } else {
    final throughRight = (moon.lit < .5) == moon.litOnRight;
    path.arcTo(
      Rect.fromCenter(center: Offset.zero, width: 2 * rx, height: 2 * r),
      math.pi / 2,
      throughRight ? -math.pi : math.pi,
      false,
    );
  }
  return path..close();
}

/// The sun at [c] with radius [r] (26 in a scene): a soft glow round a
/// warm disc.
void paintSun(Canvas canvas, Offset c, double r, {double opacity = 1}) {
  if (opacity <= 0) return;
  final glow = r * 70 / 26;
  final a = opacity.clamp(0, 1).toDouble();
  canvas
    ..drawCircle(
      c,
      glow,
      Paint()
        ..shader = RadialGradient(
          colors: [
            sceneMoonlight.withValues(alpha: .55 * a),
            sceneMoonlight.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: glow)),
    )
    ..drawCircle(c, r, Paint()..color = sceneSun.withValues(alpha: a));
}
