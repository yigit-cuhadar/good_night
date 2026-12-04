import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// One row of a [GnListCard]: a leading amber icon, a title with an optional
/// line under it, an optional [value], then a [trailing] widget (a switch) or
/// a chevron when the row has an [onTap].
///
/// [destructive] is red without a chevron; [enabled] false fades the row to
/// 45% and ignores taps.
class GnListRow extends StatelessWidget {
  const GnListRow({
    super.key,
    required this.title,
    this.icon,
    this.subtitle,
    this.value,
    this.trailing,
    this.onTap,
    this.destructive = false,
    this.enabled = true,
  });

  final String title;
  final GnIconData? icon;
  final String? subtitle;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final tint = destructive ? c.danger : null;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Row(
        children: [
          if (icon != null) ...[
            GnIcon(icon!, size: 20, color: tint ?? c.accent),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: GnSpace.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GnType.body.copyWith(color: tint ?? c.ink),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: GnType.bodySm.copyWith(
                        fontSize: 12,
                        height: 16 / 12,
                        color: c.inkMuted,
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (value != null) ...[
            const SizedBox(width: 12),
            Text(
              value!,
              style: GnType.body.copyWith(fontSize: 14, color: c.inkMuted),
            ),
          ],
          if (trailing != null) ...[
            const SizedBox(width: 12),
            trailing!,
          ] else if (onTap != null && !destructive) ...[
            const SizedBox(width: 12),
            GnIcon(GnIcons.chevron, size: 18, color: c.inkSubtle),
          ],
        ],
      ),
    );
    return Opacity(
      opacity: enabled ? 1 : .45,
      child: onTap == null
          ? row
          : GnTappable(onTap: enabled ? onTap : null, child: row),
    );
  }
}
