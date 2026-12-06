import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'scene_phase.dart';

/// Length of the loop the moving bits divide into.
const sceneLoop = Duration(seconds: 60);

/// The dawn sun's disc, also the mood slider's knob.
const sceneSun = Color(0xFFFFD9A6);

class _Sky {
  const _Sky(this.colors, this.stops, this.hills);

  final List<Color> colors;
  final List<double> stops;
  final List<Color> hills;
}

const _skies = {
  ScenePhase.night: _Sky(
    [Color(0xFF100C2A), Color(0xFF291D58), Color(0xFF45307A)],
    [0, .55, 1],
    [Color(0xFF2C2060), Color(0xFF22184C), Color(0xFF170F37)],
  ),
  ScenePhase.dusk: _Sky(
    [Color(0xFF2A1C55), Color(0xFF8A4D7A), Color(0xFFEC946D)],
    [0, .55, 1],
    [Color(0xFF4A2C6E), Color(0xFF3A2259), Color(0xFF2A1843)],
  ),
  ScenePhase.dawn: _Sky(
    [Color(0xFF2E3A7A), Color(0xFF9088C4), Color(0xFFF6BC90)],
    [0, .55, 1],
    [Color(0xFF5C5293), Color(0xFF4A417F), Color(0xFF383068)],
  ),
  ScenePhase.day: _Sky([Color(0xFF78B4E4), Color(0xFFD3ECF8)], [0, 1], [
    Color(0xFF93CBA1),
    Color(0xFF76B488),
    Color(0xFF5D9C72),
  ]),
};

/// The layers of one phase that do not move: sky, moon, sun, clouds, hills.
/// Repaints only when the phase or the size changes.
class SceneBackdropPainter extends CustomPainter {
  const SceneBackdropPainter(this.phase);

  final ScenePhase phase;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final sky = _skies[phase]!;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: sky.colors,
          stops: sky.stops,
        ).createShader(Offset.zero & size),
    );
    switch (phase) {
      case ScenePhase.night:
        _glowDisc(canvas, Offset(w - 86, 70), 60, 24, const Color(0xFFFFE9B8));
        final crater = Paint()..color = const Color(0xFFF2D79A);
        canvas.drawCircle(Offset(w - 78, 64), 5, crater);
        canvas.drawCircle(Offset(w - 94, 78), 3.5, crater);
      case ScenePhase.dusk:
        canvas.drawCircle(
          Offset(w * .3, h * .70),
          34,
          Paint()..color = const Color(0xFFF8C27C),
        );
      case ScenePhase.dawn:
        _glowDisc(
          canvas,
          Offset(w * .72, h * .64),
          70,
          26,
          const Color(0xFFFFE9B8),
          core: sceneSun,
        );
      case ScenePhase.day:
        _cloud(canvas, 70, 54, 1);
        _cloud(canvas, 260, 86, .8);
    }
    final hills = sky.hills;
    _hill(canvas, w, h, h * .70, 22, .4, 2.2, hills[0]);
    _hill(canvas, w, h, h * .80, 16, 2.1, 1.6, hills[1]);
    _hill(canvas, w, h, h * .90, 10, 4.0, 2.8, hills[2]);
  }

  @override
  bool shouldRepaint(SceneBackdropPainter old) => old.phase != phase;
}

void _glowDisc(
  Canvas canvas,
  Offset c,
  double glow,
  double r,
  Color color, {
  Color? core,
}) {
  canvas.drawCircle(
    c,
    glow,
    Paint()
      ..shader = RadialGradient(
        colors: [color.withValues(alpha: .55), color.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: c, radius: glow)),
  );
  canvas.drawCircle(c, r, Paint()..color = core ?? color);
}

/// Sleep mode's moon: a crescent, so it never reads as the sun, with a
/// faint halo that barely lights the sky.
void _crescent(Canvas canvas, Offset c) {
  const r = 22.0;
  const color = Color(0xFFFFE9B8);
  canvas.drawCircle(
    c,
    44,
    Paint()
      ..shader = RadialGradient(
        colors: [color.withValues(alpha: .16), color.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: c, radius: 44)),
  );
  canvas
    ..saveLayer(Rect.fromCircle(center: c, radius: r + 1), Paint())
    ..drawCircle(c, r, Paint()..color = color)
    ..drawCircle(
      c + const Offset(-r * .5, -r * .32),
      r * .86,
      Paint()..blendMode = BlendMode.clear,
    )
    ..restore();
}

