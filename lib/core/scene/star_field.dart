import 'dart:math' as math;
import 'dart:ui' show ImageFilter, lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'sky_bodies.dart';

const _starlight = Color(0xFFFFF4D8);

/// Seconds a star takes to dim and brighten again.
const _twinkle = 3.2;

/// How bright a star is, 1 to 0.3 and back, [seconds] into its twinkle.
double starTwinkle(double seconds) {
  final t = seconds % _twinkle;
  const half = _twinkle / 2;
  return t < half
      ? lerpDouble(1, .3, Curves.easeInOut.transform(t / half))!
      : lerpDouble(.3, 1, Curves.easeInOut.transform((t - half) / half))!;
}

/// Onboarding's night chapter sky (GoodNight Studio › StarField): small
/// warm stars twinkling at their own phases on the deep night ground.
/// Fills its box. Without [sky] the stars are drawn on what is behind
/// them, as the opening's dusk sky.
class StarField extends StatefulWidget {
  const StarField({super.key, this.sky = true});

  final bool sky;

  @override
  State<StarField> createState() => _StarFieldState();
}

class _StarFieldState extends State<StarField>
    with SingleTickerProviderStateMixin {
  late final _clock = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  )..repeat();

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stars = RepaintBoundary(
      child: CustomPaint(painter: _StarsPainter(_clock), size: Size.infinite),
    );
    return ExcludeSemantics(
      child: widget.sky
          ? DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [nightSkyTop, context.gn.groundDeep],
                ),
              ),
              child: stars,
            )
          : stars,
    );
  }
}

class _Star {
  const _Star(this.u, this.v, this.r, this.o, this.phase);

  /// Place as fractions of the box.
  final double u;
  final double v;
  final double r;
  final double o;

  /// Seconds into its twinkle at the start.
  final double phase;
}

/// The same sky every time.
final _stars = () {
  final rnd = math.Random(5);
  return [
    for (var i = 0; i < 70; i++)
      _Star(
        rnd.nextDouble(),
        rnd.nextDouble(),
        .6 + rnd.nextDouble() * 1.1,
        .3 + rnd.nextDouble() * .6,
        rnd.nextDouble() * 3,
      ),
  ];
}();

class _StarsPainter extends CustomPainter {
  _StarsPainter(this.clock) : super(repaint: clock);

  final Animation<double> clock;

  @override
  void paint(Canvas canvas, Size size) {
    final seconds = clock.value * _twinkle;
    final paint = Paint();
    for (final s in _stars) {
      canvas.drawCircle(
        Offset(s.u * size.width, s.v * size.height),
        s.r,
        paint
          ..color = _starlight.withValues(
            alpha: s.o * starTwinkle(seconds + s.phase),
          ),
      );
    }
  }

  @override
  bool shouldRepaint(_StarsPainter old) => old.clock != clock;
}

/// Seconds the stars take to fly home while the content sharpens.
const _converge = .84;

/// Seconds into a [StarGather] that its content is formed.
const starGatherFormed = _converge;

/// Seconds they then take to fade.
const _fade = .56;

/// A gathering [seconds] in: how far the stars still are from home (1 at
/// the start, 0 home), how bright they are, and how formed the content is
/// (0 dissolved, 1 sharp).
({double away, double stars, double content}) starGatherAt(double seconds) {
  final travel = Curves.easeInOut.transform((seconds / _converge).clamp(0, 1));
  final fading = Curves.easeInOut.transform(
    ((seconds - _converge) / _fade).clamp(0, 1),
  );
  return (
    away: 1 - travel,
    stars: seconds <= _converge
        ? lerpDouble(.7, .9, travel)!
        : lerpDouble(.9, 0, fading)!,
    content: travel,
  );
}

/// A step's [child] gathering out of the stars as it opens (GoodNight
/// Studio › StarField): 26 stars fly in from around it while it sharpens,
/// then fade. Plays once, when it first builds. [seed] scatters the stars
/// differently for each block on a page.
class StarGather extends StatefulWidget {
  const StarGather({super.key, required this.child, this.seed = 0});

  final Widget child;
  final int seed;

  @override
  State<StarGather> createState() => _StarGatherState();
}

class _StarGatherState extends State<StarGather>
    with SingleTickerProviderStateMixin {
  late final _play = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: ((_converge + _fade) * 1000).round()),
  )..forward();

  late final _stars = () {
    final rnd = math.Random(widget.seed);
    return [
      for (var i = 0; i < 26; i++)
        (
          home: Offset(rnd.nextDouble(), rnd.nextDouble()),
          // Up to 90 sideways, 120 up or 60 down.
          from: Offset(
            -90 + rnd.nextDouble() * 180,
            -120 + rnd.nextDouble() * 180,
          ),
        ),
    ];
  }();

  @override
  void dispose() {
    _play.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _play,
    builder: (context, child) {
      final frame = starGatherAt(_play.value * (_converge + _fade));
      final blur = 4 * (1 - frame.content);
      return CustomPaint(
        foregroundPainter: frame.stars == 0
            ? null
            : _GatherPainter(_stars, frame.away, frame.stars),
        child: Opacity(
          opacity: frame.content,
          child: blur == 0
              ? child
              : ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                  child: child,
                ),
        ),
      );
    },
    child: widget.child,
  );
}

class _GatherPainter extends CustomPainter {
  const _GatherPainter(this.stars, this.away, this.opacity);

  final List<({Offset home, Offset from})> stars;
  final double away;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final light = _starlight.withValues(alpha: opacity);
    final glow = Paint()
      ..color = light
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    final core = Paint()..color = light;
    for (final s in stars) {
      final at =
          Offset(s.home.dx * size.width, s.home.dy * size.height) +
          s.from * away;
      canvas
        ..drawCircle(at, 1.5, glow)
        ..drawCircle(at, 1.5, core);
    }
  }

  @override
  bool shouldRepaint(_GatherPainter old) =>
      old.away != away || old.opacity != opacity;
}
