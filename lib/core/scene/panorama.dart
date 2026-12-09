import 'dart:math' as math;
import 'dart:ui' as ui show Gradient;
import 'dart:ui' show lerpDouble;

import 'package:forge_sun/sun.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

import '../mascot/puff.dart';
import 'scene_moon.dart';
import 'sky_bodies.dart';

/// The panorama's own units: one wide picture, dusk at the left, the night
/// over the middle, dawn at the right.
const panoramaSize = Size(1185, 300);

/// The least scale a window draws the panorama at; a taller window scales
/// it up to fill its height.
const _minScale = .8;

/// The part of the panorama, in its units, that a [box] shows at
/// [position]: 0 is the dusk end, 1 the dawn end. The window keeps the
/// panorama's bottom edge and is scaled to [box]'s height, never below 0.8.
Rect panoramaWindow(Size box, double position) {
  final scale = math.max(_minScale, box.height / panoramaSize.height);
  final width = box.width / scale;
  final height = box.height / scale;
  return Rect.fromLTWH(
    position * (panoramaSize.width - width),
    panoramaSize.height - height,
    width,
    height,
  );
}

/// Where onboarding's [step] stands on the panorama (GoodNight Studio ›
/// Onboarding, steps numbered 1-19): the questions walk through dusk
/// (1-9), the closing steps stand at its dawn end (17-19). The night
/// chapter's steps (10-16) are under the stars, not on it.
double panoramaPosition(int step) {
  assert(step <= 9 || step >= 17, 'Step $step is in the night chapter');
  return switch (step) {
    // The opening frames the dusk sun.
    1 => .0645,
    <= 9 => .0275 * (step - 1),
    _ => 1 - .05 * (19 - step),
  };
}

/// The top of the panorama's back hill at [u], in its units: its ridge is
/// a point every 15 units joined by straight lines.
double panoramaRidge(double u) {
  final ys = _hills.first;
  final at = (u / 15).clamp(0, ys.length - 1).toDouble();
  final i = math.min(at.floor(), ys.length - 2);
  return lerpDouble(ys[i], ys[i + 1], at - i)!;
}

/// Puff's walk at [t] (0 to 1 of its 1.2 s loop): how far it lifts, in
/// pixels, and its tilt in degrees.
({double lift, double tilt}) puffWalkAt(double t) {
  final up = t < .5
      ? Curves.easeInOut.transform(t * 2)
      : 1 - Curves.easeInOut.transform((t - .5) * 2);
  return (lift: 6 * up, tilt: -2 + 4 * up);
}

/// Onboarding's dusk-to-dawn panorama (GoodNight Studio › Panorama), a
/// window on it filling its box at [position] ([panoramaPosition]). A new
/// [position] glides there; [shown] false sinks it away into the night
/// sky, true raises it again, jumping to [position] while hidden. [puff]
/// walks at the window's bottom edge.
class Panorama extends StatefulWidget {
  const Panorama({
    super.key,
    required this.position,
    this.shown = true,
    this.moon,
    this.puff,
    this.puffSize = 72,
  });

  final double position;
  final bool shown;

  /// Tonight's moon over the middle; without one, the moon now.
  final SceneMoon? moon;
  final PuffState? puff;
  final double puffSize;

  /// A step change.
  static const glide = Duration(milliseconds: 800);

  /// Into the night chapter.
  static const sink = Duration(milliseconds: 980);

  /// Out of it, at dawn.
  static const rise = Duration(milliseconds: 840);

  /// How far it slides down as it sinks.
  static const sinkDepth = 90.0;

  @override
  State<Panorama> createState() => _PanoramaState();
}

class _PanoramaState extends State<Panorama> with TickerProviderStateMixin {
  late final _glide = AnimationController(
    vsync: this,
    duration: Panorama.glide,
    value: 1,
  );
  late final _show = AnimationController(
    vsync: this,
    value: widget.shown ? 1 : 0,
  )..addListener(_sunk);
  late double _from = widget.position;
  late double _to = widget.position;
  late final _tonight = SceneMoon.of(MoonPhase.at(DateTime.now(), latitude: 0));

  SceneMoon get _moon => widget.moon ?? _tonight;

  /// Where to jump once the panorama has sunk out of sight.
  double? _pending;

  void _sunk() {
    final to = _pending;
    if (to == null || _show.value > 0) return;
    setState(() => _jump(to));
  }

  void _jump(double to) {
    _pending = null;
    _from = _to = to;
    _glide.value = 1;
  }

  double get _position =>
      lerpDouble(_from, _to, Curves.easeInOutCubic.transform(_glide.value))!;

