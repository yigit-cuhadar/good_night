import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// One line icon: SVG shapes on a 24×24 grid, stroked with round caps and
/// joins.
@immutable
class GnIconData {
  const GnIconData(
    this.shapes, {
    this.ownColors = false,
    this.matchTextDirection = false,
  });

  final String shapes;

  /// Drawn in the shapes' own colours, not the icon's: a brand's mark
  /// that may not be recoloured.
  final bool ownColors;

  /// Mirrored in right-to-left text, as an arrow pointing back or onward.
  final bool matchTextDirection;
}

/// Draws a [GnIconData] in the surrounding [IconTheme]'s colour and size.
class GnIcon extends StatelessWidget {
  const GnIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final GnIconData icon;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final size = this.size ?? theme.size ?? 24;
    final color = this.color ?? theme.color ?? const Color(0xFFFFFFFF);
    return Semantics(
      label: semanticLabel,
      excludeSemantics: semanticLabel == null,
      child: SvgPicture.string(
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
        'fill="none" stroke="#000" stroke-width="1.8" stroke-linecap="round" '
        'stroke-linejoin="round">${icon.shapes}</svg>',
        width: size,
        height: size,
        matchTextDirection: icon.matchTextDirection,
        colorFilter: icon.ownColors
            ? null
            : ColorFilter.mode(color, BlendMode.srcIn),
      ),
    );
  }
}
