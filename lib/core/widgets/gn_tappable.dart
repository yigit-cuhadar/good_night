import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The press behaviour of every tappable GoodNight component: no ink, the
/// content dips while pressed, and a disabled one ([onTap] null) ignores
/// taps. Stands still under Reduce Motion.
class GnTappable extends StatefulWidget {
  const GnTappable({
    super.key,
    required this.onTap,
    required this.child,
    this.semanticLabel,
    this.selected,
  });

  final VoidCallback? onTap;
  final Widget child;

  /// Replaces the label read from [child].
  final String? semanticLabel;

  /// Set for toggles: whether the control is on.
  final bool? selected;

  @override
  State<GnTappable> createState() => _GnTappableState();
}

class _GnTappableState extends State<GnTappable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return Semantics(
      button: true,
      enabled: enabled,
      selected: widget.selected,
      label: widget.semanticLabel,
      excludeSemantics: widget.semanticLabel != null,
      onTap: widget.onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        onTapDown: enabled ? (_) => _setPressed(true) : null,
        onTapUp: enabled ? (_) => _setPressed(false) : null,
        onTapCancel: enabled ? () => _setPressed(false) : null,
        child: AnimatedOpacity(
          opacity: _pressed ? .7 : 1,
          duration: GnMotion.reduced(context) ? Duration.zero : GnMotion.quick,
          child: widget.child,
        ),
      ),
    );
  }
}
