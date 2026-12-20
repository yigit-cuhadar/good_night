import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';
import 'text_fit.dart';

/// A small pill. [GnChip.status] is amber-soft and not tappable, with an
/// optional [icon] before its label (a source, a workout's heart);
/// [GnChip.tag] is outlined while off and amber while on, outlined in
/// white [onScene]; [GnChip.picked] is a tag shown on and not tappable;
/// [GnChip.add] is the outlined one with a plus, [GnChip.action] with
/// another icon (the Sounds page's timer and Save mix), outlined in white
/// [onScene] too. A tag of a theme not on the device carries the
/// [download] glyph after its label, at 75 % of its ink, and while it
/// downloads fills from the left with the accent at 40 % ([filling], 0 to
/// 1), its glyph at full ink (DL3 A, DL3t B). The tappable ones (tag, add,
/// action) are 38 high with a 15 px label, in a 44 pt tap target. A [wide]
/// tag fills its width with the label centred, as the alarm's window chips
/// do in a row of equal chips, 38 high with a 14 px label it scales down
/// when it does not fit. A [large] tag, onboarding's answers, is 44 high
/// with body-sized text.
class GnChip extends StatelessWidget {
  const GnChip.status(this.label, {super.key, this.icon})
    : download = false,
      filling = null,
      selected = false,
      onTap = null,
      wide = false,
      large = false,
      onScene = false,
      fitLabel = false,
      _kind = _Kind.status;

  const GnChip.picked(this.label, {super.key})
    : download = false,
      filling = null,
      selected = true,
      onTap = null,
      wide = false,
      large = false,
      icon = null,
      onScene = false,
      fitLabel = false,
      _kind = _Kind.picked;

  const GnChip.tag(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.wide = false,
    this.large = false,
    this.onScene = false,
    this.download = false,
    this.filling,
  }) : icon = null,
       fitLabel = false,
       _kind = _Kind.tag;

  const GnChip.add(this.label, {super.key, required this.onTap})
    : download = false,
      filling = null,
      selected = false,
      icon = GnIcons.add,
      wide = false,
      large = false,
      onScene = false,
      fitLabel = false,
      _kind = _Kind.add;

  const GnChip.action(
    this.label, {
    super.key,
    required GnIconData this.icon,
    required this.onTap,
    this.onScene = false,
    this.fitLabel = false,
  }) : download = false,
       filling = null,
       selected = false,
       wide = false,
       large = false,
       _kind = _Kind.add;

  final String label;
  final GnIconData? icon;
  final bool selected;
  final VoidCallback? onTap;
  final bool wide;
  final bool large;
  final bool onScene;
  final bool download;
  final double? filling;

  /// Scales a label that does not fit the width given down, as [wide]
  /// does, without filling it: for a chip in a `Flexible`.
  final bool fitLabel;
  final _Kind _kind;

  /// The tappable chips' height but [large]'s.
  static const height = 38.0;

  /// A [wide] chip's padding at each side of its label.
  static const _widePadding = 6.0;

  static TextStyle _labelStyle({
    required bool large,
    required bool wide,
    required bool tappable,
  }) => GnType.label.copyWith(
    fontSize: large
        ? 16
        : wide
        ? 14
        : tappable
        ? 15
        : null,
    height: large
        ? 20 / 16
        : wide
        ? 20 / 14
        : tappable
        ? 20 / 15
        : null,
  );

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final on = _kind != _Kind.status && selected;
    final tappable = _kind == _Kind.tag || _kind == _Kind.add;
    final (Color? fill, Color foreground, Color? line) = switch (_kind) {
      _Kind.status => (c.accentSoft, c.onAccentSoft, null),
      _ when on => (c.accent, c.onAccent, c.accent),
      _ when onScene => (null, _white, _white.withValues(alpha: .35)),
      _ => (null, c.ink, c.lineStrong),
    };
    final share = filling?.clamp(0.0, 1.0);
    final fillColor = c.accent.withValues(alpha: .4);
    final text = Text(
      label,
      style: _labelStyle(
        large: large,
        wide: wide,
        tappable: tappable,
      ).copyWith(color: foreground),
    );
    final chip = DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        gradient: share == null || fill != null
            ? null
            : LinearGradient(
                colors: [fillColor, fillColor, _clear, _clear],
                stops: [0, share, share, 1],
              ),
        border: line == null ? null : Border.all(color: line),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: switch ((large, wide)) {
          (true, true) => const EdgeInsets.symmetric(
            vertical: 11,
            horizontal: _widePadding,
          ),
          (true, false) => const EdgeInsets.symmetric(
            vertical: 11,
            horizontal: 16,
          ),
          // 38 high around the 20 px line; the border is drawn inside.
          (false, true) => const EdgeInsets.symmetric(
            vertical: 9,
            horizontal: _widePadding,
          ),
          _ when tappable => const EdgeInsets.symmetric(
            vertical: 9,
            horizontal: 14,
          ),
          _ => EdgeInsets.symmetric(
            vertical: line == null ? 4 : 3,
            horizontal: line == null ? 10 : 9,
          ),
        },
        child: Row(
          mainAxisSize: wide ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon case final icon?) ...[
              GnIcon(
                icon,
                size: _kind == _Kind.add ? 14 : 13,
                color: foreground,
              ),
              SizedBox(width: _kind == _Kind.add ? GnSpace.xs : 5),
            ],
            if (wide || fitLabel)
              Flexible(
                child: FittedBox(fit: BoxFit.scaleDown, child: text),
              )
            else
              text,
            if (download) ...[
              const SizedBox(width: 5),
              Opacity(
                opacity: share == null ? .75 : 1,
                child: GnIcon(GnIcons.download, size: 12, color: foreground),
              ),
            ],
          ],
        ),
      ),
    );
    if (!tappable) return chip;
    return GnTappable(
      onTap: onTap,
      selected: _kind == _Kind.tag ? selected : null,
      child: GnHitArea(
        // A wide label scaled down keeps the chip's height.
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: large ? 0 : height),
          child: chip,
        ),
      ),
    );
  }
}

