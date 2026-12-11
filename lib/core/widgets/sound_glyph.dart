import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';

/// A sound of the night as the app names it.
enum GnSound { snoring, cough, talking, noise }

/// [sound]'s name in [l10n]'s words.
String gnSoundName(GnSound sound, AppLocalizations l10n) => switch (sound) {
  GnSound.snoring => l10n.coreSoundSnoring,
  GnSound.cough => l10n.coreSoundCough,
  GnSound.talking => l10n.coreSoundTalking,
  GnSound.noise => l10n.coreSoundNoise,
};

/// The glyph of a [GnSound], drawn on a 56 grid: snoring a violet wave,
/// a cough a moonlight burst, talking amber rings, each with a glow; a
/// loud noise a grey jagged line without one (the NoiseGlyph). [muted] is
/// the grey, glowless form.
class GnSoundGlyph extends StatelessWidget {
  const GnSoundGlyph(
    this.sound, {
    super.key,
    this.size = 28,
    this.muted = false,
  });

  final GnSound sound;
  final double size;
  final bool muted;

  /// The cough's colour, the moon's light: an illustration colour, not a
  /// role.
  static const coughColor = Color(0xFFFFE9B8);

  /// The colour of [sound], as its lane mark also uses it.
  static Color colorOf(GnColors c, GnSound sound) => switch (sound) {
    GnSound.snoring => c.stageLight,
    GnSound.cough => coughColor,
    GnSound.talking => c.accent,
    GnSound.noise => c.inkSubtle,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _GlyphPainter(
          sound,
          muted ? c.inkSubtle : colorOf(c, sound),
          glow: !muted && sound != GnSound.noise,
        ),
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter(this.sound, this.color, {required this.glow});

  final GnSound sound;
  final Color color;
  final bool glow;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 56);
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = sound == GnSound.snoring ? 4 : 3.6;
    final fill = Paint()..color = color;
    if (glow) {
      // The drawings' 4 px drop shadow (a 2 px sigma), in grid units.
      final blur = MaskFilter.blur(BlurStyle.normal, 2 * 56 / size.width);
      final halo = Paint()
        ..color = color.withValues(alpha: .7)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = stroke.strokeWidth
        ..maskFilter = blur;
      _draw(
        canvas,
        halo,
        Paint()
          ..color = halo.color
          ..maskFilter = blur,
      );
    }
    _draw(canvas, stroke, fill);
  }

  void _draw(Canvas canvas, Paint stroke, Paint fill) {
    switch (sound) {
      case GnSound.snoring:
        canvas.drawPath(
          Path()
            ..moveTo(2, 28)
            ..quadraticBezierTo(8, 14, 14, 28)
            ..quadraticBezierTo(20, 42, 26, 28)
            ..quadraticBezierTo(32, 14, 38, 28)
            ..quadraticBezierTo(44, 42, 50, 28),
          stroke,
        );
      case GnSound.cough:
        const rays = [
          (37.0, 28.0, 44.0, 28.0),
          (34.4, 34.4, 42.8, 42.8),
          (28.0, 37.0, 28.0, 44.0),
          (21.6, 34.4, 13.2, 42.8),
          (19.0, 28.0, 12.0, 28.0),
          (21.6, 21.6, 13.2, 13.2),
          (28.0, 19.0, 28.0, 12.0),
          (34.4, 21.6, 42.8, 13.2),
        ];
        for (final (x1, y1, x2, y2) in rays) {
          canvas.drawLine(Offset(x1, y1), Offset(x2, y2), stroke);
        }
        canvas.drawCircle(const Offset(28, 28), 4.5, fill);
      case GnSound.talking:
        canvas.drawCircle(const Offset(14, 28), 3.5, fill);
        for (final (x, top, radius, alpha) in const [
          (22.0, 19.0, 13.0, 1.0),
          (30.0, 13.0, 21.0, 1.0),
          (38.0, 7.0, 29.0, .6),
        ]) {
          canvas.drawPath(
            Path()
              ..moveTo(x, top)
              ..arcToPoint(
                Offset(x, 56 - top),
                radius: Radius.circular(radius),
              ),
            Paint.from(stroke)..color = stroke.color.withValues(alpha: alpha),
          );
        }
      case GnSound.noise:
        canvas.drawPath(
          Path()..addPolygon(const [
            Offset(3, 30),
            Offset(12, 30),
            Offset(16, 20),
            Offset(22, 40),
            Offset(28, 12),
            Offset(34, 42),
            Offset(39, 24),
            Offset(42, 30),
            Offset(53, 30),
          ], false),
          stroke,
        );
    }
  }

  @override
  bool shouldRepaint(_GlyphPainter old) =>
      old.sound != sound || old.color != color || old.glow != glow;
}
