import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// The face of a dialog: an optional [art] at the top (a screen puts Puff
/// there), a title, a text and stacked [actions], each stretched to the
/// dialog's width. [showGnDialog] shows it centred over the scrim.
class GnDialog extends StatelessWidget {
  const GnDialog({
    super.key,
    required this.title,
    required this.message,
    required this.actions,
    this.art,
  });

  final String title;
  final String message;
  final List<Widget> actions;
  final Widget? art;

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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (art != null) ...[art!, const SizedBox(height: 10)],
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
}) => showDialog<T>(
  context: context,
  barrierColor: context.gn.scrim,
  animationStyle: GnMotion.reduced(context)
      ? AnimationStyle.noAnimation
      : const AnimationStyle(duration: GnMotion.quick),
  builder: (dialogContext) => Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: GnSpace.lg),
      child: Material(
        type: MaterialType.transparency,
        child: GnDialog(
          title: title,
          message: message,
          art: art,
          actions: actionsBuilder(dialogContext),
        ),
      ),
    ),
  ),
);
