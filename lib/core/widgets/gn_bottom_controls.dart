import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// Wraps the controls at a page's bottom, so that a snackbar stands above
/// them instead of over them. They count while on screen: not in a hidden
/// tab, not scrolled away. `BottomActions` and `AskPanel` have it.
class GnBottomControls extends StatefulWidget {
  const GnBottomControls({super.key, required this.child});

  final Widget child;

  /// Those of each [Scaffold], but for a hidden tab's.
  static final _shown = Expando<Set<State>>();

  /// How far down [scaffold] the highest of them starts; infinite without
  /// any.
  static double _topIn(ScaffoldState scaffold) {
    final page = scaffold.context.findRenderObject();
    return (_shown[scaffold] ?? const <State>{})
        .map((controls) => controls.context.findRenderObject()! as RenderBox)
        .where((box) => box.hasSize && !box.size.isEmpty)
        .map((box) => box.localToGlobal(Offset.zero, ancestor: page).dy)
        .fold(double.infinity, math.min);
  }

  @override
  State<GnBottomControls> createState() => _GnBottomControlsState();
}

class _GnBottomControlsState extends State<GnBottomControls> {
  Set<State>? _page;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _page?.remove(this);
    final scaffold = Scaffold.maybeOf(context);
    _page = scaffold == null ? null : GnBottomControls._shown[scaffold] ??= {};
    if (TickerMode.valuesOf(context).enabled) _page?.add(this);
  }

  @override
  void dispose() {
    _page?.remove(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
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
  double? _lift;
  // It comes in at its place, and moves only when the controls do.
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_follow);
  }

  /// Measures after every frame while it shows, as whatever moves the
  /// controls draws one; it asks for none itself.
  void _follow(Duration _) {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback(_follow);
    final place = context.findRenderObject()! as RenderBox;
    final bottom = place
        .localToGlobal(
          Offset(0, place.size.height),
          ancestor: _scaffold.context.findRenderObject(),
        )
        .dy;
    final room =
        bottom -
        MediaQuery.viewPaddingOf(_scaffold.context).top -
        _child.currentContext!.size!.height;
    final lift = math.max(
      0.0,
      math.min(bottom - GnBottomControls._topIn(_scaffold), room),
    );
    // Rounding alone would start the slide again at every frame.
    if (_lift case final last? when (lift - last).abs() < .5) return;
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
