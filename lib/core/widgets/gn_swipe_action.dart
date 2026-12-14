import 'package:flutter/semantics.dart';

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_card.dart';
import 'gn_tappable.dart';

/// A row of a [GnListCard] that swipes toward its start (left, right in
/// right-to-left text) to show one red action under its end: [icon] over [label]. Tapping the action closes the row and calls
/// [onAction]; tapping the row or swiping back closes it. Screen readers get
/// the action as one of the row's actions.
class GnSwipeAction extends StatefulWidget implements GnFullWidthRow {
  const GnSwipeAction({
    super.key,
    required this.child,
    required this.label,
    required this.icon,
    required this.onAction,
  });

  /// How far the row slides, the action's width.
  static const actionWidth = 96.0;

  final Widget child;
  final String label;
  final GnIconData icon;
  final VoidCallback onAction;

  @override
  bool get fullWidth => true;

  @override
  State<GnSwipeAction> createState() => _GnSwipeActionState();
}

class _GnSwipeActionState extends State<GnSwipeAction>
    with SingleTickerProviderStateMixin {
  /// 0 closed, 1 open.
  late final _open = AnimationController(vsync: this, duration: GnMotion.quick);

  @override
  void dispose() {
    _open.dispose();
    super.dispose();
  }

  void _settle(bool open) {
    final target = open ? 1.0 : 0.0;
    _open.animateTo(target, curve: Curves.easeOut);
  }

  /// 1 when the action is on the right, -1 in right-to-left text.
  double get _side =>
      Directionality.of(context) == TextDirection.rtl ? -1.0 : 1.0;

  void _drag(DragUpdateDetails details) =>
      _open.value -= _side * details.primaryDelta! / GnSwipeAction.actionWidth;

  void _release(DragEndDetails details) {
    final velocity = _side * (details.primaryVelocity ?? 0);
    if (velocity.abs() > 300) return _settle(velocity < 0);
    _settle(_open.value > .5);
  }

  void _act() {
    _settle(false);
    widget.onAction();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    return Semantics(
      customSemanticsActions: {
        CustomSemanticsAction(label: widget.label): _act,
      },
      child: GestureDetector(
        onHorizontalDragUpdate: _drag,
        onHorizontalDragEnd: _release,
        child: Stack(
          children: [
            PositionedDirectional(
              top: 0,
              bottom: 0,
              end: 0,
              width: GnSwipeAction.actionWidth,
              child: ExcludeSemantics(
                child: GnTappable(
                  onTap: _act,
                  child: ColoredBox(
                    color: c.danger,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 2,
                      children: [
                        GnIcon(widget.icon, size: 20, color: c.onAccent),
                        Text(
                          widget.label,
                          style: GnType.label.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: c.onAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            AnimatedBuilder(
              animation: _open,
              builder: (context, row) => Transform.translate(
                offset: Offset(
                  -_side * GnSwipeAction.actionWidth * _open.value,
                  0,
                ),
                child: Stack(
                  children: [
                    row!,
                    // While open, a tap on the row only closes it.
                    if (_open.value > 0)
                      Positioned.fill(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _settle(false),
                        ),
                      ),
                  ],
                ),
              ),
              child: ColoredBox(
                color: c.surface,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: GnListCard.inset,
                  ),
                  child: widget.child,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
