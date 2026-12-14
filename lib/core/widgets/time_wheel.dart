import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'gn_time_format.dart';
import 'gn_wheel.dart';

/// An hours wheel and a minutes wheel in steps of five, on the 24-hour or the
/// 12-hour clock by the phone's setting (12-hour adds AM/PM). Wheels loop.
class GnTimeWheel extends StatelessWidget {
  const GnTimeWheel({super.key, required this.value, required this.onChanged});

  final TimeOfDay value;
  final ValueChanged<TimeOfDay> onChanged;

  static const minuteStep = 5;
  static const _minuteCount = 60 ~/ minuteStep;

  @override
  Widget build(BuildContext context) {
    final use24h = gnUse24h(context);
    // Floored, so the hour shown never needs a carry.
    final minuteIndex = value.minute ~/ minuteStep;
    final pm = value.period == DayPeriod.pm;

    TimeOfDay time({int? hour, int? minuteIdx, bool? afternoon}) {
      final minute = (minuteIdx ?? minuteIndex) * minuteStep;
      if (use24h) {
        return TimeOfDay(hour: hour ?? value.hour, minute: minute);
      }
      final hourOfPeriod = hour ?? value.hourOfPeriod;
      return TimeOfDay(
        hour: hourOfPeriod + ((afternoon ?? pm) ? 12 : 0),
        minute: minute,
      );
    }

    final hours = GnWheelColumn(
      semanticLabel: context.l10n.coreHours,
      count: use24h ? 24 : 12,
      // The 12-hour wheel reads 12, 1 … 11 like a clock face.
      labelOf: (i) =>
          use24h ? i.toString().padLeft(2, '0') : (i == 0 ? 12 : i).toString(),
      selected: use24h ? value.hour : value.hourOfPeriod,
      onSelected: (i) => onChanged(time(hour: i)),
    );
    final minutes = GnWheelColumn(
      semanticLabel: context.l10n.coreMinutes,
      count: _minuteCount,
      labelOf: (i) => (i * minuteStep).toString().padLeft(2, '0'),
      selected: minuteIndex,
      onSelected: (i) => onChanged(time(minuteIdx: i)),
    );
    // Hours before minutes left to right in every language, as a time is
    // written; AM/PM stays at the end.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return GnWheelFrame(
      children: [
        rtl ? minutes : hours,
        const GnWheelText(':'),
        rtl ? hours : minutes,
        if (!use24h)
          GnWheelColumn(
            semanticLabel: context.l10n.coreAmPm,
            count: 2,
            loop: false,
            labelOf: (i) => gnDayPeriod(pm: i == 1),
            selected: pm ? 1 : 0,
            onSelected: (i) => onChanged(time(afternoon: i == 1)),
          ),
      ],
    );
  }
}
