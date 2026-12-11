import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_button.dart';
import 'gn_icon_button.dart';

/// The face of a bottom sheet: grabber, an optional [art] (Puff) beside the
/// title with an optional line, an optional close button, an optional
/// [child] and one
/// full-width action (none without [actionLabel]), disabled while
/// [onAction] is null, with an optional [secondaryAction] (a text
/// [GnButton]) under it. [showGnSheet] raises it over the scrim.
class GnBottomSheet extends StatelessWidget {
  const GnBottomSheet({
    super.key,
    required this.title,
    this.child,
    this.actionLabel,
    this.onAction,
    this.message,
    this.onClose,
    this.secondaryAction,
    this.art,
    this.messageType = GnType.bodySm,
  });

  final String title;
  final String? message;

  /// [GnType.body] for a sheet whose line is all it says (Studio › App
  /// gate · update available).
  final TextStyle messageType;
  final Widget? child;

  /// No action button when null: a sheet of choices picks on a tap.
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Shows the close button when set.
  final VoidCallback? onClose;
  final Widget? secondaryAction;
  final Widget? art;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: c.groundDeep,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(GnRadius.sheet),
          ),
          side: BorderSide(color: c.line),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 8, 20, math.max(28, inset)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.lineStrong,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const SizedBox(width: 40, height: 5),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (art != null) ...[art!, const SizedBox(width: 12)],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          title,
                          style: GnType.title.copyWith(
                            fontSize: 20,
                            height: 26 / 20,
                            color: c.ink,
                          ),
                        ),
                      ),
                      if (message != null)
                        Text(
                          message!,
                          style: messageType.copyWith(color: c.inkMuted),
                        ),
                    ],
                  ),
                ),
                if (onClose != null) ...[
                  const SizedBox(width: 12),
                  GnIconButton(
                    icon: GnIcons.close,
                    semanticLabel: context.l10n.coreClose,
                    onPressed: onClose,
                  ),
                ],
              ],
            ),
            if (child case final child?) ...[const SizedBox(height: 14), child],
            if (actionLabel case final label?) ...[
              const SizedBox(height: 14),
              GnButton(label: label, onPressed: onAction, fullWidth: true),
            ],
            if (secondaryAction != null) ...[
              const SizedBox(height: GnSpace.sm),
              Center(child: secondaryAction),
            ],
          ],
        ),
      ),
    );
  }
}

/// Raises a [GnBottomSheet] over the scrim. The action calls [onAction] and
/// closes the sheet; the close button and a swipe or tap outside close it
/// without. Resolves to true when the action closed it.
Future<bool> showGnSheet(
  BuildContext context, {
  required String title,
  required Widget child,
  required String actionLabel,
  required VoidCallback onAction,
  String? message,
  bool showClose = true,
}) async {
  final result = await presentGnSheet<bool>(
    context,
    builder: (sheetContext) => GnBottomSheet(
      title: title,
      message: message,
      actionLabel: actionLabel,
      onAction: () {
        onAction();
        Navigator.of(sheetContext).pop(true);
      },
      onClose: showClose ? () => Navigator.of(sheetContext).pop(false) : null,
      child: child,
    ),
  );
  return result ?? false;
}

/// Raises the [GnBottomSheet] that [builder] makes over the scrim, for a
/// sheet that keeps its own state and closes itself with
/// `Navigator.pop(context, value)`; a swipe or tap outside resolves to null.
/// A [fixed] sheet, whose content takes drags itself (the mixer), neither
/// scrolls nor closes by a swipe.
Future<T?> presentGnSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool fixed = false,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  enableDrag: !fixed,
  backgroundColor: Colors.transparent,
  elevation: 0,
  barrierColor: context.gn.scrim,
  sheetAnimationStyle: const AnimationStyle(duration: GnMotion.quick),
  builder: (sheetContext) => Padding(
    padding: EdgeInsets.only(
      bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
    ),
    child: fixed
        ? builder(sheetContext)
        : SingleChildScrollView(child: builder(sheetContext)),
  ),
);
