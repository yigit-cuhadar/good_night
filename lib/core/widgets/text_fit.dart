import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

// A label's room is measured from the label, never assumed from the
// English one: these say how wide a text draws where a widget stands.

TextPainter _painter(BuildContext context, String text, TextStyle style) =>
    TextPainter(
      text: TextSpan(
        text: text,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.maybeLocaleOf(context),
    );

/// How wide [text] draws on one line in [style], as a `Text` under
/// [context] draws it, rounded up to a whole pixel so that a box of this
/// width never wraps it.
double gnTextWidth(BuildContext context, String text, TextStyle style) {
  final painter = _painter(context, text, style)..layout();
  final width = painter.width.ceilToDouble();
  painter.dispose();
  return width;
}

/// The widest of [texts] ([gnTextWidth]); 0 for none.
double gnWidestText(
  BuildContext context,
  Iterable<String> texts,
  TextStyle style,
) => texts.fold(0, (w, text) => math.max(w, gnTextWidth(context, text, style)));

/// Whether [span] draws on one line of [width], laid out as a `Text.rich`
/// under [context] lays it out; [gaps] are the widths of its widget
/// spans, in their order.
bool gnFitsOneLine(
  BuildContext context,
  InlineSpan span,
  double width, {
  List<double> gaps = const [],
}) {
  final painter =
      TextPainter(
          text: TextSpan(
            style: DefaultTextStyle.of(context).style,
            children: [span],
          ),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          locale: Localizations.maybeLocaleOf(context),
        )
        ..setPlaceholderDimensions([
          for (final gap in gaps)
            PlaceholderDimensions(
              size: Size(gap, 0),
              alignment: PlaceholderAlignment.bottom,
            ),
        ])
        ..layout(maxWidth: width);
  final lines = painter.computeLineMetrics().length;
  painter.dispose();
  return lines <= 1;
}

/// Kana and Han, which a line may break between.
bool gnBreaksAnywhere(int unit) =>
    unit >= 0x3040 && unit <= 0x30FF || unit >= 0x3400 && unit <= 0x9FFF;

/// How many lines [painter], laid out, draws [text] on; null when one of
/// them ends inside a word.
int? gnWholeWordLines(TextPainter painter, String text) {
  final lines = painter.computeLineMetrics().length;
  var next = 0;
  for (var line = 1; line < lines; line++) {
    next = painter.getLineBoundary(TextPosition(offset: next)).end;
    while (next < text.length && text[next].trim().isEmpty) {
      next++;
    }
    if (next >= text.length) break;
    if (!gnBreaksAnywhere(text.codeUnitAt(next)) &&
        painter.getWordBoundary(TextPosition(offset: next)).start < next) {
      return null;
    }
  }
  return lines;
}

/// The share of [style]'s size at which every one of [texts] wraps
/// between its words in [width]: 1 when they all do, else the largest
/// twentieth below it that does, down to [least], which is taken whether
/// they fit or not. Captions side by side take one share, so they stay
/// the same size.
double gnWordFit(
  BuildContext context,
  Iterable<String> texts,
  TextStyle style,
  double width, {
  double least = .8,
}) {
  final size = style.fontSize!;
  bool fits(double share) => texts.every((text) {
    final painter = _painter(
      context,
      text,
      style.copyWith(fontSize: size * share),
    )..layout(maxWidth: width);
    final whole = gnWholeWordLines(painter, text) != null;
    painter.dispose();
    return whole;
  });
  for (var share = 1.0; share > least; share -= .05) {
    if (fits(share)) return share;
  }
  return least;
}
