import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_button.dart';
import 'gn_tappable.dart';

/// A notice inside a page. The default form is amber-soft with an icon, a
/// title, a line and an optional small primary action, for something the
/// user must fix or do. [GnBanner.settings] is the same notice as Settings
/// shows it above a section: one line opening with a bold [lead] and an
/// amber text action. [GnBanner.info] is a plain surface with one line;
/// its [iconColor] marks a good state (the success colour), a [link]
/// after its line, in ink then, opens where the line points, and with a
/// bold [lead] the icon centres on the text (the morning light).
class GnBanner extends StatelessWidget {
  const GnBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  }) : iconColor = null,
       lead = null,
       link = null,
       onLink = null,
       _info = false;

  const GnBanner.settings({
    super.key,
    required this.icon,
    required String this.lead,
    required this.message,
    required String this.actionLabel,
    required this.onAction,
  }) : title = null,
       iconColor = null,
       link = null,
       onLink = null,
       _info = false;

  const GnBanner.info({
    super.key,
    required this.message,
    this.icon = GnIcons.info,
    this.iconColor,
    this.lead,
    this.link,
    this.onLink,
  }) : assert((link == null) == (onLink == null), 'A link needs both.'),
       title = null,
       actionLabel = null,
       onAction = null,
       _info = true;

  final GnIconData icon;
  final String? title;

  /// Bold, in the same line before [message].
  final String? lead;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Color? iconColor;
  final String? link;
  final VoidCallback? onLink;
  final bool _info;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final foreground = _info ? c.inkMuted : c.onAccentSoft;
    final bold = _text(foreground)
        .copyWith(color: c.ink, fontWeight: FontWeight.w700);
    final action = actionLabel;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _info ? c.surface : c.accentSoft,
        border: _info ? Border.all(color: c.line) : null,
        borderRadius: BorderRadius.circular(GnRadius.md),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: _info ? 11 : 12,
          horizontal: _info ? 13 : 14,
        ),
        child: Row(
          crossAxisAlignment: _info && lead != null
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            GnIcon(icon, size: 20, color: iconColor ?? foreground),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) ...[
                    Text(title!, style: bold),
                    const SizedBox(height: 6),
                  ],
                  if (link case final link?)
                    GnTappable(
                      onTap: onLink,
                      semanticLabel: '$message $link',
                      child: Text.rich(
                        TextSpan(
                          text: '$message ',
                          children: [
                            TextSpan(
                              text: link,
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.underline,
                                decorationColor: c.accent,
                              ),
                            ),
                          ],
                        ),
                        style: _text(c.ink),
                      ),
                    )
                  else
                    Text.rich(
                      TextSpan(
                        children: [
                          if (lead != null)
                            TextSpan(text: '$lead ', style: bold),
                          TextSpan(text: message),
                        ],
                      ),
                      style: _text(foreground),
                    ),
                  if (action != null && title == null) ...[
                    const SizedBox(height: 6),
                    GnTappable(
                      onTap: onAction,
                      child: Text(
                        action,
                        style: GnType.button.copyWith(
                          height: 24 / 17,
                          color: c.accent,
                        ),
                      ),
                    ),
                  ] else if (action != null) ...[
                    const SizedBox(height: 6),
                    GnButton(label: action, onPressed: onAction, small: true),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static TextStyle _text(Color color) =>
      GnType.body.copyWith(fontSize: 14, height: 20 / 14, color: color);
}
