import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import '../mascot/puff.dart';

/// Where the phone sleeps: the bed from above, the duvet, Puff asleep on
/// the pillow and the phone beside the pillow, face down, ringed in amber.
/// 132 wide beside a short text, 190 centred in a card.
class PlacementArt extends StatelessWidget {
  const PlacementArt({super.key, this.width = 190});

  final double width;

  @override
  Widget build(BuildContext context) {
    final height = width * 112 / 150;
    return Semantics(
      label: context.l10n.corePlacementLabel,
      image: true,
      excludeSemantics: true,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: CustomPaint(painter: _BedPainter(context.gn)),
            ),
            Positioned(
              left: width * .1,
              top: -height * .127,
              child: Puff(state: PuffState.asleep, size: width * .52),
            ),
          ],
        ),
      ),
    );
  }
}

/// The studio's drawing on its 150 × 112 grid.
class _BedPainter extends CustomPainter {
  const _BedPainter(this.c);

  final GnColors c;

  static const _sheet = Color(0xFFE6DEF8);
  static const _phone = Color(0xFF140F2E);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 150, size.height / 112);
    const bed = Rect.fromLTWH(6, 4, 138, 104);
    final rounded = RRect.fromRectAndRadius(bed, const Radius.circular(16));
    canvas
      ..drawRRect(rounded, Paint()..color = c.surfaceSunken)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(16, 12, 74, 30),
          const Radius.circular(12),
        ),
        Paint()..color = _sheet.withValues(alpha: .85),
      )
      ..save()
      ..clipRRect(rounded)
      ..drawRect(
        const Rect.fromLTWH(6, 60, 138, 48),
        Paint()..color = c.stageLight.withValues(alpha: .55),
      )
      ..restore()
      ..drawLine(
        const Offset(6, 60),
        const Offset(144, 60),
        Paint()
          ..color = _sheet.withValues(alpha: .5)
          ..strokeWidth = 2,
      )
      ..drawRRect(
        rounded,
        Paint()
          ..color = c.lineStrong
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..drawCircle(
        const Offset(113, 28),
        20,
        Paint()..color = c.accent.withValues(alpha: .16),
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(104, 12, 18, 32),
          const Radius.circular(5),
        ),
        Paint()..color = _phone,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(104, 12, 18, 32),
          const Radius.circular(5),
        ),
        Paint()
          ..color = c.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(107.5, 15.5, 7, 7),
          const Radius.circular(2.2),
        ),
        Paint()
          ..color = c.inkSubtle
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      );
  }

  @override
  bool shouldRepaint(_BedPainter old) => old.c != c;
}
