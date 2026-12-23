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
            _Grabber(color: c.lineStrong),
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
/// scrolls nor closes by a swipe but on its [GnSheetDragBand].
/// It rides above its own keyboard ([OwnKeyboard]).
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
  sheetAnimationStyle: const AnimationStyle(
    duration: GnMotion.quick,
    curve: _sheetCurve,
    reverseCurve: _sheetCurve,
  ),
  builder: (_) => OwnKeyboard(
    child: Builder(
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: fixed
            ? _FixedSheet(child: builder(sheetContext))
            : SingleChildScrollView(child: builder(sheetContext)),
      ),
    ),
  ),
);

/// The sheets' slide, Material's own, which a [GnSheetDragBand] undoes so
/// the sheet stays under the finger.
const _sheetCurve = Easing.legacyDecelerate;

/// Closes the sheet of [context] once what it waited for has come. Nothing
/// when it is closing already, with its page or by a swipe: a plain pop
/// would then close the page under it, the app's last one included.
void closeGnSheet(BuildContext context) {
  if (ModalRoute.isCurrentOf(context) ?? false) Navigator.pop(context);
}

/// The band of a `fixed` [presentGnSheet] sheet that drags it (NS2 A): the
/// grabber over [child], with the close button at its end. Dragged down, it
/// takes the sheet with it; let go past half the sheet or flung down, the
/// sheet closes, else it settles open again. The rest of the sheet keeps
/// its own drags.
class GnSheetDragBand extends StatelessWidget {
  const GnSheetDragBand({super.key, required this.child});

  /// Where [child] starts, under the grabber.
  static const childTop = 23.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final sheet = context.findAncestorStateOfType<_FixedSheetState>();
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onVerticalDragStart: sheet?._start,
      onVerticalDragUpdate: sheet?._update,
      onVerticalDragEnd: sheet?._end,
      onVerticalDragCancel: sheet?._cancel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The close button carries the grabber's meaning for screen
          // readers.
          ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: childTop - 13),
              // Light, as it rides on the sheet's scene.
              child: _Grabber(color: context.gn.ink.withValues(alpha: .55)),
            ),
          ),
          Padding(
            // The button's 40 px circle 16 px from the edge.
            padding: const EdgeInsetsDirectional.only(end: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: child),
                GnIconButton(
                  icon: GnIcons.close,
                  semanticLabel: context.l10n.coreClose,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A `fixed` sheet, which its [GnSheetDragBand] drags by its route's own
/// slide, so the scrim fades with it.
class _FixedSheet extends StatefulWidget {
  const _FixedSheet({required this.child});

  final Widget child;

  @override
  State<_FixedSheet> createState() => _FixedSheetState();
}

class _FixedSheetState extends State<_FixedSheet> {
  /// Past this downward speed, in px/s, a drag closes the sheet.
  static const _fling = 700.0;

  /// The route while a drag moves it.
  ModalRoute<Object?>? _route;

  /// The navigator whose user gesture the drag holds, kept so the gesture
  /// ends even when the route goes mid-drag (Android's back, a redirect),
  /// which disposes the recognizer without a callback.
  NavigatorState? _navigator;

  /// How much of the sheet shows, 0 to 1.
  double _shown = 1;

  void _start(DragStartDetails _) {
    final route = ModalRoute.of(context);
    if (route == null ||
        !route.isCurrent ||
        route.animation?.status != AnimationStatus.completed) {
      return;
    }
    _route = route;
    _navigator = Navigator.of(context);
    _shown = 1;
    route.handleStartBackGesture(progress: 1);
  }

  void _update(DragUpdateDetails details) {
    final route = _route;
    if (route == null) return;
    _shown = (_shown - details.primaryDelta! / context.size!.height).clamp(
      0.0,
      1.0,
    );
    route.handleUpdateBackGestureProgress(progress: _slideFor(_shown));
  }

  void _end(DragEndDetails details) {
    final route = _route;
    if (route == null) return;
    _route = null;
    if (!route.isCurrent) return route.handleCancelBackGesture();
    final speed = details.velocity.pixelsPerSecond.dy;
    // A fling up keeps it open, however low it was let go.
    if (speed > _fling || (speed > -_fling && _shown < .5)) {
      // The route slides out from where the finger left it.
      Navigator.of(context)
        ..pop()
        ..didStopUserGesture();
    } else {
      route.handleCancelBackGesture();
    }
  }

  void _cancel() {
    _route?.handleCancelBackGesture();
    _route = null;
  }

  @override
  void dispose() {
    if (_route != null && (_navigator?.mounted ?? false)) {
      _navigator!.didStopUserGesture();
    }
    super.dispose();
  }

  /// The route's slide that shows [shown] of the sheet through
  /// [_sheetCurve].
  static double _slideFor(double shown) {
    var (low, high) = (0.0, 1.0);
    for (var i = 0; i < 20; i++) {
      final mid = (low + high) / 2;
      if (_sheetCurve.transform(mid) < shown) {
        low = mid;
      } else {
        high = mid;
      }
    }
    return (low + high) / 2;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The sheet's grabber: 40 by 5, centred.
class _Grabber extends StatelessWidget {
  const _Grabber({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Center(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
      ),
      child: const SizedBox(width: 40, height: 5),
    ),
  );
}
