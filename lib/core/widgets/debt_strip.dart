import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'chart_paint.dart';

/// The nights behind a sleep debt, around a zero line: a night under the
/// goal hangs down in line-strong by its shortfall, a night over rises in
/// green by what it pays back; the first and last day under it.
class GnDebtStrip extends StatelessWidget {
  /// [minutesAsleep] has one entry per day of [days], null for a day
  /// without a night.
  const GnDebtStrip({
    super.key,
    required this.days,
    required this.minutesAsleep,
    required this.goalMinutes,
    required this.semanticLabel,
  });

  final List<DateTime> days;
  final List<int?> minutesAsleep;
  final int goalMinutes;
  final String semanticLabel;

  static const height = 76.0;

  @override
  Widget build(BuildContext context) {
    assert(minutesAsleep.length == days.length);
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(
          painter: _DebtStripPainter(
            colors: context.gn,
            labels: GnChartPaint.dayLabels(days),
            minutesAsleep: minutesAsleep,
            goalMinutes: goalMinutes,
          ),
        ),
      ),
    );
  }
}

class _DebtStripPainter extends CustomPainter {
  _DebtStripPainter({
    required this.colors,
    required this.labels,
    required this.minutesAsleep,
    required this.goalMinutes,
  });

  final GnColors colors;
  final List<String?> labels;
  final List<int?> minutesAsleep;
  final int goalMinutes;

  static const _zero = 22.0;
  static const _barWidth = 12.0;

  /// Pixels per minute off the goal; a bar stops at [_down] or [_up].
  static const _scale = .18;
  static const _down = 44.0;
  static const _up = 20.0;
  static const _labelY = 69.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawLine(
      const Offset(0, _zero),
      Offset(size.width, _zero),
      Paint()..color = colors.lineStrong,
    );
    final slot = size.width / minutesAsleep.length;
    for (final (i, asleep) in minutesAsleep.indexed) {
      if (asleep == null || asleep == goalMinutes) continue;
      final x = i * slot + (slot - _barWidth) / 2;
      final off = (asleep - goalMinutes) * _scale;
      final rect = off < 0
          ? Rect.fromLTWH(x, _zero + 2, _barWidth, math.min(-off, _down))
          : Rect.fromLTRB(
              x,
              _zero - 2 - math.min(off, _up),
              x + _barWidth,
              _zero - 2,
            );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(4)),
        Paint()..color = off < 0 ? colors.lineStrong : colors.success,
      );
    }
    final first = labels.first;
    final last = labels.last;
    if (first != null) {
      GnChartPaint.label(canvas, first, 0, _labelY, colors.inkSubtle);
    }
    if (last != null && labels.length > 1) {
      GnChartPaint.label(
        canvas,
        last,
        size.width,
        _labelY,
        colors.inkSubtle,
        align: TextAlign.right,
      );
    }
  }

  @override
  bool shouldRepaint(_DebtStripPainter old) =>
      old.colors != colors ||
      !listEquals(old.labels, labels) ||
      !listEquals(old.minutesAsleep, minutesAsleep) ||
      old.goalMinutes != goalMinutes;
}
