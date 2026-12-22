import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_icon_button.dart';

/// The face of a dialog: an optional [art] at the top (a screen puts Puff
/// there), a title, a text, an optional [field] and stacked
/// [actions], each stretched to the
/// dialog's width, and a close button in the corner when [onClose] is set
/// (a question that may be left unanswered). Without the height for it all,
/// what is above the actions scrolls. [showGnDialog] shows it centred over
/// the scrim.
class GnDialog extends StatelessWidget {
  const GnDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
    this.art,
    this.onClose,
    this.field,
  });

  final String title;
  final String message;
  final List<Widget> actions;
  final Widget? field;
  final Widget? art;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return ConstrainedBox(
      constraints: const BoxConstraints.tightFor(width: 320),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.groundDeep,
          border: Border.all(color: c.line),
          borderRadius: BorderRadius.circular(GnRadius.sheet),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (art != null) ...[
                            art!,
                            const SizedBox(height: 10),
                          ],
                          Semantics(
                            header: true,
                            child: Text(
                              title,
                              textAlign: TextAlign.center,
                              style: GnType.title.copyWith(
                                fontSize: 20,
                                height: 26 / 20,
                                color: c.ink,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            message,
                            textAlign: TextAlign.center,
                            style: GnType.bodySm.copyWith(color: c.inkMuted),
                          ),
                          const SizedBox(height: 10),
                          if (field case final field?) ...[
                            SizedBox(width: double.infinity, child: field),
                            const SizedBox(height: 14),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < actions.length; i++) ...[
                          if (i > 0) const SizedBox(height: 10),
                          actions[i],
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (onClose != null)
              PositionedDirectional(
                top: 10,
                end: 10,
                child: GnIconButton(
                  icon: GnIcons.close,
                  semanticLabel: context.l10n.coreClose,
                  onPressed: onClose,
                  bare: true,
                  muted: true,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Shows a [GnDialog] over the scrim. [actionsBuilder] gets the dialog's own
/// context so an action can close it with `Navigator.pop(context, value)`.
Future<T?> showGnDialog<T>(
  BuildContext context, {
  required String title,
  required String message,
  required List<Widget> Function(BuildContext dialogContext) actionsBuilder,
  Widget? art,
}) => presentGnDialog<T>(
  context,
  builder: (dialogContext) => GnDialog(
    title: title,
    message: message,
    art: art,
    actions: actionsBuilder(dialogContext),
  ),
);

/// Shows the [GnDialog] that [builder] makes over the scrim, for a dialog
/// that keeps its own state and closes itself with
/// `Navigator.pop(context, value)`; a tap outside resolves to null. Its own
/// keyboard ([OwnKeyboard]) leaves it centred in the room above.
Future<T?> presentGnDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) => showDialog<T>(
  context: context,
  barrierColor: context.gn.scrim,
  animationStyle: const AnimationStyle(duration: GnMotion.quick),
  // Its own, inside: a keyboard over it does not take the bottom's away.
  useSafeArea: false,
  builder: (_) => OwnKeyboard(
    child: SafeArea(
      child: Builder(
        builder: (dialogContext) => Padding(
          padding:
              const EdgeInsets.symmetric(
                horizontal: GnSpace.lg,
                vertical: GnSpace.sm,
              ) +
              EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(dialogContext).bottom,
              ),
          child: Center(
            child: Material(
              type: MaterialType.transparency,
              child: builder(dialogContext),
            ),
          ),
        ),
      ),
    ),
  ),
);
