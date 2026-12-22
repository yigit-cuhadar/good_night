import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart' show Drag;
import 'package:material_ui/material_ui.dart';

import '../../features/haptics/domain/haptic_moments.dart';
import '../../features/haptics/presentation/haptics.dart';
import '../design/design.dart';

/// Height of a wheel, and of one row on it.
const double gnWheelHeight = 200;
const double gnWheelRow = 40;

/// A wheel whose columns make up one [value], in a [GnWheelFrame]. Two
/// columns can turn at once and pick a row in the same frame, so a pick
/// changes the value as it is by then, not as it was last built. While a
/// column turns, a rebuild with an older [value] moves nothing; once all
/// rest, the wheel shows [value].
class GnWheel<T> extends StatefulWidget {
  const GnWheel({
    super.key,
    required this.value,
    required this.onChanged,
    required this.columns,
  });

  final T value;
  final ValueChanged<T> onChanged;

  /// The frame's children for a value. A column's pick calls `change` with
  /// what it makes of the value now.
  final List<Widget> Function(T value, void Function(T Function(T now)) change)
  columns;

  @override
  State<GnWheel<T>> createState() => _GnWheelState<T>();
}

class _GnWheelState<T> extends State<GnWheel<T>> {
  final _frame = GlobalKey<_GnWheelFrameState>();
  late T _value = widget.value;

  bool get _turning =>
      _frame.currentState?._columns.any((column) => column._scrolling) ?? false;

  @override
  void didUpdateWidget(GnWheel<T> old) {
    super.didUpdateWidget(old);
    if (!_turning) _value = widget.value;
  }

  void _change(T Function(T now) next) {
    setState(() => _value = next(_value));
    widget.onChanged(_value);
  }

  bool _onEnd(ScrollEndNotification _) {
    _afterFrame(() {
      if (!mounted || _turning || _value == widget.value) return;
      setState(() => _value = widget.value);
    });
    return false;
  }

  @override
  Widget build(BuildContext context) =>
      NotificationListener<ScrollEndNotification>(
        onNotification: _onEnd,
        child: GnWheelFrame(
          key: _frame,
          children: widget.columns(_value, _change),
        ),
      );
}

/// Runs [then] after a frame, one asked for here: a finger lifted right on a
/// row ends its scroll without any.
void _afterFrame(VoidCallback then) => WidgetsBinding.instance
  ..addPostFrameCallback((_) => then())
  ..ensureVisualUpdate();

/// The look shared by the time and duration wheels: columns centred on a
/// sunken band that marks the chosen row. A vertical drag anywhere on it
/// turns the column nearest the finger, never the page around it.
class GnWheelFrame extends StatefulWidget {
  const GnWheelFrame({super.key, required this.children});

  /// Columns, [GnWheelColumn]s and [GnWheelText] separators.
  final List<Widget> children;

  @override
  State<GnWheelFrame> createState() => _GnWheelFrameState();
}

class _GnWheelFrameState extends State<GnWheelFrame> {
  final _columns = <_GnWheelColumnState>{};
  Drag? _drag;

  /// A drag beside the columns moves the nearest one.
  void _start(DragStartDetails details) {
    final x = details.globalPosition.dx;
    _GnWheelColumnState? nearest;
    var distance = double.infinity;
    for (final column in _columns) {
      final d = (column._centreX - x).abs();
      if (d < distance) (nearest, distance) = (column, d);
    }
    _drag = nearest?._dragFrom(details, () => _drag = null);
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return SizedBox(
      height: gnWheelHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 78,
            height: 44,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: gn.surfaceSunken,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          // Under the columns, so it gets only the drags beside them.
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onVerticalDragStart: _start,
              onVerticalDragUpdate: (details) => _drag?.update(details),
              onVerticalDragEnd: (details) => _drag?.end(details),
              onVerticalDragCancel: () => _drag?.cancel(),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 6,
            children: widget.children,
          ),
        ],
      ),
    );
  }
}

/// A colon or a unit between and after columns, centred on the band.
class GnWheelText extends StatelessWidget {
  const GnWheelText(this.text, {super.key, this.unit = false});

  final String text;

  /// A unit ("h", "min") instead of the colon.
  final bool unit;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    // Drags on it go to the frame under it.
    return IgnorePointer(
      child: ExcludeSemantics(
        child: SizedBox(
          width: unit ? 34 : null,
          child: Text(
            text,
            style: unit
                ? gnWheelUnitStyle(gn)
                : GnType.heading.copyWith(fontSize: 28, color: gn.ink),
          ),
        ),
      ),
    );
  }
}

/// A unit beside a column.
TextStyle gnWheelUnitStyle(GnColors gn) => GnType.label.copyWith(
  fontSize: 15,
  fontWeight: FontWeight.w800,
  color: gn.inkMuted,
);

/// How visible a row is at [distance] rows from the chosen one.
double gnWheelOpacity(double distance) {
  const stops = [1.0, .7, .35, .2];
  final d = distance.abs();
  if (d >= stops.length - 1) return stops.last;
  final i = d.floor();
  return stops[i] + (stops[i + 1] - stops[i]) * (d - i);
}

