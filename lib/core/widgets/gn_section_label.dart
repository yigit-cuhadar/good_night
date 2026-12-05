import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The small heading over a group of rows, with an optional [note] at the
/// right (a month's averages), or with an [icon] over a wheel.
class GnSectionLabel extends StatelessWidget {
  const GnSectionLabel(this.text, {super.key, this.icon, this.note});

  final String text;
  final GnIconData? icon;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final muted = context.gn.inkMuted;
    final label = Semantics(
      header: true,
      child: Text(
        text,
        style: GnType.bodySm.copyWith(
          fontWeight: FontWeight.w800,
          color: muted,
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
      child: icon != null
          ? Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                GnIcon(icon!, size: 16, color: muted),
                Flexible(child: label),
              ],
            )
          : note != null
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              spacing: GnSpace.sm,
              children: [
                Expanded(child: label),
                Text(note!, style: GnType.bodySm.copyWith(color: muted)),
              ],
            )
          : label,
    );
  }
}
