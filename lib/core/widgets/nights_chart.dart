import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'chart_paint.dart';
import 'gn_time_format.dart';

/// One night's bed and wake, in minutes after local midnight.
typedef GnNightSpan = ({int bed, int wake});

/// One day's sunrise and sunset, and its civil dawn and dusk when known,
/// in minutes after local midnight.
typedef GnSunSpan = ({int sunrise, int sunset, int? civilDawn, int? civilDusk});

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
/// [GnNightsChart.history] is the bars and the hours alone, as onboarding's
/// Your sleep so far shows Health's last nights.
/// [GnNightsChart.daylight] widens the scale to 15:00 → 11:00 and shades the
/// day after sunset and before sunrise, the civil twilight paler, with the
/// newest day's times at the right, in place of the targets.
class GnNightsChart extends StatefulWidget {
  /// [nights] has one entry per day of [days], null for a day without a
  /// night; [bedTarget] and [wakeTarget] are minutes after midnight.
  const GnNightsChart({
    super.key,
    required List<DateTime> this.days,
    required this.nights,
    required int this.bedTarget,
    required int this.wakeTarget,
    required this.semanticLabel,
  }) : sun = null;

  /// [nights] and [sun] have one entry per day of [days], null for a day
  /// without one; a day without sun is drawn between its neighbours', and
  /// a day without civil dawn and dusk has no twilight band.
  const GnNightsChart.daylight({
    super.key,
    required List<DateTime> this.days,
    required this.nights,
    required List<GnSunSpan?> this.sun,
    required this.semanticLabel,
  }) : bedTarget = null,
       wakeTarget = null;

  /// [nights], one a day, null for a day without one; no targets, grid or
  /// days.
  const GnNightsChart.history({
    super.key,
    required this.nights,
    required this.semanticLabel,
  }) : days = null,
       bedTarget = null,
       wakeTarget = null,
       sun = null;

  final List<DateTime>? days;
  final List<GnNightSpan?> nights;
  final int? bedTarget;
  final int? wakeTarget;

  /// Null but in [GnNightsChart.daylight].
  final List<GnSunSpan?>? sun;
  final String semanticLabel;

  static const height = 132.0;

  /// The daylight form's height.
  static const daylightHeight = 188.0;

