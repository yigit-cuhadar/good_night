import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import 'sound_glyph.dart';

/// The [ListeningRing]'s measures (GoodNight Studio › ListeningRing), in
/// logical pixels.
abstract final class ListeningRingGeometry {
  /// The dashed ring's diameter.
  static const size = 300.0;

  static const puff = 110.0;

  /// The room's resting level, the green dashed ring around Puff.
  static const resting = 168.0;

  /// A sound kind's disc, centred on the dashed ring.
  static const kind = 56.0;

  /// Its label's line under the disc, and the gap above it.
  static const kindLabel = 16.0;
  static const kindGap = 4.0;

  /// How far the kinds reach past the dashed ring: half a disc on each
  /// side, and the label under the lowest.
  static const kindsWidth = size + kind;
  static const kindsHeight = size + kind + kindGap + kindLabel;

  /// A pulse's diameter before it is scaled.
  static const pulse = 120.0;
  static const pulses = 3;
  static const pulseLoop = Duration(milliseconds: 2400);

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

typedef _G = ListeningRingGeometry;

/// Puff listening to the room (GoodNight Studio › ListeningRing, L5 A):
/// Puff in the middle of a dashed ring; [pulsing] sends three rings out
/// from Puff. With [kinds], the four sounds a night tells apart sit on the
/// ring (snoring above, a cough right, talking below, noise left), those
/// in [kinds] lit; without, the ring is alone, as before the microphone is
/// asked for. [resting] draws the room's resting level around Puff.
class ListeningRing extends StatefulWidget {
  const ListeningRing({
    super.key,
    this.pulsing = false,
    this.puff = PuffState.idle,
    this.kinds,
    this.resting = false,
  });

  final bool pulsing;
  final PuffState puff;

  /// The kinds lit; null shows no kinds.
  final Set<GnSound>? kinds;
  final bool resting;

  /// A kind lighting up or going out.
  static const light = Duration(milliseconds: 240);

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
    final kinds = widget.kinds;
    final inset = kinds == null ? 0.0 : _G.kind / 2;
    final ring = Positioned(
      left: inset,
      top: inset,
      width: _G.size,
      height: _G.size,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _RingsPainter(
                pulse: widget.pulsing ? _pulse : null,
                dashes: gn.line,
                pulses: gn.stageLight,
                resting: widget.resting ? gn.success : null,
              ),
            ),
          ),
          Center(
            child: Puff(state: widget.puff, size: _G.puff),
          ),
        ],
      ),
    );
    return SizedBox(
      width: kinds == null ? _G.size : _G.kindsWidth,
      height: kinds == null ? _G.size : _G.kindsHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ring,
          if (kinds != null)
            for (final (sound, x, y) in const [
              (GnSound.snoring, .5, 0.0),
              (GnSound.cough, 1.0, .5),
              (GnSound.talking, .5, 1.0),
              (GnSound.noise, 0.0, .5),
            ])
              Positioned(
                left: x * _G.size,
                top: y * _G.size,
                width: _G.kind,
                child: _Kind(sound, lit: kinds.contains(sound)),
              ),
        ],
      ),
    );
  }
}

/// A sound kind's disc and label; lit, the disc glows amber.
class _Kind extends StatelessWidget {
  const _Kind(this.sound, {required this.lit});

  final GnSound sound;
  final bool lit;

  static String label(GnSound sound) => switch (sound) {
    GnSound.snoring => 'Snoring',
    GnSound.cough => 'Cough',
    GnSound.talking => 'Talking',
    GnSound.noise => 'Noise',
  };

  static GnIconData icon(GnSound sound) => switch (sound) {
    GnSound.snoring => GnIcons.snoring,
    GnSound.cough => GnIcons.cough,
    GnSound.talking => GnIcons.talking,
    GnSound.noise => GnIcons.noise,
  };

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Semantics(
      label: '${label(sound)}${lit ? ', heard' : ''}',
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: ListeningRing.light,
            width: ListeningRingGeometry.kind,
            height: ListeningRingGeometry.kind,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: lit ? gn.accent : gn.surface,
              border: Border.all(color: lit ? gn.accent : gn.line),
              boxShadow: [
                BoxShadow(
                  color: gn.accent.withValues(alpha: lit ? .6 : 0),
                  blurRadius: 24,
                ),
              ],
            ),
            child: Center(
              child: GnIcon(
                icon(sound),
                size: 24,
                color: lit ? gn.onAccent : gn.inkMuted,
              ),
            ),
          ),
          const SizedBox(height: ListeningRingGeometry.kindGap),
          SizedBox(
            height: ListeningRingGeometry.kindLabel,
            child: Text(
              label(sound),
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.visible,
              style: GnType.label.copyWith(
                fontWeight: FontWeight.w800,
                color: lit ? gn.ink : gn.inkMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The dashed ring, the resting level's dashed green ring when [resting]
/// is given and, while [pulse] runs, the rings pulsing from Puff.
class _RingsPainter extends CustomPainter {
  _RingsPainter({
    required this.pulse,
    required this.dashes,
    required this.pulses,
    required this.resting,
  }) : super(repaint: pulse);

  final Animation<double>? pulse;
  final Color dashes;
  final Color pulses;
  final Color? resting;

  static void _dashed(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint, {
    required double dash,
    required double gap,
  }) {
    final step = (dash + gap) / radius;
    final rect = Rect.fromCircle(center: center, radius: radius);
    for (var a = -math.pi / 2; a < 3 * math.pi / 2; a += step) {
      canvas.drawArc(rect, a, dash / radius, false, paint);
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    _dashed(
      canvas,
      center,
      ListeningRingGeometry.size / 2 - .5,
      Paint()
        ..color = dashes
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
      dash: 3,
      gap: 6,
    );
    final t = pulse?.value;
    if (t != null) {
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
    if (resting case final resting?) {
      _dashed(
        canvas,
        center,
        ListeningRingGeometry.resting / 2,
        Paint()
          ..color = resting.withValues(alpha: .85)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
        dash: 3,
        gap: 5,
      );
    }
  }

  @override
  bool shouldRepaint(_RingsPainter old) =>
      old.pulse != pulse ||
      old.dashes != dashes ||
      old.pulses != pulses ||
      old.resting != resting;
}