/// One scrolling column of [count] rows: the chosen row is large and ink, the
/// others fade by distance, and each row picked ticks ([SelectionTick]; needs
/// a [HapticsScope] above). [selected] is the truth: when it changes and the
/// user is not scrolling, the column moves to it. So a parent takes every row
/// picked and judges the whole value beside the wheel (`GnLimitLine`):
/// clamped, the wheel would turn back before the other columns are set.
class GnWheelColumn extends StatefulWidget {
  const GnWheelColumn({
    super.key,
    required this.count,
    required this.labelOf,
    required this.selected,
    required this.onSelected,
    this.loop = true,
    this.semanticLabel,
    this.width = 64,
  });

  final int count;
  final String Function(int index) labelOf;
  final int selected;
  final ValueChanged<int> onSelected;

  /// Scrolls past the last row to the first.
  final bool loop;
  final String? semanticLabel;

  /// Wide enough for the longest label.
  final double width;

  @override
  State<GnWheelColumn> createState() => _GnWheelColumnState();
}

class _GnWheelColumnState extends State<GnWheelColumn> {
  late final FixedExtentScrollController _controller =
      FixedExtentScrollController(initialItem: widget.selected);
  bool _scrolling = false;
  bool _moving = false;

  /// The row last picked, which [GnWheelColumn.selected] follows in the
  /// next build.
  late int _picked = widget.selected;
  _GnWheelFrameState? _frame;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _frame?._columns.remove(this);
    _frame = context.findAncestorStateOfType<_GnWheelFrameState>()
      ?.._columns.add(this);
  }

  @override
  void dispose() {
    _frame?._columns.remove(this);
    _controller.dispose();
    super.dispose();
  }

  /// The column's middle across the screen.
  double get _centreX {
    final box = context.findRenderObject()! as RenderBox;
    return box.localToGlobal(box.size.center(Offset.zero)).dx;
  }

  /// Turns the column with a drag that began beside it on the frame.
  Drag? _dragFrom(DragStartDetails details, VoidCallback onGone) =>
      _controller.hasClients
      ? _controller.position.drag(details, onGone)
      : null;

  @override
  void didUpdateWidget(GnWheelColumn old) {
    super.didUpdateWidget(old);
    _picked = widget.selected;
    if (!_scrolling) _sync();
  }

  int _indexOf(int item) =>
      widget.loop ? item % widget.count : item.clamp(0, widget.count - 1);

  void _sync() {
    if (!_controller.hasClients || _moving) return;
    _picked = widget.selected;
    final current = _controller.selectedItem;
    if (_indexOf(current) == widget.selected) return;
    var diff = widget.selected - _indexOf(current);
    if (widget.loop) {
      diff %= widget.count;
      if (diff > widget.count / 2) diff -= widget.count;
    }
    _moving = true;
    _controller
        .animateToItem(
          current + diff,
          duration: GnMotion.quick,
          curve: Curves.easeOut,
        )
        .whenComplete(() => _moving = false);
  }

  void _changed(int item) {
    if (_moving) return;
    final index = _indexOf(item);
    if (index == _picked) return;
    _picked = index;
    unawaited(HapticsScope.of(context).play(const SelectionTick()));
    widget.onSelected(index);
  }

  bool _onScroll(ScrollNotification n) {
    if (n is ScrollStartNotification) {
      _scrolling = true;
    } else if (n is ScrollEndNotification) {
      _scrolling = false;
      _afterFrame(() {
        if (mounted) _sync();
      });
    }
    return false;
  }

  void _step(int by) {
    final to = _controller.selectedItem + by;
    _controller.animateToItem(
      to,
      duration: GnMotion.quick,
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel,
      value: widget.labelOf(widget.selected),
      increasedValue: widget.labelOf(_indexOf(widget.selected + 1)),
      decreasedValue: widget.labelOf(_indexOf(widget.selected - 1)),
      onIncrease: () => _step(1),
      onDecrease: () => _step(-1),
      child: ExcludeSemantics(
        child: SizedBox(
          width: widget.width,
          height: gnWheelHeight,
          child: NotificationListener<ScrollNotification>(
            onNotification: _onScroll,
            child: ListWheelScrollView.useDelegate(
              controller: _controller,
              itemExtent: gnWheelRow,
              diameterRatio: 100,
              perspective: .0001,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: _changed,
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: widget.loop ? null : widget.count,
                builder: (context, item) => _WheelRow(
                  controller: _controller,
                  item: item,
                  label: widget.labelOf(_indexOf(item)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WheelRow extends StatelessWidget {
  const _WheelRow({
    required this.controller,
    required this.item,
    required this.label,
  });

  final FixedExtentScrollController controller;
  final int item;
  final String label;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final position = controller.hasClients
            ? controller.offset / gnWheelRow
            : controller.initialItem.toDouble();
        final double distance = (item - position).abs().toDouble();
        final double near = 1 - math.min(distance, 1.0);
        return Opacity(
          opacity: gnWheelOpacity(distance),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              style: GnType.title.copyWith(
                fontSize: 22 + 6 * near,
                fontWeight: distance < .5 ? FontWeight.w800 : FontWeight.w700,
                color: Color.lerp(gn.inkMuted, gn.ink, near),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        );
      },
    );
  }
}