  @override
  void didUpdateWidget(Panorama old) {
    super.didUpdateWidget(old);
    if (old.shown != widget.shown) {
      _show.animateTo(
        widget.shown ? 1 : 0,
        duration: widget.shown ? Panorama.rise : Panorama.sink,
        curve: Curves.easeInOut,
      );
    }
    if (old.position == widget.position && _pending == null) return;
    if (!widget.shown && _show.value > 0) {
      // Sinking: the old window goes down with it.
      _pending = widget.position;
    } else if (old.shown && widget.shown) {
      _from = _position;
      _to = widget.position;
      _glide.forward(from: 0);
    } else {
      _jump(widget.position);
    }
  }

  @override
  void dispose() {
    _glide.dispose();
    _show.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: RepaintBoundary(
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _show,
          builder: (context, child) {
            final shown = _show.value;
            if (shown == 0) return const SizedBox.expand();
            return Transform.translate(
              offset: Offset(0, Panorama.sinkDepth * (1 - shown)),
              child: Opacity(opacity: shown, child: child),
            );
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: LayoutBuilder(
                  builder: (context, box) => AnimatedBuilder(
                    animation: _glide,
                    builder: (context, _) => CustomPaint(
                      painter: PanoramaPainter(
                        window: panoramaWindow(box.biggest, _position),
                        moon: _moon,
                      ),
                    ),
                  ),
                ),
              ),
              if (widget.puff case final puff?)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 4,
                  child: Center(
                    child: RepaintBoundary(
                      child: _Walking(
                        child: Puff(state: puff, size: widget.puffSize),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Puff walking on the spot while the panorama moves under it.
class _Walking extends StatefulWidget {
  const _Walking({required this.child});

  final Widget child;

  @override
  State<_Walking> createState() => _WalkingState();
}

class _WalkingState extends State<_Walking>
    with SingleTickerProviderStateMixin {
  late final _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _loop,
    builder: (context, child) {
      final walk = puffWalkAt(_loop.value);
      return Transform(
        // About a point 90% down the body.
        alignment: const Alignment(0, .8),
        transform: Matrix4.translationValues(0, -walk.lift, 0)
          ..rotateZ(walk.tilt * math.pi / 180),
        child: child,
      );
    },
    child: widget.child,
  );
}

/// What a [PanoramaPainter] draws: the sky with its stars, sun and moon,
/// or the hills with their fireflies.
enum PanoramaLayer { sky, hills }

/// The panorama's [window] (in [panoramaSize] units) drawn to fill the
/// canvas, both layers unless [layer] names one (the opening fades them in
/// one after the other). [hillsVeil] covers each hill with a colour, so
/// the hills stay opaque while they come out of the dark.
class PanoramaPainter extends CustomPainter {
  const PanoramaPainter({
    required this.window,
    required this.moon,
    this.layer,
    this.hillsVeil,
  }) : super(repaint: hillsVeil);

  final Rect window;
  final SceneMoon moon;
  final PanoramaLayer? layer;
  final ValueListenable<Color>? hillsVeil;

  static final _all = Offset.zero & panoramaSize;

  // Each band runs dusk, night, dawn from left to right.
  static const _skyTop = [
    Color(0xFF2A1C55),
    Color(0xFF100C2A),
    Color(0xFF2E3A7A),
  ];
  static const _skyMiddle = [
    Color(0xFF8A4D7A),
    Color(0xFF291D58),
    Color(0xFF9088C4),
  ];
  static const _skyLow = [
    Color(0xFFEC946D),
    Color(0xFF45307A),
    Color(0xFFF6BC90),
  ];
  static const _hillColours = [
    [Color(0xFF6A3F7C), Color(0xFF2C2060), Color(0xFF5C5293)],
    [Color(0xFF4E2F68), Color(0xFF22184C), Color(0xFF4A417F)],
    [Color(0xFF33204F), Color(0xFF170F37), Color(0xFF383068)],
  ];

  static Shader _across(List<Color> colours) =>
      LinearGradient(colors: colours).createShader(_all);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / window.width;
    canvas
      ..scale(scale)
      ..translate(-window.left, -window.top);
    if (layer != PanoramaLayer.hills) _paintSky(canvas);
    if (layer != PanoramaLayer.sky) _paintHills(canvas);
  }

  void _paintSky(Canvas canvas) {
    canvas.drawRect(_all, Paint()..shader = _across(_skyTop));
    _fadedIn(canvas, _skyMiddle, .1, .55);
    _fadedIn(canvas, _skyLow, .5, .95);

    final star = Paint();
    for (final (x, y, r, o) in _stars) {
      canvas.drawCircle(
        Offset(x, y),
        r,
        star..color = const Color(0xFFFFF4D8).withValues(alpha: o),
      );
    }
    paintSun(canvas, const Offset(190, 196), 26);
    paintMoon(canvas, const Offset(600, 124), 22, moon);
    paintSun(canvas, const Offset(1010, 200), 26);
  }

  void _paintHills(Canvas canvas) {
    final veil = hillsVeil?.value ?? const Color(0x00000000);
    final veilPaint = Paint()..color = veil;
    for (final (i, ys) in _hills.indexed) {
      final hill = Path()..moveTo(0, panoramaSize.height);
      for (final (j, y) in ys.indexed) {
        hill.lineTo(j * 15.0, y.toDouble());
      }
      hill
        ..lineTo(panoramaSize.width, panoramaSize.height)
        ..close();
      canvas.drawPath(hill, Paint()..shader = _across(_hillColours[i]));
      if (veil.a > 0) canvas.drawPath(hill, veilPaint);
    }

    final lit = 1 - veil.a;
    if (lit == 0) return;
    // The paint's alpha scales the halo's own.
    final glow = _fireflyGlow..color = Color.fromRGBO(0, 0, 0, lit);
    final core = Paint()
      ..color = const Color(0xFFFFD48A).withValues(alpha: lit);
    for (final (x, y) in _fireflies) {
      canvas
        ..save()
        ..translate(x, y)
        ..drawCircle(Offset.zero, 6, glow)
        ..restore()
        ..drawCircle(Offset(x, y), 1.8, core);
    }
  }

  /// A firefly's soft halo, centred on the origin: warm light fading to
  /// nothing, with no edge, built once.
  static final _fireflyGlow = Paint()
    ..shader = ui.Gradient.radial(
      Offset.zero,
      6,
      const [Color(0x73F4B56A), Color(0x29F4B56A), Color(0x00F4B56A)],
      const [0, .45, 1],
    );

  /// A band of [colours] fading in down the sky from [from] to [to] of
  /// its height.
  void _fadedIn(Canvas canvas, List<Color> colours, double from, double to) {
    canvas
      ..saveLayer(_all, Paint())
      ..drawRect(_all, Paint()..shader = _across(colours))
      ..drawRect(
        _all,
        Paint()
          ..blendMode = BlendMode.dstIn
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: const [Color(0x00FFFFFF), Color(0xFFFFFFFF)],
            stops: [from, to],
          ).createShader(_all),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(PanoramaPainter old) =>
      old.window != window ||
      old.moon != moon ||
      old.layer != layer ||
      old.hillsVeil != hillsVeil;
}

/// The studio's stars: x, y, radius, opacity.
const _stars = [
  (460.0, 86.0, 1.5, .56),
  (337.0, 131.0, .9, .18),
  (692.0, 59.0, 1.5, .66),
  (281.0, 29.0, .8, .06),
  (610.0, 41.0, 1.1, .73),
  (490.0, 45.0, .6, .50),
  (271.0, 60.0, 1.2, .10),
  (590.0, 106.0, 1.1, .80),
  (257.0, 104.0, .7, .09),
  (538.0, 119.0, 1.5, .77),
  (280.0, 64.0, 1.0, .06),
  (294.0, 98.0, .7, .06),
  (531.0, 38.0, .8, .56),
  (817.0, 15.0, .6, .17),
  (318.0, 22.0, 1.0, .10),
  (388.0, 132.0, 1.2, .23),
  (675.0, 44.0, .9, .50),
  (903.0, 25.0, 1.4, .10),
  (640.0, 74.0, 1.1, .45),
  (512.0, 23.0, .9, .49),
  (923.0, 126.0, .8, .05),
  (263.0, 143.0, 1.1, .06),
  (840.0, 85.0, .6, .17),
  (436.0, 147.0, 1.5, .46),
  (332.0, 45.0, 1.0, .14),
  (314.0, 118.0, 1.1, .16),
  (449.0, 55.0, .8, .53),
  (809.0, 148.0, 1.5, .29),
  (358.0, 124.0, 1.3, .19),
  (643.0, 82.0, 1.0, .42),
  (684.0, 12.0, .9, .44),
  (494.0, 106.0, 1.6, .52),
  (619.0, 141.0, 1.6, .88),
  (275.0, 60.0, .8, .06),
  (272.0, 36.0, .8, .08),
  (376.0, 136.0, 1.4, .27),
  (713.0, 101.0, 1.4, .33),
  (534.0, 102.0, 1.5, .75),
  (453.0, 115.0, 1.1, .35),
  (646.0, 120.0, .9, .73),
  (552.0, 146.0, 1.0, .63),
  (443.0, 142.0, 1.3, .33),
  (794.0, 26.0, .8, .35),
  (726.0, 123.0, .7, .52),
  (403.0, 147.0, 1.3, .30),
  (638.0, 86.0, .7, .43),
  (603.0, 146.0, 1.2, .72),
  (851.0, 141.0, 1.0, .18),
  (748.0, 125.0, .8, .32),
  (434.0, 50.0, .8, .43),
  (926.0, 45.0, 1.0, .06),
  (314.0, 137.0, 1.0, .13),
  (527.0, 91.0, 1.5, .59),
  (768.0, 138.0, 1.1, .34),
  (338.0, 82.0, .6, .18),
  (577.0, 34.0, .6, .88),
  (258.0, 32.0, 1.1, .09),
  (704.0, 87.0, .9, .48),
  (773.0, 87.0, 1.4, .24),
  (637.0, 88.0, .8, .54),
  (852.0, 118.0, 1.1, .15),
  (453.0, 116.0, 1.5, .43),
  (724.0, 95.0, 1.1, .44),
  (652.0, 106.0, 1.1, .61),
  (642.0, 76.0, 1.5, .70),
  (554.0, 132.0, 1.5, .57),
  (826.0, 87.0, 1.5, .25),
  (901.0, 27.0, .7, .07),
  (567.0, 18.0, .8, .51),
  (702.0, 103.0, 1.4, .61),
  (273.0, 30.0, 1.3, .08),
  (728.0, 28.0, 1.5, .56),
  (689.0, 39.0, 1.6, .48),
  (935.0, 77.0, 1.6, .09),
  (814.0, 31.0, 1.0, .23),
  (432.0, 56.0, .8, .35),
  (504.0, 111.0, .6, .59),
  (705.0, 71.0, .6, .42),
  (246.0, 97.0, 1.1, .05),
  (558.0, 148.0, 1.4, .90),
  (349.0, 23.0, .9, .15),
  (313.0, 119.0, .9, .10),
  (272.0, 68.0, 1.5, .09),
  (775.0, 45.0, .7, .41),
  (322.0, 89.0, 1.3, .11),
  (406.0, 16.0, 1.3, .33),
  (508.0, 18.0, 1.5, .63),
  (849.0, 122.0, .7, .19),
  (287.0, 17.0, 1.5, .07),
  (549.0, 56.0, 1.2, .86),
];

/// The studio's hills, back to front: the ridge's height every 15 units.
const _hills = [
  [
    213, 218, 221, 222, 220, 217, 214, 211, 210, 210, 210, 210, 209, 206, //
    200, 195, 189, 186, 185, 187, 191, 197, 203, 208, 211, 212, 212, 211,
    211, 212, 214, 217, 220, 221, 220, 216, 210, 202, 196, 191, 188, 188,
    190, 194, 197, 199, 200, 200, 200, 200, 202, 206, 211, 217, 222, 225,
    225, 222, 218, 211, 206, 201, 198, 197, 198, 199, 199, 197, 195, 192,
    190, 190, 191, 196, 202, 209, 216, 220, 222, 222,
  ],
  [
    246, 242, 239, 238, 238, 238, 236, 231, 226, 222, 220, 223, 229, 235, //
    241, 243, 243, 242, 242, 243, 245, 247, 246, 243, 237, 230, 224, 222,
    223, 226, 230, 233, 234, 234, 234, 237, 241, 246, 250, 252, 249, 243,
    236, 231, 228, 228, 230, 230, 229, 227, 226, 226, 229, 236, 243, 248,
    251, 249, 246, 241, 238, 238, 238, 237, 235, 231, 225, 221, 221, 224,
    229, 236, 241, 244, 244, 243, 242, 243, 245, 246,
  ],
  [
    266, 266, 264, 260, 255, 254, 256, 263, 269, 273, 274, 272, 271, 272, //
    273, 273, 270, 263, 257, 254, 255, 259, 264, 266, 266, 266, 268, 273,
    277, 278, 275, 269, 262, 259, 258, 260, 261, 260, 259, 259, 263, 269,
    276, 278, 277, 273, 268, 266, 266, 265, 263, 259, 255, 254, 257, 264,
    270, 274, 274, 272, 271, 272, 273, 272, 269, 262, 256, 253, 255, 260,
    264, 266, 267, 267, 269, 273, 277, 278, 274, 268,
  ],
];

/// The fireflies over the middle hills.
const _fireflies = [
  (470.0, 250.0),
  (520.0, 262.0),
  (640.0, 248.0),
  (700.0, 266.0),
  (560.0, 276.0),
];
