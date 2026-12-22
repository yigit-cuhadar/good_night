import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Shows [child] only its own keyboard: it makes room while one of its text
/// fields has the focus. The keyboard of a sheet or dialog over it, on the
/// way up, down or as that one closes, leaves it as it is.
///
/// Every page has one from [GnPageTransitionsTheme], every sheet and dialog
/// from `presentGnSheet` and `presentGnDialog`.
class OwnKeyboard extends StatefulWidget {
  const OwnKeyboard({super.key, required this.child});

  final Widget child;

  @override
  State<OwnKeyboard> createState() => _OwnKeyboardState();
}

class _OwnKeyboardState extends State<OwnKeyboard> {
  /// Whether a text field of the child has the focus.
  bool _typing = false;

  /// The room the child makes.
  double _inset = double.infinity;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_focusMoved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_focusMoved);
    super.dispose();
  }

  void _focusMoved() {
    final typing = _holdsFocusedField();
    if (typing == _typing) return;
    _typing = typing;
    setState(_follow);
  }

  bool _holdsFocusedField() {
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused == null ||
        !focused.mounted ||
        focused.findAncestorWidgetOfExactType<EditableText>() == null) {
      return false;
    }
    var holds = false;
    focused.visitAncestorElements((element) {
      holds = element == context;
      return !holds;
    });
    return holds;
  }

  /// Another's keyboard may take the room back, never ask for more.
  void _follow() {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    _inset = _typing ? keyboard : math.min(_inset, keyboard);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: _inset == media.viewInsets.bottom
          ? media
          : media.copyWith(
              viewInsets: media.viewInsets.copyWith(bottom: _inset),
              // The home indicator's room, which the keyboard had covered.
              padding: media.padding.copyWith(
                bottom: math.max(0, media.viewPadding.bottom - _inset),
              ),
            ),
      child: widget.child,
    );
  }
}

/// The platforms' own page transitions, each page in an [OwnKeyboard]: the
/// one place every page passes.
class GnPageTransitionsTheme extends PageTransitionsTheme {
  const GnPageTransitionsTheme();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => super.buildTransitions(
    route,
    context,
    animation,
    secondaryAnimation,
    OwnKeyboard(child: child),
  );
}
