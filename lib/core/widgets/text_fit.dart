import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

// A label's room is measured from the label, never assumed from the
// English one: these say how wide a text draws where a widget stands.

/// [style] as a `Text` under [context] draws in it: on the default style,
/// and bold where the phone asks for bold text.
TextStyle _drawn(BuildContext context, [TextStyle? style]) {
  final drawn = DefaultTextStyle.of(context).style.merge(style);
  return MediaQuery.boldTextOf(context)
      ? drawn.merge(const TextStyle(fontWeight: FontWeight.bold))
      : drawn;
}

TextPainter _painter(BuildContext context, InlineSpan text) => TextPainter(
  text: text,
  textDirection: Directionality.of(context),
  textScaler: MediaQuery.textScalerOf(context),
  locale: Localizations.maybeLocaleOf(context),
);

TextPainter _textPainter(BuildContext context, String text, TextStyle style) =>
    _painter(context, TextSpan(text: text, style: _drawn(context, style)));

/// How wide [text] draws on one line in [style], as a `Text` under
/// [context] draws it.
double gnTextWidth(BuildContext context, String text, TextStyle style) {
  final painter = _textPainter(context, text, style)..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

/// The widest of [texts] ([gnTextWidth]), rounded up to a whole pixel so
/// that a column of this width never wraps one; 0 for none.
double gnWidestText(
  BuildContext context,
  Iterable<String> texts,
  TextStyle style,
) => texts
    .fold(0.0, (w, text) => math.max(w, gnTextWidth(context, text, style)))
    .ceilToDouble();

/// Whether [span] draws on one line of [width], laid out as a `Text.rich`
/// under [context] lays it out; [gaps] are the widths its widget spans
/// draw at, in their order.
bool gnFitsOneLine(
  BuildContext context,
  InlineSpan span,
  double width, {
  List<double> gaps = const [],
}) {
  final painter =
      _painter(context, TextSpan(style: _drawn(context), children: [span]))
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
bool _breaksAnywhere(int unit) =>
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
    if (!_breaksAnywhere(text.codeUnitAt(next)) &&
        painter.getWordBoundary(TextPosition(offset: next)).start < next) {
      return null;
    }
  }
  return lines;
}

/// The share of [style]'s size at which no word of [text] is wider than
/// [width], for text that may wrap but not inside a word: 1 when it fits,
/// else the largest twentieth below that does, down to a half.
double gnLongestWordFit(
  BuildContext context,
  String text,
  TextStyle style,
  double width,
) {
  final size = style.fontSize!;
  for (var share = 1.0; share > .5; share -= .05) {
    // The least width of a text without a space (Thai, Chinese) is its whole
    // width, though its lines break; with a word more it is the longest
    // word's.
    final painter = _textPainter(
      context,
      '$text i',
      style.copyWith(fontSize: size * share),
    )..layout();
    final widest = painter.minIntrinsicWidth;
    painter.dispose();
    if (widest <= width) return share;
  }
  return .5;
}

/// A text that wraps, made smaller where one of its words is wider than
/// its place (German at the largest text sizes).
class GnWordFitText extends StatelessWidget {
  const GnWordFitText(this.text, {super.key, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => Text(
      text,
      style: style.copyWith(
        fontSize:
            style.fontSize! *
            gnLongestWordFit(context, text, style, box.maxWidth),
      ),
    ),
  );
}

/// The share of [style]'s size at which every one of [texts] wraps
/// between its words in [width]: 1 when they all do, else the largest
/// twentieth below it that does, down to four fifths, which is taken
/// whether they fit or not. Captions side by side take one share, so they
/// stay the same size.
double gnWordFit(
  BuildContext context,
  Iterable<String> texts,
  TextStyle style,
  double width,
) {
  const least = .8;
  final size = style.fontSize!;
  bool fits(double share) => texts.every((text) {
    final painter = _textPainter(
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
