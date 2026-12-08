import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'scene_moon.dart';
import 'scene_phase.dart';
import 'sky_bodies.dart';

/// Length of the loop the moving bits divide into.
const sceneLoop = Duration(seconds: 60);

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
  ScenePhase.firstLight: _Sky(
    [
      Color(0xFF15113A),
      Color(0xFF2F2868),
      Color(0xFF7A5F98),
      Color(0xFFE8A47E),
    ],
    [0, .5, .82, 1],
    [Color(0xFF3B3275), Color(0xFF2F2862), Color(0xFF221C4C)],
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

/// The night sky's colours, top to bottom at [nightSkyStops], and its
/// hills, back to front.
List<Color> get nightSkyColors => _skies[ScenePhase.night]!.colors;
List<double> get nightSkyStops => _skies[ScenePhase.night]!.stops;
List<Color> get nightHills => _skies[ScenePhase.night]!.hills;

/// Where the moon stands at [arc] (0 to 1) on a path from [left] to
/// [right] across, rising from [base] to [top] at the middle.
Offset _onArc(
  double arc, {
  required double left,
  required double right,
  required double top,
  required double base,
}) => Offset(
  left + (right - left) * arc,
  base - (base - top) * math.sin(math.pi * arc),
);

/// The layers of one phase that do not move: sky, moon, sun, clouds, hills.
/// At night [moon] stands [arc] of the way across the sky. Repaints only
/// when one of them or the size changes.
class SceneBackdropPainter extends CustomPainter {
  const SceneBackdropPainter(
    this.phase, {
    required this.moon,
    required this.arc,
  });

  final ScenePhase phase;
  final SceneMoon moon;
  final double arc;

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
        final at = _onArc(
          arc,
          left: w * .1,
          right: w * .9,
          top: 64,
          base: h * .62,
        );
        paintMoon(canvas, at, 22, moon);
      case ScenePhase.dusk:
        paintSun(canvas, Offset(w * .3, h * .70), 26);
      case ScenePhase.firstLight:
        _horizonGlow(canvas, w, h, 1);
      case ScenePhase.dawn:
        paintSun(canvas, Offset(w * .72, h * .64), 26);
      case ScenePhase.day:
        _cloud(canvas, 70, 54, 1);
        _cloud(canvas, 260, 86, .8);
    }
    final hills = sky.hills;
    paintHill(canvas, w, h, h * .70, 22, .4, 2.2, hills[0]);
    paintHill(canvas, w, h, h * .80, 16, 2.1, 1.6, hills[1]);
    paintHill(canvas, w, h, h * .90, 10, 4.0, 2.8, hills[2]);
  }

  @override
  bool shouldRepaint(SceneBackdropPainter old) =>
      old.phase != phase || old.moon != moon || old.arc != arc;
}

/// The warm light over the hills where the sun will rise, at [strength].
void _horizonGlow(Canvas canvas, double w, double h, double strength) {
  void ellipse(Offset c, double rx, double ry) {
    final rect = Rect.fromCenter(center: c, width: rx * 2, height: ry * 2);
    canvas.drawOval(
      rect,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFC890).withValues(alpha: .55 * strength),
            const Color(0x00FFC890),
          ],
        ).createShader(rect),
    );
  }

  ellipse(Offset(w * .72, h * .75), 170, 80);
  ellipse(Offset(w * .72, h * .72), 70, 30);
}

