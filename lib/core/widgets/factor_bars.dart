import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_tappable.dart';
import 'text_fit.dart';

/// One row of [GnFactorBars]: a factor's [name] and its [nights], its
/// difference [value] (more is better) drawn as [label], and the
/// [sentence] shown under it while [open].
class GnFactorBar {
  const GnFactorBar({
    required this.name,
    required this.nights,
    required this.value,
    required this.label,
    required this.sentence,
    this.open = false,
  });

  final String name;
  final String nights;
  final double value;
  final String label;
  final String sentence;
  final bool open;
}

/// Nights with a factor against nights without (Studio › FactorBars): per
/// row the name and its nights, and a bar from a zero line, red to the
/// left when those nights were worse and green to the right when better,
/// its label at its end. The largest difference fills the room left for
/// its label; the rest scale with it. Tapping a row calls [onTap] with its
/// index.
class GnFactorBars extends StatelessWidget {
  const GnFactorBars({super.key, required this.rows, required this.onTap});

  final List<GnFactorBar> rows;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final largest = rows.fold(0.0, (m, r) => math.max(m, r.value.abs()));
    final nameStyle = GnType.body.copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w800,
      color: c.ink,
    );
    final nightsStyle = GnType.label.copyWith(
      fontWeight: FontWeight.w400,
      color: c.inkMuted,
    );
    return LayoutBuilder(
      builder: (context, box) {
        // Every row's name on one line, so the zero lines stand under
        // each other: the studio's width, more for a language's longer
        // names, at most half the row, where a name wraps.
        final namesWidth = math.min(
          math.max(
            128.0,
            math.max(
              gnWidestText(context, rows.map((r) => r.name), nameStyle),
              gnWidestText(context, rows.map((r) => r.nights), nightsStyle),
            ),
          ),
          box.maxWidth / 2,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, row) in rows.indexed)
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: c.line)),
                ),
                child: GnTappable(
                  semanticLabel: '${row.name}, ${row.nights}, ${row.label}',
                  selected: row.open,
                  onTap: () => onTap(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: 4,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 38),
                          child: Row(
                            spacing: 8,
                            children: [
                              SizedBox(
                                width: namesWidth,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(row.name, style: nameStyle),
                                    Text(row.nights, style: nightsStyle),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: SizedBox(
                                  height: 24,
                                  child: CustomPaint(
                                    painter: _BarPainter(
                                      colors: c,
                                      share: largest == 0
                                          ? 0
                                          : row.value / largest,
                                      label: row.label,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (row.open)
                          Text(
                            row.sentence,
                            style: GnType.bodySm.copyWith(color: c.ink),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _BarPainter extends CustomPainter {
  _BarPainter({required this.colors, required this.share, required this.label});

  final GnColors colors;

  /// The bar's length as a share of the longest, signed.
  final double share;
  final String label;

  /// Room beyond the longest bar for its label.
  static const _labelRoom = 29.0;
  static const _labelGap = 5.0;

  @override
  void paint(Canvas canvas, Size size) {
    final zero = size.width / 2;
    canvas.drawLine(
      Offset(zero, 0),
      Offset(zero, size.height),
      Paint()..color = colors.lineStrong,
    );
    final length = share.abs() * (zero - _labelRoom);
    final left = share < 0 ? zero - length : zero;
    if (length > 0) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, 5, length, 14),
          const Radius.circular(5),
        ),
        Paint()..color = share < 0 ? colors.danger : colors.success,
      );
    }
    final text = TextPainter(
      text: TextSpan(
        text: label,
        style: GnType.data.copyWith(
          fontSize: 12,
          height: 1,
          fontWeight: FontWeight.w800,
          color: colors.ink,
        ),
      ),
      textDirection: textDirectionOf(label),
    )..layout();
    final x = share < 0
        ? left - _labelGap - text.width
        : zero + length + _labelGap;
    text
      ..paint(canvas, Offset(x, (size.height - text.height) / 2))
      ..dispose();
  }

  @override
  bool shouldRepaint(_BarPainter old) =>
      old.colors != colors || old.share != share || old.label != label;
}
