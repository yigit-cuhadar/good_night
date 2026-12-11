import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'gn_wheel.dart';

/// The time wheel's look for a length: hours and minutes (steps of five) with
/// their units after each column, held within [min] and [max]. The hours
/// wheel stops at its ends instead of looping, since the bounds are real.
class GnDurationWheel extends StatelessWidget {
  const GnDurationWheel({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = Duration.zero,
    this.max = const Duration(hours: 23, minutes: 55),
  }) : assert(min <= max);

  final Duration value;
  final ValueChanged<Duration> onChanged;
  final Duration min;
  final Duration max;

  static const _minuteStep = 5;
  static const _perHour = 60 ~/ _minuteStep;

  /// [minutes] held within [min] and [max].
  static Duration clamp(Duration min, Duration max, int minutes) =>
      Duration(minutes: minutes.clamp(min.inMinutes, max.inMinutes));

  @override
  Widget build(BuildContext context) {
    final firstHour = min.inHours;
    final steps = (clamp(min, max, value.inMinutes).inMinutes / _minuteStep)
        .round();
    final hour = steps ~/ _perHour;
    final minuteIndex = steps % _perHour;

    void change(int hours, int minuteIdx) {
      final next = clamp(min, max, hours * 60 + minuteIdx * _minuteStep);
      if (next != value) onChanged(next);
    }

    return GnWheelFrame(
      children: [
        GnWheelColumn(
          semanticLabel: context.l10n.coreHours,
          count: max.inHours - firstHour + 1,
          loop: false,
          labelOf: (i) => (firstHour + i).toString(),
          selected: hour - firstHour,
          onSelected: (i) => change(firstHour + i, minuteIndex),
        ),
        GnWheelText(context.l10n.coreHoursUnit, unit: true),
        GnWheelColumn(
          semanticLabel: context.l10n.coreMinutes,
          count: _perHour,
          labelOf: (i) => (i * _minuteStep).toString().padLeft(2, '0'),
          selected: minuteIndex,
          onSelected: (i) => change(hour, i),
        ),
        GnWheelText(context.l10n.coreMinutesUnit, unit: true),
      ],
    );
  }
}
