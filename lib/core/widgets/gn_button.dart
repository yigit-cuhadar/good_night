import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';
import 'text_fit.dart';

enum GnButtonKind {
  /// Amber with a soft glow; one per screen.
  primary,

  /// The surface with a hairline.
  secondary,

  /// Amber text, no shape.
  text,

  /// A red outline; the filled red is never used.
  danger,

  /// Red text, no shape; a destructive action under a sheet's main one.
  textDanger,

  /// Ink with the ground's text, no glow: Sign in with Apple, which Apple
  /// asks to be white or black.
  ink,
}

/// A pill button. Disabled when [onPressed] is null (40%, no glow); [busy]
/// shows a spinner with the label and ignores taps.
class GnButton extends StatelessWidget {
  const GnButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = GnButtonKind.primary,
    this.icon,
    this.small = false,
    this.fullWidth = false,
    this.busy = false,
    this.wraps = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final GnButtonKind kind;
  final GnIconData? icon;

  /// 40 px, for use inside cards.
  final bool small;
  final bool fullWidth;
  final bool busy;

  /// A label too long for one line takes more instead of being cut, and one
  /// with a word too wide for the page is drawn smaller.
  final bool wraps;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final enabled = onPressed != null;
    final (Color foreground, Color? fill, Border? border) = switch (kind) {
      GnButtonKind.primary => (c.onAccent, c.accent, null),
      GnButtonKind.secondary => (c.ink, c.surface, Border.all(color: c.line)),
      GnButtonKind.text => (c.accent, null, null),
      GnButtonKind.textDanger => (c.danger, null, null),
      GnButtonKind.ink => (c.ground, c.ink, null),
      GnButtonKind.danger => (
        c.danger,
        null,
        Border.all(color: c.danger.withValues(alpha: .45)),
      ),
    };
    final bare = kind == GnButtonKind.text || kind == GnButtonKind.textDanger;
    final height = small
        ? 40.0
        : bare
        ? 44.0
        : 54.0;
    final style = GnType.button.copyWith(
      fontSize: small ? 15 : null,
      height: small ? 20 / 15 : null,
      color: foreground,
    );
    final glow = kind == GnButtonKind.primary && enabled;
    final side = bare
        ? 12.0
        : small
        ? 18.0
        : 26.0;
    // The widest the label gets. Not a LayoutBuilder's width: buttons stand
    // in pages laid out by their intrinsic height.
    final widest =
        MediaQuery.sizeOf(context).width - 2 * GnSpace.gutter - 2 * side;

    Widget content = ConstrainedBox(
      constraints: BoxConstraints(minHeight: height),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fill,
          border: border,
          // Two or more lines keep clear of a pill's corners.
          borderRadius: BorderRadius.circular(wraps ? 44 : 999),
          boxShadow: glow
              ? [
                  BoxShadow(
                    color: c.accent.withValues(alpha: .35),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: side,
            vertical: wraps ? MediaQuery.textScalerOf(context).scale(6) : 0,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (busy) ...[
                GnSpinner(color: foreground),
                const SizedBox(width: GnSpace.sm),
              ] else if (icon != null) ...[
                GnIcon(icon!, size: 20, color: foreground),
                const SizedBox(width: GnSpace.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  textAlign: wraps ? TextAlign.center : null,
                  style: wraps
                      ? style.copyWith(
                          fontSize:
                              style.fontSize! *
                              gnLongestWordFit(context, label, style, widest),
                        )
                      : style,
                  maxLines: wraps ? null : 1,
                  overflow: wraps ? null : TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (fullWidth) content = SizedBox(width: double.infinity, child: content);
    return Opacity(
      opacity: enabled ? 1 : .4,
      child: GnTappable(
        onTap: enabled && !busy ? onPressed : null,
        child: content,
      ),
    );
  }
}

/// A three-quarter ring that turns; still under Reduce Motion.
/// The busy mark: an open ring turning, [size] square (a busy button's,
/// the Sounds play button's while its sounds download).
class GnSpinner extends StatefulWidget {
  const GnSpinner({super.key, required this.color, this.size = 18});

  final Color color;
  final double size;

  @override
  State<GnSpinner> createState() => _SpinnerState();
}

class _SpinnerState extends State<GnSpinner>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RotationTransition(
    turns: _controller,
    child: CustomPaint(
      size: Size.square(widget.size),
      painter: _SpinnerPainter(widget.color),
    ),
  );
}

class _SpinnerPainter extends CustomPainter {
  const _SpinnerPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 2.5;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    canvas.drawArc(
      rect,
      0,
      1.5 * math.pi,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
  }

  @override
  bool shouldRepaint(_SpinnerPainter old) => old.color != color;
}
