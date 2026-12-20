import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'text_fit.dart';

/// A tile with a name, a figure and an optional change against the user's own
/// average: green when [better], red when worse, in ink when it held (null;
/// the caller decides which). A null [value] shows a dash and
/// [missingReason].
class GnMetric extends StatelessWidget {
  const GnMetric({
    super.key,
    required this.label,
    required this.value,
    this.change,
    this.better = true,
    this.missingReason,
  });

  final String label;
  final String? value;

  /// "+24 min"; shown under the figure.
  final String? change;

  /// Whether [change] is for the better; null when nothing changed.
  final bool? better;

  /// Why there is no value, such as "No wearable".
  final String? missingReason;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final note = value == null ? missingReason : null;
    return Semantics(
      label: [
        label,
        value ?? context.l10n.coreMetricNoValue,
        if (change != null)
          [
            change,
            ?switch (better) {
              true => context.l10n.coreMetricBetter,
              false => context.l10n.coreMetricWorse,
              null => null,
            },
          ].join(', '),
        ?note,
      ].join(', '),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: gn.surface,
          borderRadius: BorderRadius.circular(GnRadius.md),
          border: Border.all(color: gn.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: 2,
          children: [
            Text(
              label,
              style: GnType.label.copyWith(
                fontWeight: FontWeight.w400,
                color: gn.inkMuted,
              ),
            ),
            Text(
              value ?? '–',
              style: GnType.dataLg.copyWith(
                fontSize: 20,
                height: 26 / 20,
                color: gn.ink,
              ),
            ),
            if (value != null && change != null)
              Text(
                change!,
                style: GnType.label.copyWith(
                  color: switch (better) {
                    true => gn.success,
                    false => gn.danger,
                    null => gn.ink,
                  },
                ),
              ),
            if (note != null)
              Text(
                note,
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w400,
                  color: gn.inkMuted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A card's large [figure] with a [line] beside it, on the figure's
/// baseline ("6 h 49 min" and "11 min under your 7 h goal"), muted unless
/// [lineColor] says otherwise. A line too long for the room beside the
/// figure goes under it whole, where it wraps between its words.
class GnFigure extends StatelessWidget {
  const GnFigure({super.key, required this.figure, this.line, this.lineColor});

  final String figure;
  final String? line;
  final Color? lineColor;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final figureStyle = GnType.dataLg.copyWith(
      fontSize: 28,
      height: 34 / 28,
      color: gn.ink,
    );
    final line = this.line;
    if (line == null) return Text(figure, style: figureStyle);
    final lineStyle = GnType.bodySm.copyWith(
      fontWeight: FontWeight.w700,
      color: lineColor ?? gn.inkMuted,
    );
    // A widget span grows with the text it stands in, here the line's.
    final size = lineStyle.fontSize!;
    final gap =
        GnSpace.sm * MediaQuery.textScalerOf(context).scale(size) / size;
    final beside = TextSpan(
      children: [
        TextSpan(text: figure, style: figureStyle),
        WidgetSpan(
          style: lineStyle,
          child: const SizedBox(width: GnSpace.sm),
        ),
        TextSpan(text: line, style: lineStyle),
      ],
    );
    return LayoutBuilder(
      builder: (context, box) =>
          gnFitsOneLine(context, beside, box.maxWidth, gaps: [gap])
          ? Text.rich(beside)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(figure, style: figureStyle),
                Text(line, style: lineStyle),
              ],
            ),
    );
  }
}