/// One choice as a row of [GnChip.tag]s filling the width (the alarm's
/// window): equal chips, as the studio draws them, while the longest
/// label fits its chip at nine tenths of its size or more. Where a
/// language's label does not, each chip is as wide as its label needs and
/// they share what is left over equally; when the row is too narrow for
/// that, the labels are scaled down alike. No chip is narrower than a tap
/// target. A tap calls [onTap] with the chip's index.
class GnChipRow extends StatelessWidget {
  const GnChipRow({
    super.key,
    required this.labels,
    required this.selected,
    required this.onTap,
    this.large = false,
  });

  final List<String> labels;

  /// The index of the chip that is on.
  final int? selected;
  final ValueChanged<int> onTap;
  final bool large;

  /// The share of its size a label in a row of equal chips may be scaled
  /// down to before the chips stop being equal.
  static const _equalFit = .9;

  /// Each chip's width in a row [width] wide, from the widths its labels
  /// draw at ([needs]).
  static List<double> _widths(List<double> needs, double width) {
    const sides = GnChip._widePadding * 2;
    final count = needs.length;
    final room = width - _ChipRowLayout.gap * (count - 1);
    final each = room / count;
    if (!width.isFinite) return [for (final need in needs) need + sides];
    if (each <= GnHitArea.size ||
        each - sides >= needs.reduce(math.max) * _equalFit) {
      return List.filled(count, each);
    }
    // The chips too narrow to tap, which take a tap target's width.
    final least = <int>{};
    while (true) {
      final free = [
        for (var i = 0; i < count; i++)
          if (!least.contains(i)) i,
      ];
      // The room for the other chips' labels, and what they leave over.
      final space = room - GnHitArea.size * least.length - sides * free.length;
      final needed = free.fold(0.0, (sum, i) => sum + needs[i]);
      final left = space - needed;
      double widthOf(int i) =>
          sides +
          (left >= 0
              ? needs[i] + left / free.length
              : needs[i] * space / needed);
      final narrow = free.where((i) => widthOf(i) < GnHitArea.size).toList();
      if (narrow.isEmpty) {
        return [
          for (var i = 0; i < count; i++)
            least.contains(i) ? GnHitArea.size : widthOf(i),
        ];
      }
      least.addAll(narrow);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = GnChip._labelStyle(large: large, wide: true, tappable: true);
    return _ChipRowLayout(
      needs: [for (final label in labels) gnTextWidth(context, label, style)],
      textDirection: Directionality.of(context),
      children: [
        for (final (i, label) in labels.indexed)
          GnChip.tag(
            label,
            selected: i == selected,
            onTap: () => onTap(i),
            wide: true,
            large: large,
          ),
      ],
    );
  }
}

/// Lays [GnChipRow]'s chips out at [GnChipRow._widths]. A render object
/// of its own, not a `LayoutBuilder`, so that the row can stand where a
/// parent asks its intrinsic height (Night setup's column).
class _ChipRowLayout extends MultiChildRenderObjectWidget {
  const _ChipRowLayout({
    required this.needs,
    required this.textDirection,
    required super.children,
  });

