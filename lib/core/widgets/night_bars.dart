import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'chart_paint.dart';
import 'gn_time_format.dart';

/// A bar per day of a period against a dashed line, the newest on the
/// right. [GnNightBars.score]: amber bars, the newest full and the rest at
/// 80 %, a dashed ink line at the average. [GnNightBars.timeAsleep]: sunken
/// bars on a 0 → 9 h scale, a dashed amber line at the goal, and a night
/// that reaches the goal fills amber. A week's bars stand over day letters;
/// a longer period's thin bars over its first and last day.
class GnNightBars extends StatelessWidget {
  /// [scores] has one entry per day of [days], null for a day without a
  /// night; [average] draws its line when given.
  const GnNightBars.score({
    super.key,
    required this.days,
    required List<int?> scores,
    this.average,
    required this.semanticLabel,
  }) : values = scores,
       goalMinutes = null;

  /// [minutes] asleep, one per day of [days] as in [GnNightBars.score].
  const GnNightBars.timeAsleep({
    super.key,
    required this.days,
    required List<int?> minutes,
    required int this.goalMinutes,
    required this.semanticLabel,
  }) : values = minutes,
       average = null;

  final List<DateTime> days;
  final List<int?> values;
  final int? average;
  final int? goalMinutes;
  final String semanticLabel;

  static const height = 130.0;

  @override
  Widget build(BuildContext context) {
    assert(values.length == days.length);
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(
          painter: _NightBarsPainter(
            colors: context.gn,
            labels: GnChartPaint.dayLabels(days),
            values: values,
            average: average,
            goalMinutes: goalMinutes,
          ),
        ),
      ),
    );
  }
}

class _NightBarsPainter extends CustomPainter {
  _NightBarsPainter({
    required this.colors,
    required this.labels,
    required this.values,
    required this.average,
    required this.goalMinutes,
  });

  final GnColors colors;
  final List<String?> labels;
  final List<int?> values;
  final int? average;
  final int? goalMinutes;

  /// Between the widest label on the left and the plot.
  static const _labelGap = 8.0;
  static const _bottom = 110.0;
  static const _labelY = 122.0;
  static const _hours = 9 * 60;

  bool get _score => goalMinutes == null;

  @override
  void paint(Canvas canvas, Size size) {
    final max = _score ? 100 : _hours;
    double y(num value) => _bottom - (value.clamp(0, max) / max) * _bottom;
    final gridLines = _score
        ? const [(50, '50'), (100, '100')]
        : [(4 * 60, gnFormatDuration(const Duration(hours: 4)))];
    final (lineValue, lineColor, lineText) = _score
        ? (average, colors.ink.withValues(alpha: .7), '${average ?? ''}')
        : (
            goalMinutes,
            colors.accent,
            gnFormatDuration(Duration(minutes: goalMinutes!)),
          );
    final left = GnChartPaint.gutter([
      for (final (_, text) in gridLines) text,
      if (lineValue != null) lineText,
    ], gap: _labelGap);
    final grid = Paint()
      ..color = colors.line
      ..strokeWidth = 1;
    for (final (value, text) in gridLines) {
      GnChartPaint.dashed(
        canvas,
        y(value),
        left,
        size.width,
        grid,
        dash: 2,
        gap: 4,
      );
      GnChartPaint.label(canvas, text, 0, y(value), colors.inkSubtle);
    }

    final week = values.length <= 7;
    final slot = (size.width - left) / values.length;
    final barWidth = week ? 22.0 : 6.0;
    final newest = values.lastIndexWhere((v) => v != null);
    for (final (i, value) in values.indexed) {
      final x = left + i * slot + (slot - barWidth) / 2;
      if (value != null) {
        final color = _score
            ? colors.accent.withValues(alpha: i == newest ? 1 : .8)
            : value >= goalMinutes!
            ? colors.accent
            : colors.surfaceSunken;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTRB(x, y(value), x + barWidth, _bottom),
            Radius.circular(week ? 7 : 3),
          ),
          Paint()..color = color,
        );
      }
      if (labels[i] case final label?) {
        final (lx, align) = week
            ? (x + barWidth / 2, TextAlign.center)
            : i == 0
            ? (x, TextAlign.left)
            : (size.width, TextAlign.right);
        GnChartPaint.label(
          canvas,
          label,
          lx,
          _labelY,
          colors.inkSubtle,
          align: align,
        );
      }
    }

    if (lineValue == null) return;
    GnChartPaint.dashed(
      canvas,
      y(lineValue),
      left,
      size.width,
      Paint()
        ..color = lineColor
        ..strokeWidth = 1.5,
    );
    GnChartPaint.label(
      canvas,
      lineText,
      0,
      y(lineValue),
      _score ? colors.ink : colors.accent,
      strong: true,
    );
  }

  @override
  bool shouldRepaint(_NightBarsPainter old) =>
      old.colors != colors ||
      !listEquals(old.labels, labels) ||
      !listEquals(old.values, values) ||
      old.average != average ||
      old.goalMinutes != goalMinutes;
}
