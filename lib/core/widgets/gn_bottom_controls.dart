import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// Wraps the controls at a page's bottom, so that a snackbar stands above
/// them instead of over them. They count while on screen: not in a hidden
/// tab, not scrolled away. `BottomActions` and `AskPanel` have it.
class GnBottomControls extends StatefulWidget {
  const GnBottomControls({super.key, required this.child});

  final Widget child;

  @override
  State<GnBottomControls> createState() => _GnBottomControlsState();
}

class _GnBottomControlsState extends State<GnBottomControls> {
  _PageControls? _page;
  ScrollPosition? _scroll;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final scaffold = Scaffold.maybeOf(context);
    _page?._shown.remove(this);
    _page = scaffold == null ? null : _PageControls.of(scaffold);
    if (TickerMode.valuesOf(context).enabled) _page?._shown.add(this);
    _moved();
    final scroll = Scrollable.maybeOf(context)?.position;
    if (scroll != _scroll) {
      _scroll?.removeListener(_moved);
      _scroll = scroll?..addListener(_moved);
    }
  }

  @override
  void dispose() {
    _scroll?.removeListener(_moved);
    _page?._shown.remove(this);
    _moved();
    super.dispose();
  }

  void _moved() => _page?.moved();

  @override
  Widget build(BuildContext context) =>
      _OnLayout(onLayout: _moved, child: widget.child);
}

/// The [GnBottomControls] of one [Scaffold]; tells its listeners, after the
/// frame, that they may have moved.
class _PageControls extends ChangeNotifier {
  static final _pages = Expando<_PageControls>();

  static _PageControls of(ScaffoldState scaffold) =>
      _pages[scaffold] ??= _PageControls();

  final _shown = <_GnBottomControlsState>{};
  bool _telling = false;

  void moved() {
    if (_telling || !hasListeners) return;
    _telling = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _telling = false;
      notifyListeners();
    });
  }

  /// How far down [page] the highest of them starts; infinite without any.
  double topIn(RenderBox page) => _shown
      .map((controls) => controls.context.findRenderObject()! as RenderBox)
      .where((box) => box.hasSize && !box.size.isEmpty)
      .map((box) => box.localToGlobal(Offset.zero, ancestor: page).dy)
      .fold(double.infinity, math.min);
}

/// Holds [child], a snackbar in its [Scaffold]'s place for it, above the
/// page's [GnBottomControls], where there are any, and under the status
/// bar.
class AboveBottomControls extends StatefulWidget {
  const AboveBottomControls({super.key, required this.child});

  final Widget child;

  @override
  State<AboveBottomControls> createState() => _AboveBottomControlsState();
}

class _AboveBottomControlsState extends State<AboveBottomControls> {
  final _child = GlobalKey();
  late final ScaffoldState _scaffold = Scaffold.of(context);
  late final _PageControls _page = _PageControls.of(_scaffold);
  double? _lift;
  // It comes in at its place, and moves only when the controls do.
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _page.addListener(_measure);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The keyboard or the screen's size may move either.
    MediaQuery.viewInsetsOf(context);
    MediaQuery.sizeOf(context);
    _page.moved();
  }

  @override
  void dispose() {
    _page.removeListener(_measure);
    super.dispose();
  }

  void _measure() {
    if (!mounted) return;
    final page = _scaffold.context.findRenderObject()! as RenderBox;
    final place = context.findRenderObject()! as RenderBox;
    final bottom = place
        .localToGlobal(Offset(0, place.size.height), ancestor: page)
        .dy;
    final room =
        bottom -
        MediaQuery.viewPaddingOf(_scaffold.context).top -
        _child.currentContext!.size!.height;
    final lift = math.max(0.0, math.min(bottom - _page.topIn(page), room));
    if (lift == _lift) return;
    setState(() {
      _duration = _lift == null ? Duration.zero : GnMotion.quick;
      _lift = lift;
    });
  }

  @override
  Widget build(BuildContext context) => AnimatedPadding(
    duration: _duration,
    padding: EdgeInsets.only(bottom: _lift ?? 0),
    child: KeyedSubtree(key: _child, child: widget.child),
  );
}

/// Calls [onLayout] whenever [child] is laid out.
class _OnLayout extends SingleChildRenderObjectWidget {
  const _OnLayout({required this.onLayout, required super.child});

  final VoidCallback onLayout;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderOnLayout(onLayout);

  @override
  void updateRenderObject(BuildContext context, _RenderOnLayout renderObject) =>
      renderObject.onLayout = onLayout;
}

class _RenderOnLayout extends RenderProxyBox {
  _RenderOnLayout(this.onLayout);

  VoidCallback onLayout;

  @override
  void performLayout() {
    super.performLayout();
    onLayout();
  }
}
