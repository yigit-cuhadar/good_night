import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../mascot/puff.dart';
import 'film.dart';
import 'scene_moon.dart';
import 'sky_bodies.dart';

/// Where the camera stands on the bed: [scale] about [filmFrame]'s top
/// left, then shifted by [shift].
class MattressView {
  const MattressView(this.scale, this.shift);

  final double scale;
  final Offset shift;

  /// The whole bed.
  static const wide = MattressView(1, Offset.zero);

  /// In the cut, by the pillow.
  static const cut = MattressView(1.9, Offset(-52, -465.4));

  /// The sky over the bed, where the night's sounds hang.
  static const sky = MattressView(1.2, Offset(-33, -104));

  static MattressView lerp(MattressView a, MattressView b, double t) =>
      MattressView(
        lerpDouble(a.scale, b.scale, t)!,
        Offset.lerp(a.shift, b.shift, t)!,
      );

  @override
  bool operator ==(Object other) =>
      other is MattressView && other.scale == scale && other.shift == shift;

  @override
  int get hashCode => Object.hash(scale, shift);
}

/// A ring from the phone [since] seconds after it began: it appears at
/// 75% in 0.06 s, then grows from 50% to 260% while it fades out in 0.9 s.
/// Null before it begins and after it has faded.
({double scale, double opacity})? phoneRingAt(double since) {
  if (since < 0 || since >= .96) return null;
  if (since < .06) {
    return (scale: .5, opacity: .75 * Curves.easeOut.transform(since / .06));
  }
  final grow = Curves.easeOut.transform((since - .06) / .9);
  return (scale: lerpDouble(.5, 2.6, grow)!, opacity: .75 * (1 - grow));
}

/// The night tour's bed from the side (GoodNight Studio › MattressCut),
/// seen from [view]: the mattress cut open as far as [open] (0 shut, 1
/// open) with the phone by the pillow, Puff asleep under the blanket,
/// the [rings] spreading from the phone, and [moon] in the window. Fills
/// its box with [filmFrame] fitted into it ([filmFit]).
class MattressCut extends StatelessWidget {
  const MattressCut({
    super.key,
    required this.view,
    required this.open,
    required this.moon,
    this.rings = const [],
  });

  final MattressView view;
  final double open;
  final SceneMoon moon;
  final List<({double scale, double opacity})> rings;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return LayoutBuilder(
      builder: (context, box) {
        final fit = filmFit(box.biggest);
        final camera = Matrix4.identity()
          ..translateByDouble(fit.left, fit.top, 0, 1)
          ..scaleByDouble(fit.scale, fit.scale, 1, 1)
          ..translateByDouble(view.shift.dx, view.shift.dy, 0, 1)
          ..scaleByDouble(view.scale, view.scale, 1, 1);
        return ExcludeSemantics(
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [nightSkyTop, gn.groundDeep],
                    ),
                  ),
                ),
                RepaintBoundary(
                  child: CustomPaint(
                    painter: _MoonPainter(
                      filmPoint(box.biggest, const Offset(340, 270)),
                      17 * fit.scale,
                      moon,
                    ),
                  ),
                ),
                Transform(
                  transform: camera,
                  child: OverflowBox(
                    alignment: Alignment.topLeft,
                    minWidth: filmFrame.width,
                    maxWidth: filmFrame.width,
                    minHeight: filmFrame.height,
                    maxHeight: filmFrame.height,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: CustomPaint(painter: _BedPainter(gn, open)),
                          ),
                        ),
                        const Positioned(
                          left: 100,
                          top: 378,
                          child: Puff(state: PuffState.asleep, size: 100),
                        ),
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: CustomPaint(
                              painter: _CoverPainter(gn, rings),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MoonPainter extends CustomPainter {
  const _MoonPainter(this.centre, this.radius, this.moon);

  final Offset centre;
  final double radius;
  final SceneMoon moon;

  @override
  void paint(Canvas canvas, Size size) =>
      paintMoon(canvas, centre, radius, moon);

  @override
  bool shouldRepaint(_MoonPainter old) =>
      old.centre != centre || old.radius != radius || old.moon != moon;
}

RRect _r(double x, double y, double w, double h, double r) =>
    RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r));

/// The bed under Puff: headboard, frame, legs, mattress, pillow and phone,
/// and the cut through the mattress over it, [open] strong.
class _BedPainter extends CustomPainter {
  const _BedPainter(this.c, this.open);

