import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// One line: an icon, where the night came from, and a link that explains
/// ([onLink]) with an amber underline, or none when [link] is null (on
/// Tonight, WT A). [interrupted] draws the line in the danger colour.
class GnSourceNote extends StatelessWidget {
  const GnSourceNote({
    super.key,
    required this.icon,
    required this.text,
    this.link,
    this.onLink,
    this.interrupted = false,
  });

  final GnIconData icon;
  final String text;
  final String? link;
  final VoidCallback? onLink;
  final bool interrupted;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final color = interrupted ? gn.danger : gn.inkMuted;
    return Row(
      spacing: 7,
      children: [
        GnIcon(icon, size: 16, color: color),
        Expanded(
          child: Text(text, style: GnType.bodySm.copyWith(color: color)),
        ),
        if (link case final link?)
          Semantics(
            link: true,
            label: link,
            excludeSemantics: true,
            onTap: onLink,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onLink,
              child: GnHitArea(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: gn.accent)),
                  ),
                  child: Text(
                    link,
                    style: GnType.bodySm.copyWith(
                      fontWeight: FontWeight.w700,
                      color: gn.ink,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
