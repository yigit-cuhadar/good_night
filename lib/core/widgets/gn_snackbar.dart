import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_tappable.dart';

/// The strip a snackbar shows: light on the dark app so it is seen, with one
/// optional action. [error] is the red form. [showGnSnackbar] raises it.
class GnSnackbar extends StatelessWidget {
  const GnSnackbar({
    super.key,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.error = false,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'An action needs both a label and a callback.',
       );

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool error;

  // The error strip has no colour role: its text is a near-black red.
  static const _onError = Color(0xFF2A0A08);

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final text = error ? _onError : c.ground;
    // The action is the amber toned down to read on the light strip.
    final action = error
        ? _onError
        : Color.lerp(const Color(0xFF6B3A00), c.accent, .7)!;
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: error ? c.danger : c.ink,
          borderRadius: BorderRadius.circular(GnRadius.md),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      message,
                      style: GnType.body.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: text,
                      ),
                    ),
                  ),
                ),
                if (actionLabel != null) ...[
                  const SizedBox(width: 10),
                  GnTappable(
                    onTap: onAction,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 14,
                      ),
                      child: Text(
                        actionLabel!,
                        style: GnType.body.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: action,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows a [GnSnackbar] for four seconds, floating above the [Scaffold]'s
/// bottom navigation bar. The action runs [onAction] and dismisses it.
ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showGnSnackbar(
  BuildContext context,
  String message, {
  String? actionLabel,
  VoidCallback? onAction,
  bool error = false,
}) {
  final messenger = ScaffoldMessenger.of(context);
  return messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      elevation: 0,
      padding: EdgeInsets.zero,
      margin: const EdgeInsets.fromLTRB(
        GnSpace.gutter,
        0,
        GnSpace.gutter,
        GnSpace.sm,
      ),
      duration: const Duration(seconds: 4),
      content: GnSnackbar(
        message: message,
        error: error,
        actionLabel: actionLabel,
        onAction: onAction == null
            ? null
            : () {
                messenger.hideCurrentSnackBar();
                onAction();
              },
      ),
    ),
  );
}
