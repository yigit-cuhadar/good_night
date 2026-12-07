import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_button.dart';
import 'gn_tappable.dart';

/// A notice inside a page. The default form is amber-soft with an icon, a
/// title, a line and an optional small primary action, for something the
/// user must fix or do. [GnBanner.info] is a plain surface with one line;
/// its [iconColor] marks a good state (the success colour), and a [link]
/// after its line, in ink then, opens where the line points.
class GnBanner extends StatelessWidget {
  const GnBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  }) : iconColor = null,
       link = null,
       onLink = null,
       _info = false;

  const GnBanner.info({
    super.key,
    required this.message,
    this.icon = GnIcons.info,
    this.iconColor,
    this.link,
    this.onLink,
  }) : assert((link == null) == (onLink == null), 'A link needs both.'),
       title = null,
       actionLabel = null,
       onAction = null,
       _info = true;

  final GnIconData icon;
  final String? title;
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GnIcon(icon, size: 20, color: iconColor ?? foreground),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) ...[
                    Text(
                      title!,
                      style: _text(foreground)
                          .copyWith(color: c.ink, fontWeight: FontWeight.w700),
                    ),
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
                    Text(message, style: _text(foreground)),
                  if (actionLabel != null) ...[
                    const SizedBox(height: 6),
                    GnButton(
                      label: actionLabel!,
                      onPressed: onAction,
                      small: true,
                    ),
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
