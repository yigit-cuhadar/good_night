import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_button.dart';
import 'gn_icon_button.dart';

/// The bar of a page without a scene: a bare back (or close) button, the
/// title centred and an optional action: text, or a bare icon when
/// [actionIcon] is set ([actionLabel] then names it for screen readers). A
/// tab's root page has no [onLeading] and so no button.
class GnTopBar extends StatelessWidget {
  const GnTopBar({
    super.key,
    required this.title,
    this.onLeading,
    this.close = false,
    this.actionLabel,
    this.onAction,
    this.actionIcon,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'An action needs both a label and a callback.',
       );

  final String title;
  final VoidCallback? onLeading;

  /// Shows a close button instead of back, for a page that rises over another.
  final bool close;
  final String? actionLabel;
  final VoidCallback? onAction;
  final GnIconData? actionIcon;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 52,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: onLeading == null
                ? null
                : Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: GnIconButton(
                      icon: close ? GnIcons.close : GnIcons.back,
                      semanticLabel: close
                          ? context.l10n.coreClose
                          : context.l10n.coreBack,
                      onPressed: onLeading,
                      bare: true,
                    ),
                  ),
          ),
          const SizedBox(width: GnSpace.sm),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: GnType.pageTitle.copyWith(color: context.gn.ink),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          const SizedBox(width: GnSpace.sm),
          SizedBox(
            width: 72,
            child: actionLabel == null
                ? null
                : Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: actionIcon != null
                        ? GnIconButton(
                            icon: actionIcon!,
                            semanticLabel: actionLabel!,
                            onPressed: onAction,
                            bare: true,
                          )
                        : FittedBox(
                            fit: BoxFit.scaleDown,
                            child: GnButton(
                              label: actionLabel!,
                              onPressed: onAction,
                              kind: GnButtonKind.text,
                            ),
                          ),
                  ),
          ),
        ],
      ),
    ),
  );
}