void _cloud(Canvas canvas, double x, double y, double scale) {
  canvas
    ..saveLayer(null, Paint()..color = const Color(0xE6FFFFFF))
    ..translate(x, y)
    ..scale(scale);
  final white = Paint()..color = const Color(0xFFFFFFFF);
  canvas
    ..drawCircle(Offset.zero, 16, white)
    ..drawCircle(const Offset(18, 4), 12, white)
    ..drawCircle(const Offset(-18, 5), 11, white)
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-28, 4, 56, 12),
        const Radius.circular(6),
      ),
      white,
    )
    ..restore();
}

void _hill(
  Canvas canvas,
  double w,
  double h,
  double base,
  double amp,
  double phase,
  double freq,
  Color color,
) {
  final path = Path()..moveTo(0, h);
  for (var x = 0.0; x <= w + 10; x += 10) {
    final y =
        base -
        amp *
            (.6 * math.sin(x / w * math.pi * freq + phase) +
                .4 * math.sin(x / w * math.pi * freq * 2.3 + phase * 1.7));
    path.lineTo(x, y);
  }
  path
    ..lineTo(w, h)
    ..close();
  canvas.drawPath(path, Paint()..color = color);
}

/// Sleep mode's scene: the night at [rise] 0, still (no fireflies, the
/// stars not twinkling); towards 1 the moon sets, the sky warms and the sun
/// rises over the hills, ending on dawn.
class SceneRisePainter extends CustomPainter {
  SceneRisePainter(this.rise) : super(repaint: rise);

  final Animation<double> rise;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final t = rise.value;
    final night = _skies[ScenePhase.night]!;
    final dawn = _skies[ScenePhase.dawn]!;
    Color mix(List<Color> a, List<Color> b, int i) =>
        Color.lerp(a[i], b[i], t)!;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            for (var i = 0; i < 3; i++) mix(night.colors, dawn.colors, i),
          ],
          stops: night.stops,
        ).createShader(Offset.zero & size),
    );
    final star = Paint();
    for (final s in _stars) {
      final alpha = s.o * .8 * (1 - t);
      if (alpha <= 0) continue;
      canvas.drawCircle(
        Offset(6 + s.u * (w - 12), 6 + s.v * (h * .6 - 6)),
        s.r,
        star..color = const Color(0xFFFFF4D8).withValues(alpha: alpha),
      );
    }
    // The moon sinks behind the hills in the first two thirds.
    final set = Curves.easeIn.transform((t / .67).clamp(0, 1));
    final moon = Offset(w - 86 + 26 * set, 70 + (h * .78 - 70) * set);
    canvas.saveLayer(
      null,
      Paint()..color = Color.fromRGBO(0, 0, 0, 1 - .6 * set),
    );
    _crescent(canvas, moon);
    canvas.restore();
    // The sun comes up in the last two thirds.
    final up = Curves.easeOut.transform(((t - .33) / .67).clamp(0, 1));
    if (up > 0) {
      _glowDisc(
        canvas,
        Offset(w * .72, h * .64 + h * .38 * (1 - up)),
        70,
        26,
        const Color(0xFFFFE9B8),
        core: sceneSun,
      );
    }
    final hills = [for (var i = 0; i < 3; i++) mix(night.hills, dawn.hills, i)];
    _hill(canvas, w, h, h * .70, 22, .4, 2.2, hills[0]);
    _hill(canvas, w, h, h * .80, 16, 2.1, 1.6, hills[1]);
    _hill(canvas, w, h, h * .90, 10, 4.0, 2.8, hills[2]);
  }

  @override
  bool shouldRepaint(SceneRisePainter old) => old.rise != rise;
}

class _Star {
  const _Star(this.u, this.v, this.r, this.o, this.period, this.offset);

  final double u;
  final double v;
  final double r;
  final double o;
  final double period;
  final double offset;
}

class _Firefly {
  const _Firefly(this.u, this.v, this.driftX, this.driftY, this.pulse, this.o);

