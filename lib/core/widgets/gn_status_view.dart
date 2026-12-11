import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_button.dart';

/// A page with nothing to show: a [art] slot at the top (Puff idle for empty,
/// concerned for an error), a title, a line and one action (an empty page
/// may have none; a null [onAction] turns it off). Empty uses a small
/// primary button, error a small secondary one, [busy] with a spinner while
/// it works (Retry).
class GnStatusView extends StatelessWidget {
  const GnStatusView.empty({
    super.key,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.art,
  }) : assert(actionLabel != null || onAction == null),
       _error = false,
       busy = false,
       icon = null;

  const GnStatusView.error({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.art,
    this.busy = false,
  }) : _error = true,
       icon = null;

  /// The no-art form, before the opening has shown Puff (Studio ›
  /// StatusView, DL2 B): [icon] in a small surface circle, and one filled
  /// full-width action.
  const GnStatusView.noArt({
    super.key,
    required GnIconData this.icon,
    required this.title,
    required this.message,
    required String this.actionLabel,
    required this.onAction,
  }) : art = null,
       busy = false,
       _error = true;

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? art;
  final bool _error;
  final bool busy;

  /// The no-art form's icon; null in the others.
  final GnIconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (art != null) ...[art!, const SizedBox(height: GnSpace.sm)],
          if (icon case final icon?) ...[
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: c.surface,
                border: Border.all(color: c.line),
              ),
              alignment: Alignment.center,
              child: GnIcon(icon, size: 26, color: c.inkMuted),
            ),
            const SizedBox(height: GnSpace.sm),
          ],
          Semantics(
            header: true,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: GnType.title.copyWith(
                fontSize: 18,
                height: 24 / 18,
                color: c.ink,
              ),
            ),
          ),
          const SizedBox(height: GnSpace.sm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: GnType.bodySm.copyWith(color: c.inkMuted),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: GnSpace.sm),
            if (icon == null)
              GnButton(
                label: actionLabel!,
                onPressed: onAction,
                small: true,
                busy: busy,
                kind: _error ? GnButtonKind.secondary : GnButtonKind.primary,
              )
            else ...[
              const SizedBox(height: GnSpace.xs),
              GnButton(
                label: actionLabel!,
                onPressed: onAction,
                fullWidth: true,
              ),
            ],
          ],
        ],
      ),
    );
  }
}
