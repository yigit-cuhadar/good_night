import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_time_format.dart';

/// Drawing shared by the Insights charts: their dashed lines and their
/// 10 px labels.
abstract final class GnChartPaint {
  /// A horizontal dashed line at [y] from [x0] to [x1].
  static void dashed(
    Canvas canvas,
    double y,
    double x0,
    double x1,
    Paint paint, {
    double dash = 5,
    double gap = 4,
  }) {
    for (var x = x0; x < x1; x += dash + gap) {
      canvas.drawLine(
        Offset(x, y),
        Offset(x + dash > x1 ? x1 : x + dash, y),
        paint,
      );
    }
  }

  /// Room for the widest of [labels] as [label] draws them strong, and
  /// [gap] beside it.
  static double gutter(Iterable<String> labels, {required double gap}) =>
      labels.map((l) => width(l, strong: true)).fold(0.0, math.max) + gap;

  /// How wide [label] draws [text].
  static double width(String text, {bool strong = false}) {
    final painter = _painter(text, const Color(0xFF000000), strong: strong);
    final width = painter.width;
    painter.dispose();
    return width;
  }

  static TextPainter _painter(
    String text,
    Color color, {
    bool strong = false,
  }) => TextPainter(
    text: TextSpan(
      text: text,
      style: GnType.data.copyWith(
        fontSize: 10,
        height: 1,
        fontWeight: strong ? FontWeight.w800 : FontWeight.w700,
        color: color,
      ),
    ),
    textDirection: textDirectionOf(text),
  )..layout();

  /// [text] with its vertical centre on [y]; [align] says whether [x] is
  /// its left edge, centre or right edge.
  static void label(
    Canvas canvas,
    String text,
    double x,
    double y,
    Color color, {
    TextAlign align = TextAlign.left,
    bool strong = false,
  }) {
    final painter = _painter(text, color, strong: strong);
    final left = switch (align) {
      TextAlign.center => x - painter.width / 2,
      TextAlign.right || TextAlign.end => x - painter.width,
      _ => x,
    };
    painter
      ..paint(canvas, Offset(left, y - painter.height / 2))
      ..dispose();
  }

  /// "M" … "S" for a week's days; for a longer run, its first and last day
  /// only ("8 Nov", "7 Dec"), with null between.
  static List<String?> dayLabels(List<DateTime> days) => [
    for (final (i, day) in days.indexed)
      if (days.length <= 7)
        gnWeekdayLetter(day)
      else if (i == 0 || i == days.length - 1)
        gnFormatShortDate(day)
      else
        null,
  ];

  /// "M" … "S" for a week's days; for a longer run, its first day and
  /// every seventh day after the sixth ("6 Nov", "12 Nov", "19 Nov"), with
  /// null between.
  static List<String?> weekLabels(List<DateTime> days) => [
    for (final (i, day) in days.indexed)
      if (days.length <= 7)
        gnWeekdayLetter(day)
      else if (i == 0 || (i + 1) % 7 == 0)
        gnFormatShortDate(day)
      else
        null,
  ];
}