  final double u;
  final double v;
  final double driftX;
  final double driftY;
  final double pulse;
  final double o;
}

// Periods divide the 60 s loop, so the motion repeats without a jump.
const _starPeriods = [4.0, 5.0, 6.0, 10.0, 12.0];
const _driftPeriods = [12.0, 15.0, 20.0, 30.0];
const _pulsePeriods = [5.0, 6.0, 10.0];

const _nightStars = 40;
const _duskStars = 16;

/// The same stars every time: seeded, positions as fractions of the box.
final _stars = () {
  final rnd = math.Random(7);
  return [
    for (var i = 0; i < _nightStars; i++)
      _Star(
        rnd.nextDouble(),
        rnd.nextDouble(),
        .6 + rnd.nextDouble() * 1.1,
        .35 + rnd.nextDouble() * .6,
        _starPeriods[rnd.nextInt(_starPeriods.length)],
        rnd.nextDouble(),
      ),
  ];
}();

final _fireflies = () {
  final rnd = math.Random(11);
  return [
    for (var i = 0; i < 9; i++)
      _Firefly(
        rnd.nextDouble(),
        rnd.nextDouble(),
        _driftPeriods[rnd.nextInt(_driftPeriods.length)],
        _driftPeriods[rnd.nextInt(_driftPeriods.length)],
        _pulsePeriods[rnd.nextInt(_pulsePeriods.length)],
        rnd.nextDouble(),
      ),
  ];
}();

double _starWeight(ScenePhase phase, int i) => switch (phase) {
  ScenePhase.night => 1,
  ScenePhase.dusk => i < _duskStars ? 1 : 0,
  _ => 0,
};

double _fireflyWeight(ScenePhase phase) => phase == ScenePhase.night ? 1 : 0;

/// Whether [phase] has stars or fireflies, so anything to animate.
bool sceneHasLife(ScenePhase phase) =>
    phase == ScenePhase.night || phase == ScenePhase.dusk;

/// The twinkling stars and drifting fireflies, blended from [from] to [to]
/// by [fade]. Light enough to repaint every frame.
class SceneLifePainter extends CustomPainter {
  SceneLifePainter({
    required this.from,
    required this.to,
    required this.fade,
    required this.ambient,
  }) : super(repaint: Listenable.merge([fade, ambient]));

  final ScenePhase from;
  final ScenePhase to;
  final Animation<double> fade;
  final Animation<double> ambient;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final t = fade.value;
    final seconds = ambient.value * sceneLoop.inSeconds;
    double wave(double period, double offset) =>
        math.sin(2 * math.pi * (seconds / period + offset));

    final star = Paint();
    for (final (i, s) in _stars.indexed) {
      final weight = _starWeight(from, i) * (1 - t) + _starWeight(to, i) * t;
      if (weight == 0) continue;
      final twinkle = .6 + .4 * wave(s.period, s.offset);
      canvas.drawCircle(
        Offset(6 + s.u * (w - 12), 6 + s.v * (h * .6 - 6)),
        s.r,
        star
          ..color = const Color(0xFFFFF4D8)
              .withValues(alpha: (s.o * twinkle * weight).clamp(0, 1)),
      );
    }

    final weight = _fireflyWeight(from) * (1 - t) + _fireflyWeight(to) * t;
    if (weight == 0) return;
    final glow = Paint();
    final core = Paint();
    for (final f in _fireflies) {
      final pulse = .5 + .5 * wave(f.pulse, f.o);
      final c = Offset(
        20 + f.u * (w - 40) + 7 * wave(f.driftX, f.o),
        h * .68 + f.v * h * .22 + 5 * wave(f.driftY, f.u),
      );
      canvas
        ..drawCircle(
          c,
          6,
          glow
            ..color = const Color(0xFFF4B56A)
                .withValues(alpha: .18 * (.4 + .6 * pulse) * weight),
        )
        ..drawCircle(
          c,
          1.8,
          core
            ..color = const Color(0xFFFFD48A)
                .withValues(alpha: (.45 + .55 * pulse) * weight),
        );
    }
  }

  @override
  bool shouldRepaint(SceneLifePainter old) =>
      old.from != from ||
      old.to != to ||
      old.fade != fade ||
      old.ambient != ambient;
}
