import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'chart_paint.dart';
import 'gn_time_format.dart';

/// One night's bed and wake, in minutes after local midnight.
typedef GnNightSpan = ({int bed, int wake});

/// Where [night] sits on [GnNightsChart]'s scale, in minutes after noon:
/// bed on the 24 hours from noon, wake that much later than bed, so a night
/// that crosses noon runs past the 24 hours instead of wrapping.
({int bed, int wake}) gnNightOffsets(GnNightSpan night) {
  const day = 24 * 60;
  final bed = (night.bed - 12 * 60) % day;
  return (bed: bed, wake: bed + (night.wake - night.bed) % day);
}

/// A bar per day of a period from bed time down to wake time, the newest on
/// the right, with amber dashed lines at the target times and the hours on
/// the left. The scale runs 22:00 → 08:00 and stretches to the earliest bed
/// and the latest wake. When it first appears the bars grow from their bed
/// time down to their wake time, one after the other.
class GnNightsChart extends StatefulWidget {
  /// [nights] has one entry per day of [days], null for a day without a
  /// night; [bedTarget] and [wakeTarget] are minutes after midnight.
  const GnNightsChart({
    super.key,
    required this.days,
    required this.nights,
    required this.bedTarget,
    required this.wakeTarget,
    required this.semanticLabel,
  });

  final List<DateTime> days;
  final List<GnNightSpan?> nights;
  final int bedTarget;
  final int wakeTarget;
  final String semanticLabel;

  static const height = 132.0;

  /// Each bar's growth, and the delay between one bar and the next.
  static const grow = Duration(milliseconds: 1080);
  static const stagger = Duration(milliseconds: 80);

  @override
  State<GnNightsChart> createState() => _GnNightsChartState();
}

class _GnNightsChartState extends State<GnNightsChart>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration:
        GnNightsChart.grow + GnNightsChart.stagger * (widget.nights.length - 1),
  )..forward();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert(widget.nights.length == widget.days.length);
    final colors = context.gn;
    final use24h = gnUse24h(context);
    String clock(int minute) => gnFormatTime(
      TimeOfDay(hour: minute ~/ 60 % 24, minute: minute % 60),
      use24h: use24h,
    );
    return Semantics(
      label: widget.semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: GnNightsChart.height,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _NightsChartPainter(
              colors: colors,
              labels: GnChartPaint.dayLabels(widget.days),
              nights: widget.nights,
              bedTarget: widget.bedTarget,
              wakeTarget: widget.wakeTarget,
              clock: clock,
              elapsed: _controller.duration! * _controller.value,
            ),
          ),
        ),
      ),
    );
  }
}

class _NightsChartPainter extends CustomPainter {
  _NightsChartPainter({
    required this.colors,
    required this.labels,
    required this.nights,
    required this.bedTarget,
    required this.wakeTarget,
    required this.clock,
    required this.elapsed,
  });

  final GnColors colors;
  final List<String?> labels;
  final List<GnNightSpan?> nights;
  final int bedTarget;
  final int wakeTarget;
  final String Function(int minute) clock;
  final Duration elapsed;

  /// Room beside the plot for the hours and the target times.
  static const _labelGap = 6.0;
  static const _plot = 100.0;
  static const _labelY = 124.0;

  @override
  void paint(Canvas canvas, Size size) {
    final spans = [
      for (final n in nights) n == null ? null : gnNightOffsets(n),
    ];
    final targets = gnNightOffsets((bed: bedTarget, wake: wakeTarget));
    final start = [
      10 * 60,
      for (final n in spans.nonNulls) n.bed ~/ 60 * 60,
      targets.bed,
    ].reduce(math.min);
    final end = [
      20 * 60,
      for (final n in spans.nonNulls) (n.wake + 59) ~/ 60 * 60,
      targets.wake,
    ].reduce(math.max);
    // [offset] in minutes after noon.
    double y(int offset) => (offset - start) / (end - start) * _plot;
    String clockAt(int offset) => clock((offset + 12 * 60) % (24 * 60));
    // Every four hours from 22:00.
    final hours = [
      for (var at = 10 * 60; at <= end; at += 4 * 60)
        if (at >= start) at,
    ];
    final left = GnChartPaint.gutter(hours.map(clockAt), gap: _labelGap);
    final plotRight =
        size.width -
        GnChartPaint.gutter([
          clock(bedTarget),
          clock(wakeTarget),
        ], gap: _labelGap);

    final grid = Paint()
      ..color = colors.line
      ..strokeWidth = 1;
    for (final at in hours) {
      GnChartPaint.dashed(
        canvas,
        y(at),
        left,
        plotRight,
        grid,
        dash: 2,
        gap: 4,
      );
      GnChartPaint.label(canvas, clockAt(at), 0, y(at), colors.inkSubtle);
    }
    final target = Paint()
      ..color = colors.accent
      ..strokeWidth = 1.5;
    for (final at in [targets.bed, targets.wake]) {
      GnChartPaint.dashed(canvas, y(at), left, plotRight + 2, target);
      GnChartPaint.label(
        canvas,
        clockAt(at),
        size.width,
        y(at),
        colors.accent,
        align: TextAlign.right,
        strong: true,
      );
    }

    final week = nights.length <= 7;
    final slot = (plotRight - left) / nights.length;
    final barWidth = week ? 16.0 : 6.0;
    for (final (i, night) in spans.indexed) {
      final x = left + i * slot + (slot - barWidth) / 2;
      if (night != null) {
        final t = Curves.easeOut.transform(
          ((elapsed - GnNightsChart.stagger * i).inMicroseconds /
                  GnNightsChart.grow.inMicroseconds)
              .clamp(0.0, 1.0),
        );
        final top = y(night.bed);
        final full = math.max(y(night.wake) - top, barWidth);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, top, barWidth, full * (.1 + .9 * t)),
            Radius.circular(barWidth / 2),
          ),
          Paint()..color = colors.stageLight.withValues(alpha: .85 * t),
        );
      }
      if (labels[i] case final label?) {
        final (lx, align) = week
            ? (x + barWidth / 2, TextAlign.center)
            : i == 0
            ? (x, TextAlign.left)
            : (plotRight, TextAlign.right);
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
  }

  @override
  bool shouldRepaint(_NightsChartPainter old) =>
      old.elapsed != elapsed ||
      old.colors != colors ||
      !listEquals(old.labels, labels) ||
      !listEquals(old.nights, nights) ||
      old.bedTarget != bedTarget ||
      old.wakeTarget != wakeTarget ||
      old.clock(0) != clock(0);
}
