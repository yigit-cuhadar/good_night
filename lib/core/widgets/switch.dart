import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// An on/off switch: amber with a dark knob when on, the sunken track with a
/// muted knob when off. A null [onChanged] disables it.
class GnSwitch extends StatelessWidget {
  const GnSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final enabled = onChanged != null;
    final duration = GnMotion.reduced(context) ? Duration.zero : GnMotion.quick;
    return Semantics(
      toggled: value,
      enabled: enabled,
      label: semanticLabel,
      excludeSemantics: true,
      onTap: enabled ? () => onChanged!(!value) : null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? () => onChanged!(!value) : null,
        child: Opacity(
          opacity: enabled ? 1 : .4,
          child: AnimatedContainer(
            duration: duration,
            curve: Curves.easeOut,
            width: 51,
            height: 31,
            padding: const EdgeInsets.all(2),
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            decoration: BoxDecoration(
              color: value ? gn.accent : gn.surfaceSunken,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Container(
              width: 27,
              height: 27,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: value ? gn.onAccent : gn.inkMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
