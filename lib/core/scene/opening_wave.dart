import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

import 'film.dart';
import 'panorama.dart';

/// [t] mapped through [from]..[to] onto 0..1 and eased in and out as
/// u²(3 − 2u).
double smoothstep(double from, double to, double t) {
  final u = ((t - from) / (to - from)).clamp(0.0, 1.0);
  return u * u * (3 - 2 * u);
}

/// How far down [filmFrame] the opening's hills start.
const openingHillsTop = 384.0;

/// Where the opening's panorama sits on a [box] the size of the screen:
/// how far down its hills start, and the window on it they show.
({double top, Rect window}) openingWindow(Size box) {
  final top = openingHillsTop * box.height / filmFrame.height;
  return (
    top: top,
    window: panoramaWindow(
      Size(box.width, box.height - top),
      panoramaPosition(1),
    ),
  );
}

/// The top of the back hill under the opening on a [box] the size of the
/// screen, as a height on [filmFrame] at a place on it: where the panorama
/// the opening stands on draws it ([openingWindow]), scaled back to the
/// frame as the film scales each axis.
double Function(double x) openingRidge(Size box) {
  final sx = box.width / filmFrame.width;
  final sy = box.height / filmFrame.height;
  final (:top, :window) = openingWindow(box);
  final scale = box.width / window.width;
  return (x) =>
      (top +
          (panoramaRidge(window.left + x * sx / scale) - window.top) * scale) /
      sy;
}

/// A spark of the opening: when it leaves the wave, the place along it
/// whose crest it leaves from, and the star it becomes.
typedef OpeningSpark = ({double at, double near, Offset star});

/// The opening's five sparks, on [filmFrame]. Their stars are in clear
/// sky beside the wordmark, above it and beside Puff, down to a 375 × 667
/// screen.
const openingSparks = <OpeningSpark>[
  (at: .9, near: 70, star: Offset(40, 176)),
  (at: 1.25, near: 320, star: Offset(352, 196)),
  (at: 1.6, near: 140, star: Offset(78, 400)),
  (at: 1.95, near: 250, star: Offset(250, 132)),
  (at: 2.3, near: 190, star: Offset(318, 430)),
];

/// How long a spark takes to reach its star.
const sparkFlight = 1.6;

/// When the wave and its sparks stop changing: the last spark is home and
/// the line has dimmed to the ridge's rim.
final openingWaveStill = openingSparks.last.at + sparkFlight;

/// The wave's line colour as it begins, and as it ends as the ridge's rim.
const waveCool = Color.fromRGBO(207, 198, 255, 1);
const waveWarm = Color.fromRGBO(248, 210, 160, 1);

/// The opening's sound wave (GoodNight Studio › OpeningWave, O19 B), on
/// [filmFrame]: a line at y 470 swells into a wave, calms and settles on
/// [ridge], the top of the back hill. [t] is in seconds from the start.
class OpeningWaveShape {
  OpeningWaveShape(this.ridge);

  final double Function(double x) ridge;

  /// Where the line lies before it settles.
  static const rest = 470.0;

  /// The places the line is drawn through, 6 apart, past both edges.
  static final xs = [for (var i = 0; i <= 67; i++) -6.0 + 6 * i];

  /// How high the wave swings: up to 64 by 0.7 s, calming from 0.8 s to
  /// nothing by 2.8 s as 1 − easeOutCubic, which is (1 − u)³.
  static double amplitude(double t) =>
      64 *
      smoothstep(0, .7, t) *
      math.pow(1 - ((t - .8) / 2).clamp(0.0, 1.0), 3);

  /// How far the line has settled from [rest] onto the ridge.
  static double settled(double t) => smoothstep(1.5, 3, t);

  /// The wave's swing at [x]: none at either end of the line.
  static double envelope(double x) =>
      math.pow(math.sin(math.pi * (x + 6) / 402), .8).toDouble();

  /// The line's colour and opacity: it fades in by 0.35 s, warms from
  /// 0.8 s to 2.6 s and dims to 55% from 3.0 s to 3.8 s, the ridge's rim.
  static ({Color colour, double opacity}) look(double t) => (
    colour: Color.lerp(waveCool, waveWarm, smoothstep(.8, 2.6, t))!,
    opacity: smoothstep(0, .35, t) * (1 - .45 * smoothstep(3, 3.8, t)),
  );

  /// The line's height at [x].
  double y(double x, double t) {
    final b = settled(t);
    final swing =
        .72 * math.sin(.034 * x - 5.2 * t) +
        .28 * math.sin(.081 * x + 3.1 * t + 1.3);
    return (1 - b) * rest + b * ridge(x) + amplitude(t) * envelope(x) * swing;
  }

  /// The place of the wave's crest (its highest point between lower ones)
  /// nearest [x], found 1 apart along the line; [x] itself when it has
  /// none.
  double crestNear(double x, double t) {
    const from = -6, to = 396;
    final ys = [for (var p = from; p <= to; p++) y(p.toDouble(), t)];
    double? best;
    for (var i = 1; i < ys.length - 1; i++) {
      if (ys[i] < ys[i - 1] && ys[i] <= ys[i + 1]) {
        final p = (from + i).toDouble();
        if (best == null || (p - x).abs() < (best - x).abs()) best = p;
      }
    }
    return best ?? x;
  }

