import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';

/// The [ListeningRing]'s measures (GoodNight Studio › ListeningRing), in
/// logical pixels.
abstract final class ListeningRingGeometry {
  /// The dashed ring's diameter, which is the component's width.
  static const size = 300.0;

  /// With the readout under the ring.
  static const height = 362.0;

  /// Where the readout's box starts.
  static const readoutTop = 308.0;

  static const puff = 110.0;

  /// A pulse's diameter before it is scaled.
  static const pulse = 120.0;
  static const pulses = 3;
  static const pulseLoop = Duration(milliseconds: 2400);

  /// The level ring sits at Puff's edge at [quietDb] and reaches the dashed
  /// ring at [loudDb].
  static const quietDb = 30.0;
  static const loudDb = 90.0;

  /// The level ring's diameter at [quietDb].
  static const puffEdge = 132.0;

  /// The level ring's outer diameter at [db], border included.
  static double levelDiameter(double db) => lerpDouble(
    puffEdge,
    size,
    ((db - quietDb) / (loudDb - quietDb)).clamp(0, 1),
  )!;

  /// Pulse [i]'s scale and opacity [t] of the way through the loop: each
  /// grows from 70 % to 230 % and fades from 70 % to nothing, a third of the
  /// loop after the one before.
  static ({double scale, double opacity}) pulseAt(int i, double t) {
    final grown = Curves.easeOut.transform((t - i / pulses) % 1);
    return (
      scale: lerpDouble(.7, 2.3, grown)!,
      opacity: lerpDouble(.7, 0, grown)!,
    );
  }
}

/// Puff listening to the room (GoodNight Studio › ListeningRing): Puff in
/// the middle of a dashed ring, an amber ring growing with the room's
/// [level] and, under it, the level in whole decibels. No sound kinds.
/// [pulsing] sends three rings out from Puff. A null [level] shows no
/// level ring and a dash; without [readout] there is no figure at all, as
/// before the microphone is asked for.
class ListeningRing extends StatefulWidget {
  const ListeningRing({
    super.key,
    this.level,
    this.pulsing = false,
    this.readout = true,
    this.puff = PuffState.idle,
  });

  /// The room's level in dB.
  final int? level;
  final bool pulsing;
  final bool readout;
  final PuffState puff;

  /// The level ring following a new level.
  static const follow = Duration(milliseconds: 120);

  @override
  State<ListeningRing> createState() => _ListeningRingState();
}

class _ListeningRingState extends State<ListeningRing>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(
    vsync: this,
    duration: ListeningRingGeometry.pulseLoop,
  );

  @override
  void initState() {
    super.initState();
    _run();
  }

  @override
  void didUpdateWidget(ListeningRing old) {
    super.didUpdateWidget(old);
    if (old.pulsing != widget.pulsing) _run();
  }

  void _run() => widget.pulsing ? _pulse.repeat() : _pulse.stop();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final level = widget.level;
    const size = ListeningRingGeometry.size;
    return Semantics(
      label: !widget.readout
          ? null
          : level == null
          ? 'Room level unknown'
          : 'Room level $level decibels',
      excludeSemantics: true,
      child: SizedBox(
        width: size,
        height: ListeningRingGeometry.height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              bottom: ListeningRingGeometry.height - size,
              child: CustomPaint(
                painter: _RingsPainter(
                  pulse: widget.pulsing ? _pulse : null,
                  dashes: gn.line,
                  pulses: gn.stageLight,
                ),
              ),
            ),
            if (level != null)
              Positioned(
                left: 0,
                top: 0,
                width: size,
                height: size,
                child: Center(
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(
                      end: ListeningRingGeometry.levelDiameter(
                        level.toDouble(),
                      ),
                    ),
                    duration: ListeningRing.follow,
                    curve: Curves.easeOut,
                    builder: (context, diameter, _) => _LevelRing(diameter),
                  ),
                ),
              ),
            Positioned(
              left: 0,
              top: 0,
              width: size,
              height: size,
              child: Center(
                child: Puff(
                  state: widget.puff,
                  size: ListeningRingGeometry.puff,
                ),
              ),
            ),
            if (widget.readout)
              Positioned(
                left: 0,
                right: 0,
                top: ListeningRingGeometry.readoutTop,
                child: _Readout(level),
              ),
          ],
        ),
      ),
    );
  }
}

/// The glowing amber ring at the room's level.
class _LevelRing extends StatelessWidget {
  const _LevelRing(this.diameter);

  final double diameter;

  @override
  Widget build(BuildContext context) {
    final accent = context.gn.accent;
    return SizedBox.square(
      dimension: diameter,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: accent, width: 3),
          gradient: RadialGradient(
            colors: [
              accent.withValues(alpha: 0),
              accent.withValues(alpha: .22),
              accent.withValues(alpha: 0),
            ],
            stops: const [.62, .88, 1],
          ),
          boxShadow: [
            BoxShadow(color: accent.withValues(alpha: .55), blurRadius: 28),
          ],
        ),
      ),
    );
  }
}

/// The level in whole decibels, or a dash.
class _Readout extends StatelessWidget {
  const _Readout(this.level);

  final int? level;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final none = level == null;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          none ? '–' : '$level',
          style: GnType.score.copyWith(
            fontSize: 44,
            height: 48 / 44,
            color: none ? gn.inkSubtle : gn.ink,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          'dB',
          style: GnType.pageTitle.copyWith(
            color: none ? gn.inkSubtle : gn.inkMuted,
          ),
        ),
      ],
    );
  }
}

/// The dashed ring and, while [pulse] runs, the rings pulsing from Puff.
class _RingsPainter extends CustomPainter {
  _RingsPainter({
    required this.pulse,
    required this.dashes,
    required this.pulses,
  }) : super(repaint: pulse);

  final Animation<double>? pulse;
  final Color dashes;
  final Color pulses;

  static const _dash = 3.0;
  static const _gap = 6.0;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = ListeningRingGeometry.size / 2 - .5;
    final dash = Paint()
      ..color = dashes
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final step = (_dash + _gap) / radius;
    final rect = Rect.fromCircle(center: center, radius: radius);
    for (var a = -math.pi / 2; a < 3 * math.pi / 2; a += step) {
      canvas.drawArc(rect, a, _dash / radius, false, dash);
    }
    final t = pulse?.value;
    if (t == null) return;
    for (var i = 0; i < ListeningRingGeometry.pulses; i++) {
      final (:scale, :opacity) = ListeningRingGeometry.pulseAt(i, t);
      canvas.drawCircle(
        center,
        (ListeningRingGeometry.pulse / 2 - 1) * scale,
        Paint()
          ..color = pulses.withValues(alpha: opacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 * scale,
      );
    }
  }

  @override
  bool shouldRepaint(_RingsPainter old) =>
      old.pulse != pulse || old.dashes != dashes || old.pulses != pulses;
}
