import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// A 40 px round button with a 22 px icon. [semanticLabel] names it for
/// screen readers. Disabled when [onPressed] is null.
class GnIconButton extends StatelessWidget {
  const GnIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.bare = false,
    this.muted = false,
    this.toggled = false,
    this.onScene = false,
  });

  final GnIconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  /// No circle; for a [GnTopBar].
  final bool bare;

  /// With [bare], the icon in muted ink; for a dialog's close.
  final bool muted;

  /// On: filled amber.
  final bool toggled;

  /// White glass with a white icon, over the scene.
  final bool onScene;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final (Color? fill, Color foreground) = toggled
        ? (c.accent, c.onAccent)
        : onScene
        ? (const Color(0x29FFFFFF), const Color(0xFFFFFFFF))
        : bare
        ? (null, muted ? c.inkMuted : c.ink)
        : (c.ink.withValues(alpha: .14), c.ink);
    return Opacity(
      opacity: onPressed == null ? .35 : 1,
      child: GnTappable(
        onTap: onPressed,
        semanticLabel: semanticLabel,
        selected: toggled ? true : null,
        child: GnHitArea(
          child: DecoratedBox(
            decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
            child: SizedBox.square(
              dimension: 40,
              child: Center(child: GnIcon(icon, size: 22, color: foreground)),
            ),
          ),
        ),
      ),
    );
  }
}