  static const gap = 6.0;

  final List<double> needs;
  final TextDirection textDirection;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderChipRow(needs, textDirection);

  @override
  void updateRenderObject(BuildContext context, _RenderChipRow renderObject) =>
      renderObject
        ..needs = needs
        ..textDirection = textDirection;
}

class _ChipParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderChipRow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _ChipParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _ChipParentData> {
  _RenderChipRow(this._needs, this._textDirection);

  List<double> _needs;
  set needs(List<double> value) {
    if (listEquals(value, _needs)) return;
    _needs = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _ChipParentData) {
      child.parentData = _ChipParentData();
    }
  }

  double get _natural =>
      GnChipRow._widths(_needs, double.infinity).fold(0.0, (a, b) => a + b) +
      _ChipRowLayout.gap * (_needs.length - 1);

  @override
  double computeMinIntrinsicWidth(double height) => _natural;

  @override
  double computeMaxIntrinsicWidth(double height) => _natural;

  // A chip scales its label down and never wraps it, so it is as tall
  // at any width; asked at its own, its text would answer as if wrapped.
  double _height(double Function(RenderBox) of) =>
      getChildrenAsList().fold(0, (height, chip) => math.max(height, of(chip)));

  @override
  double computeMinIntrinsicHeight(double width) =>
      _height((chip) => chip.getMinIntrinsicHeight(double.infinity));

  @override
  double computeMaxIntrinsicHeight(double width) =>
      _height((chip) => chip.getMaxIntrinsicHeight(double.infinity));

  /// Lays the chips out with [layoutChild] and gives the row's size.
  Size _layout(BoxConstraints constraints, ChildLayouter layoutChild) {
    final widths = GnChipRow._widths(_needs, constraints.maxWidth);
    var height = 0.0;
    for (final (i, child) in getChildrenAsList().indexed) {
      final size = layoutChild(
        child,
        BoxConstraints(
          minWidth: widths[i],
          maxWidth: widths[i],
          maxHeight: constraints.maxHeight,
        ),
      );
      height = math.max(height, size.height);
    }
    final width =
        widths.fold(0.0, (a, b) => a + b) +
        _ChipRowLayout.gap * (widths.length - 1);
    return constraints.constrain(Size(width, height));
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      _layout(constraints, ChildLayoutHelper.dryLayoutChild);

  @override
  void performLayout() {
    size = _layout(constraints, ChildLayoutHelper.layoutChild);
    final rtl = _textDirection == TextDirection.rtl;
    var x = rtl ? size.width : 0.0;
    for (final child in getChildrenAsList()) {
      if (rtl) x -= child.size.width;
      (child.parentData! as _ChipParentData).offset = Offset(
        x,
        (size.height - child.size.height) / 2,
      );
      x += rtl ? -_ChipRowLayout.gap : child.size.width + _ChipRowLayout.gap;
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);
}

const _white = Color(0xFFFFFFFF);
const _clear = Color(0x00000000);

enum _Kind { status, tag, picked, add }
