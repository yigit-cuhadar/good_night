import 'dart:math' as math;
import 'dart:ui' show ImageFilter, lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff_motion.dart' show PuffKeys;
import 'film.dart';

const _fireflyCore = Color(0xFFFFD48A);

/// Where each firefly starts, in the garden.
const _garden = [
  Offset(112.6, 649.1),
  Offset(87.5, 590),
  Offset(275, 576.9),
  Offset(124.8, 616.1),
  Offset(28.9, 595.9),
  Offset(300.9, 664.8),
  Offset(348.7, 663.2),
  Offset(190.5, 658.2),
  Offset(148.6, 615.9),
  Offset(304.3, 663.8),
  Offset(213.5, 657.3),
  Offset(175.6, 583),
  Offset(110.6, 619.7),
  Offset(68.7, 623.8),
];

/// Where each is by 1.8 s, in mid-air.
const _midAir = [
  Offset(121.4, 447.5),
  Offset(52.8, 373.7),
  Offset(201, 356.9),
  Offset(171.1, 408.4),
  Offset(48.6, 428.4),
  Offset(274.6, 446.5),
  Offset(238.4, 449.1),
  Offset(204.6, 422.5),
  Offset(162, 375.2),
  Offset(328.9, 436.3),
  Offset(189.8, 438.7),
  Offset(187.4, 393.6),
  Offset(211.6, 392.2),
  Offset(154.6, 383.2),
];

/// Their line through the wordmark, by 3.2 s.
const _line = [
  Offset(86, 190),
  Offset(102.8, 201.4),
  Offset(119.5, 182.7),
  Offset(136.3, 183.4),
  Offset(153.1, 201.6),
  Offset(169.8, 189.1),
  Offset(186.6, 179),
  Offset(203.4, 198),
  Offset(220.2, 195.8),
  Offset(236.9, 178.2),
  Offset(253.7, 191.8),
  Offset(270.5, 200.6),
  Offset(287.2, 181.3),
  Offset(304, 185),
];

/// How many fireflies make the wordmark.
const fireflyCount = 14;

/// Firefly [i]'s place in the loose ring it settles in around the
/// wordmark.
Offset fireflyRing(int i) {
  final a = 2 * math.pi * i / fireflyCount;
  return Offset(195 + 152 * math.cos(a), 188 + 62 * math.sin(a));
}

/// Firefly [i] [t] seconds into the opening, on [filmFrame]: it fades in
/// in the garden from 0.1 s, fully lit at 0.4 + 0.04 × [i] s, rises to
/// mid-air by 1.8 s and to the line through the wordmark by 3.2 s, holds
/// till 4.0 s dimming to 90%, then scatters to its place in the ring by
/// 5.2 s at 80% and stays.
({Offset at, double opacity}) fireflyAt(int i, double t) {
  final keys = _fireflyKeys[i];
  return (at: Offset(keys.x.at(t), keys.y.at(t)), opacity: keys.opacity.at(t));
}

/// Each firefly's path and light over the opening.
final _fireflyKeys = [for (var i = 0; i < fireflyCount; i++) _fireflyKeysOf(i)];

({PuffKeys x, PuffKeys y, PuffKeys opacity}) _fireflyKeysOf(int i) {
  final lit = .4 + .04 * i;
  PuffKeys path(double Function(Offset) axis) => PuffKeys([
    (lit, axis(_garden[i])),
    (1.8, axis(_midAir[i])),
    (3.2, axis(_line[i])),
    (4, axis(_line[i])),
    (5.2, axis(fireflyRing(i))),
  ]);
  return (
    x: path((o) => o.dx),
    y: path((o) => o.dy),
    opacity: PuffKeys([(.1, 0), (lit, 1), (3.2, 1), (4, .9), (5.2, .8)]),
  );
}

/// The wordmark [t] seconds into the opening: hidden, blurred 10 px and
/// spaced 0.2 em until 3.0 s, formed by 4.2 s.
({double opacity, double blur, double spacing}) wordmarkAt(double t) {
  final formed = filmSpan(t, 3, 4.2);
  return (
    opacity: formed,
    blur: 10 * (1 - formed),
    spacing: lerpDouble(.2, -.01, formed)!,
  );
}

/// The opening's first seconds (GoodNight Studio › FireflyWordmark):
/// fireflies rise from the garden, gather in a line and GoodNight is born
/// from their light; then they scatter into a loose ring around it and
/// stay. Drawn on [filmFrame] scaled to its box, at [seconds] into the
/// opening.
class FireflyWordmark extends StatelessWidget {
  const FireflyWordmark({super.key, required this.seconds});

  final Animation<double> seconds;

  static const wordmark = 'GoodNight';

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return LayoutBuilder(
      builder: (context, box) {
        final scale = Offset(
          box.maxWidth / filmFrame.width,
          box.maxHeight / filmFrame.height,
        );
        return Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 160 * scale.dy,
              child: AnimatedBuilder(
                animation: seconds,
                builder: (context, _) {
                  final w = wordmarkAt(seconds.value);
                  if (w.opacity == 0) return const SizedBox(height: 56);
                  final text = Text(
                    wordmark,
                    textAlign: TextAlign.center,
                    style: GnType.hero.copyWith(
                      fontSize: 48,
                      height: 56 / 48,
                      letterSpacing: 48 * w.spacing,
                      color: gn.ink,
                      shadows: [
                        Shadow(
                          color: _fireflyCore.withValues(alpha: .5),
                          blurRadius: 24,
                        ),
                      ],
                    ),
                  );
                  return Opacity(
                    opacity: w.opacity,
                    child: w.blur < .05
                        ? text
                        : ImageFiltered(
                            imageFilter: ImageFilter.blur(
                              sigmaX: w.blur / 2,
                              sigmaY: w.blur / 2,
                            ),
                            child: text,
                          ),
                  );
                },
              ),
            ),
            IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _FirefliesPainter(seconds, scale, gn.accent),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FirefliesPainter extends CustomPainter {
  _FirefliesPainter(this.seconds, this.scale, this.glow)
    : super(repaint: seconds);

  final Animation<double> seconds;

  /// From [filmFrame] to the box, per axis.
  final Offset scale;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final t = seconds.value;
    final halo = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    final core = Paint();
    for (var i = 0; i < fireflyCount; i++) {
      final f = fireflyAt(i, t);
      if (f.opacity <= 0) continue;
      final at = Offset(f.at.dx * scale.dx, f.at.dy * scale.dy);
      canvas
        ..drawCircle(
          at,
          10,
          halo..color = glow.withValues(alpha: .55 * f.opacity),
        )
        ..drawCircle(
          at,
          5,
          core..color = _fireflyCore.withValues(alpha: f.opacity),
        );
    }
  }

  @override
  bool shouldRepaint(_FirefliesPainter old) =>
      old.seconds != seconds || old.scale != scale || old.glow != glow;
}