  final GnColors c;
  final double open;

  /// The springs inside the mattress.
  static final _springs = () {
    final path = Path()
      ..moveTo(50, 504)
      ..lineTo(54, 492);
    for (var x = 63.0, low = true; x <= 342; x += 9, low = !low) {
      path.lineTo(x, low ? 512 : 492);
    }
    return path;
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final surface = Paint()..color = c.surface;
    final ink = Paint()..color = c.ink;
    canvas
      ..drawRRect(_r(36, 378, 16, 192, 6), surface)
      ..drawRRect(
        _r(44, 516, 306, 22, 6),
        Paint()..color = c.surface.withValues(alpha: .8),
      )
      ..drawRRect(_r(58, 536, 10, 34, 3), surface)
      ..drawRRect(_r(326, 536, 10, 34, 3), surface)
      ..drawRRect(_r(44, 468, 306, 50, 12), surface)
      ..drawLine(
        const Offset(50, 470),
        const Offset(344, 470),
        Paint()
          ..color = c.ink.withValues(alpha: .55)
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round,
      )
      ..drawOval(
        Rect.fromCenter(center: const Offset(128, 458), width: 68, height: 24),
        Paint()..color = c.ink.withValues(alpha: .8),
      )
      ..drawRRect(_r(57, 462, 36, 6, 3), ink)
      ..drawRRect(
        _r(60, 463, 30, 2, 1),
        Paint()..color = c.accent.withValues(alpha: .7),
      );
    if (open <= 0) return;
    canvas.saveLayer(
      null,
      Paint()..color = Color.fromRGBO(0, 0, 0, open.clamp(0, 1)),
    );
    final mattress = _r(44, 468, 306, 50, 12);
    canvas
      ..drawRRect(mattress, Paint()..color = c.groundDeep)
      ..drawRRect(
        _r(44, 468, 306, 5, 2),
        Paint()..color = c.ink.withValues(alpha: .7),
      )
      ..drawRect(
        const Rect.fromLTWH(44, 473, 306, 15),
        Paint()..color = c.stageLight.withValues(alpha: .28),
      )
      ..drawPath(
        _springs,
        Paint()
          ..color = c.inkMuted.withValues(alpha: .6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..drawRect(const Rect.fromLTWH(44, 513, 306, 5), surface)
      ..drawRRect(
        mattress,
        Paint()
          ..color = c.lineStrong
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..drawRRect(_r(57, 462, 36, 6, 3), ink)
      ..drawRRect(
        _r(57, 462, 36, 6, 3),
        Paint()
          ..color = c.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_BedPainter old) => old.c != c || old.open != open;
}

/// The blanket over Puff and the rings spreading from the phone.
class _CoverPainter extends CustomPainter {
  const _CoverPainter(this.c, this.rings);

  final GnColors c;
  final List<({double scale, double opacity})> rings;

  static final _blanket = Path()
    ..moveTo(150, 472)
    ..lineTo(150, 460)
    ..quadraticBezierTo(190, 448, 240, 454)
    ..quadraticBezierTo(290, 460, 330, 460)
    ..lineTo(332, 472)
    ..close();

  /// The ring around the phone at full size.
  static final _ring = Rect.fromCenter(
    center: const Offset(75, 465),
    width: 44,
    height: 16,
  );

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      _blanket,
      Paint()..color = c.accentSoft.withValues(alpha: .95),
    );
    for (final ring in rings) {
      final r = Rect.fromCenter(
        center: _ring.center,
        width: _ring.width * ring.scale,
        height: _ring.height * ring.scale,
      );
      final stroke = 1.5 * ring.scale;
      canvas
        ..drawOval(
          r,
          Paint()
            ..color = c.stageLight.withValues(alpha: ring.opacity * .8)
            ..style = PaintingStyle.stroke
            ..strokeWidth = stroke * 2
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 * ring.scale),
        )
        ..drawOval(
          r,
          Paint()
            ..color = c.stageLight.withValues(alpha: ring.opacity)
            ..style = PaintingStyle.stroke
            ..strokeWidth = stroke,
        );
    }
  }

  @override
  bool shouldRepaint(_CoverPainter old) =>
      old.c != c || !listEquals(old.rings, rings);
}
