import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_wheel.dart';

/// The time wheel's look with one column (GoodNight Studio › NumberWheel):
/// whole numbers from [min] to [max] with their [unit] beside the band.
/// When it first builds the column scrolls into place, from 40 px up and
/// faint.
class GnNumberWheel extends StatefulWidget {
  const GnNumberWheel({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
    required this.onChanged,
  }) : assert(min <= value && value <= max);

  final int value;
  final int min;
  final int max;
  final String unit;
  final ValueChanged<int> onChanged;

  @override
  State<GnNumberWheel> createState() => _GnNumberWheelState();
}

class _GnNumberWheelState extends State<GnNumberWheel>
    with SingleTickerProviderStateMixin {
  late final _arrive = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1080),
  )..forward();
  late final _eased = _arrive.drive(CurveTween(curve: Curves.easeOut));

  @override
  void dispose() {
    _arrive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ClipRect(
    child: GnWheelFrame(
      children: [
        AnimatedBuilder(
          animation: _eased,
          builder: (context, column) => Transform.translate(
            offset: Offset(0, -40 * (1 - _eased.value)),
            child: Opacity(opacity: .3 + .7 * _eased.value, child: column),
          ),
          child: GnWheelColumn(
            semanticLabel: widget.unit,
            count: widget.max - widget.min + 1,
            loop: false,
            labelOf: (i) => '${widget.min + i}',
            selected: widget.value - widget.min,
            onSelected: (i) => widget.onChanged(widget.min + i),
          ),
        ),
        // Drags on it go to the frame under it.
        IgnorePointer(
          child: ExcludeSemantics(
            child: Text(widget.unit, style: gnWheelUnitStyle(context.gn)),
          ),
        ),
      ],
    ),
  );
}