  /// The history's height: the plot without the days under it.
  static const historyHeight = 100.0;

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
    final days = widget.days;
    final sun = widget.sun;
    assert(days == null || widget.nights.length == days.length);
    assert(sun == null || sun.length == widget.nights.length);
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
        height: days == null
            ? GnNightsChart.historyHeight
            : sun == null
            ? GnNightsChart.height
            : GnNightsChart.daylightHeight,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: _NightsChartPainter(
              colors: colors,
              labels: switch ((days, sun)) {
                (null, _) => null,
                (final days?, null) => GnChartPaint.dayLabels(days),
                (final days?, _?) => GnChartPaint.weekLabels(days),
              },
              nights: widget.nights,
              sun: sun,
              targets: switch ((widget.bedTarget, widget.wakeTarget)) {
                (final bed?, final wake?) => (bed: bed, wake: wake),
                _ => null,
              },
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
    required this.sun,
    required this.targets,
    required this.clock,
    required this.elapsed,
  });

  final GnColors colors;

  /// Null in the history, which has no days, grid or [targets].
  final List<String?>? labels;
  final List<GnNightSpan?> nights;

  /// Null but in the daylight form, which has no [targets].
  final List<GnSunSpan?>? sun;
  final GnNightSpan? targets;
  final String Function(int minute) clock;
  final Duration elapsed;

  /// Room beside the plot for the hours and the target times.
  static const _labelGap = 6.0;
  static const _plot = 100.0;
  static const _labelY = 124.0;
  static const _daylightPlot = 170.0;
  static const _daylightLabelY = 181.0;

  /// How far the sunset and sunrise times sit above and below their lines.
  static const _sunLabelGap = 10.0;

  @override
  void paint(Canvas canvas, Size size) {
    final spans = [
      for (final n in nights) n == null ? null : gnNightOffsets(n),
    ];
    final targets = this.targets;
    final target = targets == null ? null : gnNightOffsets(targets);
    final sun = this.sun;
    // Sunset and sunrise of each day, in minutes after noon.
    final sunsets = sun == null
        ? null
        : gnFillGaps([
            for (final s in sun)
              s == null ? null : (s.sunset - 12 * 60) % (24 * 60),
          ]);
    final sunrises = sun == null
        ? null
        : gnFillGaps([
            for (final s in sun)
              s == null ? null : (s.sunrise - 12 * 60) % (24 * 60),
          ]);
    // Civil dusk and dawn; sunset and sunrise where unknown, so no band.
    final dusks = sun == null
        ? null
        : gnFillGaps([
            for (final s in sun)
              if (s == null)
                null
              else
                ((s.civilDusk ?? s.sunset) - 12 * 60) % (24 * 60),
          ]);
    final dawns = sun == null
        ? null
        : gnFillGaps([
            for (final s in sun)
              if (s == null)
                null
              else
                ((s.civilDawn ?? s.sunrise) - 12 * 60) % (24 * 60),
          ]);
    final start = [
      sun == null ? 10 * 60 : 3 * 60,
      for (final n in spans.nonNulls) n.bed ~/ 60 * 60,
      for (final s in [...?sunsets]) s ~/ 60 * 60,
      for (final s in [...?dusks]) s ~/ 60 * 60,
      ?target?.bed,
    ].reduce(math.min);
    final end = [
      sun == null ? 20 * 60 : 23 * 60,
      for (final n in spans.nonNulls) (n.wake + 59) ~/ 60 * 60,
      for (final s in [...?sunrises]) (s + 59) ~/ 60 * 60,
      for (final s in [...?dawns]) (s + 59) ~/ 60 * 60,
      ?target?.wake,
    ].reduce(math.max);
    final plot = sun == null ? _plot : _daylightPlot;
    // [offset] in minutes after noon.
    double y(int offset) => (offset - start) / (end - start) * plot;
    String clockAt(int offset) => clock((offset + 12 * 60) % (24 * 60));
    // Every four hours on from 22:00, both ways.
    var first = 10 * 60;
    while (first - 4 * 60 >= start) {
      first -= 4 * 60;
    }
    final hours = [
      for (var at = first; at <= end; at += 4 * 60)
        if (at >= start) at,
    ];
    final left = GnChartPaint.gutter(hours.map(clockAt), gap: _labelGap);
    final plotRight = targets == null
        ? size.width
        : size.width -
              GnChartPaint.gutter([
                clock(targets.bed),
                clock(targets.wake),
              ], gap: _labelGap);
    final slot = (plotRight - left) / nights.length;

    if ((sunsets, sunrises, dusks, dawns)
        case (final sunsets?, final sunrises?, final dusks?, final dawns?)
        when sunsets.isNotEmpty) {
      _paintDaylight(
        canvas,
        size,
        left: left,
        right: plotRight,
        slot: slot,
        bottom: plot,
        sunsets: [for (final s in sunsets) y(s)],
        sunrises: [for (final s in sunrises) y(s)],
        dusks: [for (final s in dusks) y(s)],
        dawns: [for (final s in dawns) y(s)],
        labels: (
          sunset: clockAt(sunsets.last),
          sunrise: clockAt(sunrises.last),
        ),
      );
    }

    final grid = Paint()
      ..color = colors.line
      ..strokeWidth = 1;
    for (final at in hours) {
      if (labels != null) {
        GnChartPaint.dashed(
          canvas,
          y(at),
          left,
          plotRight,
          grid,
          dash: 2,
          gap: 4,
        );
      }
      GnChartPaint.label(canvas, clockAt(at), 0, y(at), colors.inkSubtle);
    }
    if (target != null) {
      final line = Paint()
        ..color = colors.accent
        ..strokeWidth = 1.5;
      for (final at in [target.bed, target.wake]) {
        GnChartPaint.dashed(canvas, y(at), left, plotRight + 2, line);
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
    }

    final week = nights.length <= 7;
    final barWidth = switch ((sun, week)) {
      (null, true) => 16.0,
      (null, false) when nights.length <= 14 => 11.0,
      (null, false) => 6.0,
      (_, true) => 11.0,
      (_, false) => 4.6,
    };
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
      if (labels?[i] case final label?) {
        final (lx, align) = week || sun != null
            ? (x + barWidth / 2, TextAlign.center)
            : i == 0
            ? (x, TextAlign.left)
            : (plotRight, TextAlign.right);
        GnChartPaint.label(
          canvas,
          label,
          lx,
          sun == null ? _labelY : _daylightLabelY,
          colors.inkSubtle,
          align: align,
        );
      }
    }
  }

  /// The day shaded above [sunsets] and below [sunrises] (a y per slot),
  /// the civil twilight on to [dusks] and from [dawns] paler, with the
  /// sun's lines and the newest day's times at the right.
  void _paintDaylight(
    Canvas canvas,
    Size size, {
    required double left,
    required double right,
    required double slot,
    required double bottom,
    required List<double> sunsets,
    required List<double> sunrises,
    required List<double> dusks,
    required List<double> dawns,
    required ({String sunset, String sunrise}) labels,
  }) {
    final l10n = currentLocalizations();
    // Through each slot's centre, flat to the plot's edges.
    List<Offset> line(List<double> ys) => [
      Offset(left, ys.first),
      for (final (i, y) in ys.indexed) Offset(left + (i + .5) * slot, y),
      Offset(right, ys.last),
    ];
    final sunset = line(sunsets);
    final sunrise = line(sunrises);
    for (final (points, twilight, edge) in [
      (sunset, line(dusks), 0.0),
      (sunrise, line(dawns), bottom),
    ]) {
      for (final (to, alpha) in [(twilight, .1), (points, .26)]) {
        canvas.drawPath(
          Path()..addPolygon([
            Offset(left, edge),
            ...to,
            Offset(right, edge),
          ], true),
          Paint()..color = colors.accent.withValues(alpha: alpha),
        );
      }
      canvas.drawPath(
        Path()..addPolygon(points, false),
        Paint()
          ..color = colors.accent.withValues(alpha: .7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
    for (final (text, at) in [
      (l10n.coreSunsetAt(labels.sunset), sunset.last.dy - _sunLabelGap),
      (l10n.coreSunriseAt(labels.sunrise), sunrise.last.dy + _sunLabelGap),
    ]) {
      GnChartPaint.label(
        canvas,
        text,
        size.width,
        at,
        colors.accent,
        align: TextAlign.right,
        strong: true,
      );
    }
  }

  @override
  bool shouldRepaint(_NightsChartPainter old) =>
      old.elapsed != elapsed ||
      old.colors != colors ||
      !listEquals(old.labels, labels) ||
      !listEquals(old.nights, nights) ||
      !listEquals(old.sun, sun) ||
      old.targets != targets ||
      old.clock(0) != clock(0);
}

/// [values] with each null filled in: between two known values on the line
/// joining them, before the first and after the last as that one; empty
/// when none is known.
List<int> gnFillGaps(List<int?> values) {
  final known = [
    for (final (i, v) in values.indexed)
      if (v != null) (i, v),
  ];
  if (known.isEmpty) return const [];
  return [for (final (i, v) in values.indexed) v ?? _between(known, i)];
}

int _between(List<(int, int)> known, int i) {
  final before = known.lastWhere((k) => k.$1 < i, orElse: () => known.first);
  final after = known.firstWhere((k) => k.$1 > i, orElse: () => known.last);
  if (before.$1 >= i) return before.$2;
  if (after.$1 <= i) return after.$2;
  return (before.$2 +
          (after.$2 - before.$2) * (i - before.$1) / (after.$1 - before.$1))
      .round();
}
