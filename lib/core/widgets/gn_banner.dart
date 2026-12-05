import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_button.dart';

/// A notice inside a page. The default form is amber-soft with an icon, a
/// title, a line and one small primary action, for something the user must
/// fix. [GnBanner.info] is a plain surface with one line.
class GnBanner extends StatelessWidget {
  const GnBanner({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  }) : _info = false;

  const GnBanner.info({
    super.key,
    required this.message,
    this.icon = GnIcons.info,
  }) : title = null,
       actionLabel = null,
       onAction = null,
       _info = true;

  final GnIconData icon;
  final String? title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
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
            GnIcon(icon, size: 20, color: foreground),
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
