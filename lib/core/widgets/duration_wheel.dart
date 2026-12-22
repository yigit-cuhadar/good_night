import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'gn_wheel.dart';

/// The time wheel's look for a length: hours and minutes (steps of five) with
/// their units after each column. The hours wheel stops at those of [min] and
/// [max] instead of looping, since the bounds are real; the minutes turn
/// freely, so the value can pass a bound within its hour and the caller
/// judges it (`GnLimitLine`).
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

  @override
  Widget build(BuildContext context) {
    final firstHour = min.inHours;
    return GnWheel<Duration>(
      value: value,
      onChanged: onChanged,
      columns: (value, change) {
        final (hour, minuteIndex) = _rows(value);
        return [
          GnWheelColumn(
            semanticLabel: context.l10n.coreHours,
            count: max.inHours - firstHour + 1,
            loop: false,
            labelOf: (i) => (firstHour + i).toString(),
            selected: hour - firstHour,
            onSelected: (i) =>
                change((now) => _length(firstHour + i, _rows(now).$2)),
          ),
          GnWheelText(context.l10n.coreHoursUnit, unit: true),
          GnWheelColumn(
            semanticLabel: context.l10n.coreMinutes,
            count: _perHour,
            labelOf: (i) => (i * _minuteStep).toString().padLeft(2, '0'),
            selected: minuteIndex,
            onSelected: (i) => change((now) => _length(_rows(now).$1, i)),
          ),
          GnWheelText(context.l10n.coreMinutesUnit, unit: true),
        ];
      },
    );
  }

  /// The hour and the minutes' row that show [length].
  static (int, int) _rows(Duration length) {
    final steps = (length.inMinutes / _minuteStep).round();
    return (steps ~/ _perHour, steps % _perHour);
  }

  static Duration _length(int hours, int minuteIndex) =>
      Duration(hours: hours, minutes: minuteIndex * _minuteStep);
}
