import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';

/// Where a [GnScoreRing] sits, which sets its size and colours.
enum GnScoreRingSize {
  /// On a card: 104.
  card(104, 10, 31),

  /// On the scene: 118, white track and text.
  scene(118, 11, 35),

  /// Beside a row, no band word: 44.
  small(44, 5, 15);

  const GnScoreRingSize(this.diameter, this.stroke, this.figure);

  final double diameter;
  final double stroke;

  /// The score's font size.
  final double figure;
}

/// The night's score: an amber arc over a track with the score inside and its
/// band word under it. The arc draws in over 600 ms (and follows a changed
/// score); with Reduce Motion it is simply there. A null [score] shows a dash
/// and [emptyReason].
class GnScoreRing extends StatelessWidget {
  const GnScoreRing({
    super.key,
    required this.score,
    this.word,
    this.emptyReason,
    this.size = GnScoreRingSize.card,
  });

  /// 0 to 100, or null while there is not enough data.
  final int? score;

  /// Poor, Fair, Good or Great; the caller's word. Not shown when small.
  final String? word;

  /// Why there is no score yet.
  final String? emptyReason;
  final GnScoreRingSize size;

  static const _sceneMuted = Color(0xFFE6DFFF);
  static const _sceneTrack = Color(0x2EFFFFFF);

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final scene = size == GnScoreRingSize.scene;
    final ink = scene ? const Color(0xFFFFFFFF) : gn.ink;
    final muted = scene ? _sceneMuted : gn.inkMuted;
    final fraction = score == null ? 0.0 : score!.clamp(0, 100) / 100;
    final line = score == null
        ? emptyReason
        : (size == GnScoreRingSize.small ? null : word);
    const duration = Duration(milliseconds: 600);
    return Semantics(
      label: switch ((score, emptyReason, word)) {
        (null, null, _) => context.l10n.coreScoreNone,
        (null, final reason?, _) => context.l10n.coreScoreNoneReason(reason),
        (final score?, _, null) => context.l10n.coreScore(score),
        (final score?, _, final word?) => context.l10n.coreScoreWord(
          score,
          word,
        ),
      },
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size.diameter,
        child: Stack(
          alignment: Alignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: fraction),
              duration: duration,
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => CustomPaint(
                size: Size.square(size.diameter),
                painter: _RingPainter(
                  fraction: value,
                  stroke: size.stroke,
                  track: scene ? _sceneTrack : gn.surfaceSunken,
                  arc: gn.accent,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: size.stroke + 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    score?.toString() ?? '–',
                    style: GnType.score.copyWith(
                      fontSize: size.figure,
                      height: 1,
                      color: ink,
                    ),
                  ),
                  if (line != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        line,
                        textAlign: TextAlign.center,
                        style: GnType.label.copyWith(
                          fontWeight: FontWeight.w400,
                          color: muted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.fraction,
    required this.stroke,
    required this.track,
    required this.arc,
  });

  final double fraction;
  final double stroke;
  final Color track;
  final Color arc;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: (size.width - stroke) / 2,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = track);
    if (fraction > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * fraction,
        false,
        paint..color = arc,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction ||
      old.stroke != stroke ||
      old.track != track ||
      old.arc != arc;
}