/// [sky]'s colour at [stop] (0 top, 1 bottom).
Color _skyAt(_Sky sky, double stop) {
  for (var i = 1; i < sky.stops.length; i++) {
    if (stop <= sky.stops[i]) {
      final from = sky.stops[i - 1];
      final t = (stop - from) / (sky.stops[i] - from);
      return Color.lerp(sky.colors[i - 1], sky.colors[i], t)!;
    }
  }
  return sky.colors.last;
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

/// A hill of [color] across [w], its crest waving [amp] about [base],
/// filled down to [h].
void paintHill(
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

/// Sleep mode's scene, at rest on [from]: the night, still (no
/// fireflies, the stars not twinkling), [moon] standing [arc] of the way
/// across; first light (a few stars, the horizon warming, no moon); or the
/// risen sun ([ScenePhase.dawn]). Towards [rise] 1 the moon sets from
/// where it stands, the sky warms and the sun rises over the hills, ending
/// on dawn; from dawn nothing moves.
class SceneRisePainter extends CustomPainter {
  SceneRisePainter(
    this.rise,
    this.from, {
    required this.moon,
    required this.arc,
  }) : super(repaint: rise);

  final Animation<double> rise;
  final ScenePhase from;
  final SceneMoon moon;
  final double arc;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final t = from == ScenePhase.dawn ? 1.0 : rise.value;
    final first = from == ScenePhase.firstLight;
    final start = _skies[first ? from : ScenePhase.night]!;
    final dawn = _skies[ScenePhase.dawn]!;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            for (final stop in start.stops)
              Color.lerp(_skyAt(start, stop), _skyAt(dawn, stop), t)!,
          ],
          stops: start.stops,
        ).createShader(Offset.zero & size),
    );
    final star = Paint();
    for (final (i, s) in _stars.indexed) {
      final weight = first ? _starWeight(from, i) : 1.0;
      final alpha = s.o * .8 * (1 - t) * weight;
      if (alpha <= 0) continue;
      canvas.drawCircle(
        Offset(6 + s.u * (w - 12), 6 + s.v * (h * .6 - 6)),
        s.r,
        star..color = const Color(0xFFFFF4D8).withValues(alpha: alpha),
      );
    }
    if (from == ScenePhase.night) {
      // The moon sinks behind the hills in the first two thirds.
      final set = Curves.easeIn.transform((t / .67).clamp(0, 1));
      final at = _onArc(
        arc,
        left: w * .06,
        right: w * .94,
        top: h * .15,
        base: h * .59,
      );
      final moonAt = Offset(at.dx + 26 * set, at.dy + (h * .78 - at.dy) * set);
      paintMoon(canvas, moonAt, 22, moon, opacity: 1 - .6 * set);
    }
    if (first) _horizonGlow(canvas, w, h, 1 - t);
    // The sun comes up in the last two thirds.
    final up = Curves.easeOut.transform(((t - .33) / .67).clamp(0, 1));
    if (up > 0) {
      paintSun(canvas, Offset(w * .72, h * .64 + h * .38 * (1 - up)), 26);
    }
    final hills = [
      for (var i = 0; i < 3; i++) Color.lerp(start.hills[i], dawn.hills[i], t)!,
    ];
    paintHill(canvas, w, h, h * .70, 22, .4, 2.2, hills[0]);
    paintHill(canvas, w, h, h * .80, 16, 2.1, 1.6, hills[1]);
    paintHill(canvas, w, h, h * .90, 10, 4.0, 2.8, hills[2]);
  }

  @override
  bool shouldRepaint(SceneRisePainter old) =>
      old.rise != rise ||
      old.from != from ||
      old.moon != moon ||
      old.arc != arc;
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
const _firstLightStars = 12;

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
  ScenePhase.firstLight => i < _firstLightStars ? .8 : 0,
  _ => 0,
};

/// The night's stars over [area], twinkling [seconds] into [sceneLoop],
/// drawn with [paint], which they recolour.
void paintSceneStars(Canvas canvas, Rect area, double seconds, Paint paint) {
  for (final s in _stars) {
    final twinkle = .6 + .4 * _wave(seconds, s.period, s.offset);
    canvas.drawCircle(
      Offset(area.left + s.u * area.width, area.top + s.v * area.height),
      s.r,
      paint..color = _starlight.withValues(alpha: (s.o * twinkle).clamp(0, 1)),
    );
  }
}

/// The night's fireflies drifting over [area], [seconds] into
/// [sceneLoop], drawn with [glow] and [core], which they recolour.
void paintSceneFireflies(
  Canvas canvas,
  Rect area,
  double seconds,
  Paint glow,
  Paint core,
) {
  for (final f in _fireflies) {
    final pulse = .5 + .5 * _wave(seconds, f.pulse, f.o);
    final c = Offset(
      area.left + f.u * area.width + 7 * _wave(seconds, f.driftX, f.o),
      area.top + f.v * area.height + 5 * _wave(seconds, f.driftY, f.u),
    );
    canvas
      ..drawCircle(
        c,
        6,
        glow..color = _fireflyGlow.withValues(alpha: .18 * (.4 + .6 * pulse)),
      )
      ..drawCircle(
        c,
        1.8,
        core..color = _fireflyCore.withValues(alpha: .45 + .55 * pulse),
      );
  }
}

const _starlight = Color(0xFFFFF4D8);
const _fireflyGlow = Color(0xFFF4B56A);
const _fireflyCore = Color(0xFFFFD48A);

double _wave(double seconds, double period, double offset) =>
    math.sin(2 * math.pi * (seconds / period + offset));

double _fireflyWeight(ScenePhase phase) => phase == ScenePhase.night ? 1 : 0;

/// Whether [phase] has stars or fireflies, so anything to animate.
bool sceneHasLife(ScenePhase phase) =>
    phase == ScenePhase.night ||
    phase == ScenePhase.dusk ||
    phase == ScenePhase.firstLight;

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
