import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// One row of a [GnListCard]: a leading amber icon (or a [leading] widget,
/// such as a small score ring), a title with an optional [badge] beside it
/// and an optional line under it, an optional [value] with an optional
/// [valueNote] under it, then a [trailing] widget (a switch) or a chevron
/// when the row has an [onTap].
///
/// [destructive] is red without a chevron; [muted] greys the title (a loud
/// noise of unknown kind); [valueError] turns the value red;
/// [enabled] false fades the row to 45% and ignores taps; [singleLine]
/// keeps the title on one line, ending it with an ellipsis (an address).
class GnListRow extends StatelessWidget {
  const GnListRow({
    super.key,
    required this.title,
    this.icon,
    this.leading,
    this.badge,
    this.subtitle,
    this.value,
    this.valueNote,
    this.valueError = false,
    this.trailing,
    this.onTap,
    this.destructive = false,
    this.muted = false,
    this.enabled = true,
    this.singleLine = false,
  }) : assert(icon == null || leading == null, 'An icon or a leading widget.');

  final String title;
  final GnIconData? icon;
  final Widget? leading;
  final Widget? badge;
  final String? subtitle;
  final String? value;
  final String? valueNote;
  final bool valueError;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;
  final bool muted;
  final bool enabled;
  final bool singleLine;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final tint = destructive ? c.danger : null;
    final small = GnType.bodySm.copyWith(
      fontSize: 12,
      height: 16 / 12,
      color: c.inkMuted,
    );
    final titleText = Text(
      title,
      maxLines: singleLine ? 1 : null,
      overflow: singleLine ? TextOverflow.ellipsis : null,
      style: GnType.body.copyWith(color: tint ?? (muted ? c.inkMuted : c.ink)),
    );
    final row = ConstrainedBox(
      constraints: BoxConstraints(minHeight: leading == null ? 52 : 64),
      child: Row(
        children: [
          if (icon != null) ...[
            GnIcon(icon!, size: 20, color: tint ?? c.accent),
            const SizedBox(width: 12),
          ] else if (leading != null) ...[
            leading!,
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: GnSpace.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (badge == null)
                    titleText
                  else
                    Wrap(
                      spacing: GnSpace.sm,
                      runSpacing: 2,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [titleText, badge!],
                    ),
                  if (subtitle != null) Text(subtitle!, style: small),
                ],
              ),
            ),
          ),
          if (value != null) ...[
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value!,
                  style: GnType.body.copyWith(
                    fontSize: 14,
                    color: valueError ? c.danger : c.inkMuted,
                  ),
                ),
                if (valueNote != null) Text(valueNote!, style: small),
              ],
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
