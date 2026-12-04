import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// Two or three options on a pill track; the chosen one is a raised surface
/// pill. [options] maps each value to its label, in order.
class GnSegmented<T> extends StatelessWidget {
  const GnSegmented({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final Map<T, String> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    assert(options.length >= 2 && options.length <= 3);
    final gn = context.gn;
    final duration = GnMotion.reduced(context) ? Duration.zero : GnMotion.quick;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: gn.surfaceSunken,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        spacing: 4,
        children: [
          for (final MapEntry(key: option, value: label) in options.entries)
            Expanded(
              child: Semantics(
                button: true,
                selected: option == value,
                label: label,
                excludeSemantics: true,
                onTap: () => onChanged(option),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(option),
                  child: AnimatedContainer(
                    duration: duration,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: option == value ? gn.surface : null,
                      borderRadius: BorderRadius.circular(99),
                      boxShadow: option == value
                          ? const [
                              BoxShadow(
                                color: Color(0x59080418),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      label,
                      style: GnType.body.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: option == value ? gn.ink : gn.inkMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