  /// Where each spark leaves the wave.
  late final List<Offset> _launches = [
    for (final s in openingSparks)
      if (crestNear(s.near, s.at) case final x) Offset(x, y(x, s.at)),
  ];

  /// Spark [i] at [t]: where it is and how bright. It fades in over
  /// 0.12 s as it leaves its crest, flies [sparkFlight] on a curve whose
  /// control point is halfway across and 140 above where it left, and
  /// stays at its star.
  ({Offset at, double opacity}) sparkAt(int i, double t) {
    final spark = openingSparks[i];
    final from = _launches[i];
    final to = spark.star;
    final bend = Offset((from.dx + to.dx) / 2, from.dy - 140);
    final p = const Cubic(
      .2,
      0,
      .2,
      1,
    ).transform(((t - spark.at) / sparkFlight).clamp(0.0, 1.0));
    final q = 1 - p;
    return (
      at: from * (q * q) + bend * (2 * q * p) + to * (p * p),
      opacity: ((t - spark.at) / .12).clamp(0.0, 1.0),
    );
  }
}

/// The opening's wave and its sparks (GoodNight Studio › OpeningWave),
/// drawn on [filmFrame] scaled to its box per axis, [seconds] into the
/// opening. The line ends on the back hill of the panorama the opening
/// stands on, so the box is the whole screen.
class OpeningWave extends StatefulWidget {
  const OpeningWave({super.key, required this.seconds});

  final Animation<double> seconds;

  @override
  State<OpeningWave> createState() => _OpeningWaveState();
}

class _OpeningWaveState extends State<OpeningWave> {
  /// The film's clock held at [openingWaveStill], so the painter stops
  /// repainting once nothing changes.
  late final _clock = ValueNotifier(_held);

  double get _held => math.min(widget.seconds.value, openingWaveStill);

  void _tick() => _clock.value = _held;

  @override
  void initState() {
    super.initState();
    widget.seconds.addListener(_tick);
  }

  @override
  void didUpdateWidget(OpeningWave old) {
    super.didUpdateWidget(old);
    if (old.seconds == widget.seconds) return;
    old.seconds.removeListener(_tick);
    widget.seconds.addListener(_tick);
    _tick();
  }

  @override
  void dispose() {
    widget.seconds.removeListener(_tick);
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: box.biggest,
          painter: _WavePainter(
            _clock,
            OpeningWaveShape(openingRidge(box.biggest)),
            Offset(
              box.maxWidth / filmFrame.width,
              box.maxHeight / filmFrame.height,
            ),
          ),
        ),
      ),
    ),
  );
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.seconds, this.shape, this.scale) : super(repaint: seconds);

  final ValueListenable<double> seconds;
  final OpeningWaveShape shape;

  /// From [filmFrame] to the box, per axis.
  final Offset scale;

  static const _sparkCore = Color(0xFFFFF4D8);

  /// How far a spark's halo reaches.
  static const _haloRadius = 7.0;

  /// A spark's soft halo, centred on the origin: warm white fading to
  /// nothing, built once.
  static final _halo = Paint()
    ..shader = ui.Gradient.radial(
      Offset.zero,
      _haloRadius,
      const [Color(0x99FFECC8), Color(0x40FFECC8), Color(0x00FFECC8)],
      const [0, .45, 1],
    );

  final _line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.2
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  /// The line's glow: a wider stroke blurred soft, never an edge.
  final _glow = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 6
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
  final _dot = Paint();

  Offset _onBox(Offset p) => Offset(p.dx * scale.dx, p.dy * scale.dy);

  @override
  void paint(Canvas canvas, Size size) {
    final t = seconds.value;
    final look = OpeningWaveShape.look(t);
    if (look.opacity > 0) {
      final path = Path();
      for (final (i, x) in OpeningWaveShape.xs.indexed) {
        final p = _onBox(Offset(x, shape.y(x, t)));
        i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
      }
      canvas
        ..drawPath(
          path,
          _glow..color = waveWarm.withValues(alpha: .45 * look.opacity),
        )
        ..drawPath(
          path,
          _line..color = look.colour.withValues(alpha: look.opacity),
        );
    }
    for (var i = 0; i < openingSparks.length; i++) {
      final s = shape.sparkAt(i, t);
      if (s.opacity <= 0) continue;
      final at = _onBox(s.at);
      canvas
        ..save()
        ..translate(at.dx, at.dy)
        ..drawCircle(
          Offset.zero,
          _haloRadius,
          // The paint's alpha scales the halo's own.
          _halo..color = Color.fromRGBO(0, 0, 0, s.opacity),
        )
        ..restore()
        ..drawCircle(
          at,
          2.2,
          _dot..color = _sparkCore.withValues(alpha: s.opacity),
        );
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) =>
      old.seconds != seconds || old.scale != scale || old.shape != shape;
}
