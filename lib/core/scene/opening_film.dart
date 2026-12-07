import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import '../mascot/puff_motion.dart' show PuffKeys;
import 'film.dart';
import 'firefly_wordmark.dart';
import 'panorama.dart';
import 'star_field.dart';

/// The dusk sky over the opening's garden, darkest at the top.
const openingDusk = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF0B0822), Color(0xFF1A1242), Color(0xFF2A1C55)],
  stops: [0, .3, .46],
);

const _puffX = PuffKeys([
  (2.2, -330),
  (2.8, -230),
  (3.4, -140),
  (4, -50),
  (4.5, 10),
  (5, 0),
]);
const _puffY = PuffKeys([
  (2.2, -70),
  (2.8, -30),
  (3.4, -62),
  (4, -14),
  (4.5, 8),
  (5, 0),
]);
const _puffTurn = PuffKeys([
  (2.2, -14),
  (2.8, -8),
  (3.4, 5),
  (4, -4),
  (4.5, 3),
  (5, 0),
]);

/// Puff [t] seconds into the opening: it appears at 2.1 s 330 px left of
/// its place and 70 up, tilted -14°, rides the breeze home by 5.0 s, idle
/// until 4.65 s and happy after.
({Offset offset, double turn, double opacity, PuffState state}) openingPuffAt(
  double t,
) => (
  offset: Offset(_puffX.at(t), _puffY.at(t)),
  turn: _puffTurn.at(t),
  opacity: filmSpan(t, 2.1, 2.2),
  state: t < 4.65 ? PuffState.idle : PuffState.happy,
);

/// Breeze stroke [i] (of three, 0.3 s apart) [t] seconds into the opening:
/// how far right of the left edge it is and how strong. It fades in to 50%
/// from 1.9 s to 2.2 s, crosses to x 300 by 3.8 s and is gone by 4.2 s.
({double x, double opacity}) breezeAt(int i, double t) {
  final s = t - .3 * i;
  return (
    x: const PuffKeys([
      (1.9, -180),
      (2.2, -60),
      (3.8, 300),
      (4.2, 420),
    ], curve: Curves.linear).at(s),
    opacity: const PuffKeys([
      (1.9, 0),
      (2.2, .5),
      (3.8, .4),
      (4.2, 0),
    ], curve: Curves.linear).at(s),
  );
}

/// How far the subtitle and the buttons have come in [t] seconds into the
/// opening (0 hidden, 1 in place), and how strongly "Tap to skip" shows.
({double subtitle, double actions, double skipHint}) openingTextAt(double t) =>
    (
      subtitle: filmSpan(t, 4.8, 5.5),
      actions: filmSpan(t, 5.6, 6.3),
      skipHint:
          filmSpan(t, 0, .1, Curves.linear) *
          (1 - filmSpan(t, 5.2, 5.35, Curves.linear)),
    );

/// Onboarding's opening (GoodNight Studio › FireflyWordmark, O13 A): on
/// the dusk garden the fireflies become GoodNight, a breeze carries Puff
/// in, then [subtitle] and [actions] follow, 6.3 s in all. A tap calls
/// [onSkip] and jumps to the settled frame; [onDone] follows either, and
/// [actions] work from then. Fills its box.
class OpeningFilm extends StatelessWidget {
  const OpeningFilm({
    super.key,
    required this.subtitle,
    required this.actions,
    required this.onSkip,
    required this.onDone,
  });

  final Widget subtitle;
  final Widget actions;
  final VoidCallback onSkip;
  final VoidCallback onDone;

  static const length = Duration(milliseconds: 6300);

  @override
  Widget build(BuildContext context) => FilmPlayer(
    length: length,
    onSkip: onSkip,
    onDone: onDone,
    builder: (context, seconds) => LayoutBuilder(
      builder: (context, box) {
        final sx = box.maxWidth / filmFrame.width;
        final sy = box.maxHeight / filmFrame.height;
        Widget rising(
          double Function(double t) shown,
          double rise,
          Widget child,
        ) => AnimatedBuilder(
          animation: seconds,
          child: child,
          builder: (context, child) {
            final f = shown(seconds.value);
            return Opacity(
              opacity: f,
              child: Transform.translate(
                offset: Offset(0, rise * (1 - f)),
                child: child,
              ),
            );
          },
        );
        return Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(gradient: openingDusk),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 400 * sy,
              child: const StarField(sky: false),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 384 * sy,
              bottom: 0,
              child: Panorama(position: panoramaPosition(1)),
            ),
            // The dusk sky running down into the panorama's.
            Positioned(
              left: 0,
              right: 0,
              top: 383 * sy,
              height: 110,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      openingDusk.colors.last,
                      openingDusk.colors.last.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            RepaintBoundary(
              child: CustomPaint(
                painter: _BreezePainter(
                  seconds,
                  Offset(sx, sy),
                  context.gn.ink,
                ),
              ),
            ),
            Positioned(
              left: 130 * sx,
              top: 372 * sy,
              child: AnimatedBuilder(
                animation: seconds,
                builder: (context, _) {
                  final p = openingPuffAt(seconds.value);
                  if (p.opacity == 0) return const SizedBox.shrink();
                  return Transform.translate(
                    offset: p.offset,
                    child: Transform.rotate(
                      angle: p.turn * math.pi / 180,
                      child: Opacity(
                        opacity: p.opacity,
                        child: Puff(state: p.state, size: 130),
                      ),
                    ),
                  );
                },
              ),
            ),
            FireflyWordmark(seconds: seconds),
            Positioned(
              left: 30,
              right: 30,
              top: 244 * sy,
              child: rising((t) => openingTextAt(t).subtitle, 10, subtitle),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 26,
              child: rising((t) => openingTextAt(t).actions, 40, actions),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 40,
              child: rising(
                (t) => openingTextAt(t).skipHint,
                0,
                const FilmSkipHint(),
              ),
            ),
          ],
        );
      },
    ),
  );
}

/// The three breeze strokes that carry Puff in.
class _BreezePainter extends CustomPainter {
  _BreezePainter(this.seconds, this.scale, this.ink) : super(repaint: seconds);

  final Animation<double> seconds;
  final Offset scale;
  final Color ink;

  static final _stroke = Path()
    ..moveTo(2, 14)
    ..cubicTo(30, 2, 60, 22, 90, 12)
    ..cubicTo(120, 2, 126, 6, 138, 10);

  @override
  void paint(Canvas canvas, Size size) {
    final t = seconds.value;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final (i, top) in const [390.0, 430.0, 470.0].indexed) {
      final b = breezeAt(i, t);
      if (b.opacity <= 0) continue;
      canvas.drawPath(
        _stroke.shift(Offset(b.x * scale.dx, top * scale.dy)),
        paint..color = ink.withValues(alpha: .6 * b.opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_BreezePainter old) =>
      old.seconds != seconds || old.scale != scale || old.ink != ink;
}
