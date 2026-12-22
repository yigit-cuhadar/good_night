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
    // Hours before minutes left to right in every language, as a time is
    // written; AM/PM stays at the end.
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return GnWheel<TimeOfDay>(
      value: value,
      onChanged: onChanged,
      columns: (value, change) {
        final hours = GnWheelColumn(
          semanticLabel: context.l10n.coreHours,
          count: use24h ? 24 : 12,
          // The 12-hour wheel reads 12, 1 … 11 like a clock face.
          labelOf: (i) => use24h
              ? i.toString().padLeft(2, '0')
              : (i == 0 ? 12 : i).toString(),
          // Not hourOfPeriod, which is 12 at midnight and noon.
          selected: use24h ? value.hour : value.hour % 12,
          onSelected: (i) => change(
            (now) => _onStep(
              now,
              hour: use24h ? i : i + (now.period == DayPeriod.pm ? 12 : 0),
            ),
          ),
        );
        final minutes = GnWheelColumn(
          semanticLabel: context.l10n.coreMinutes,
          count: _minuteCount,
          labelOf: (i) => (i * minuteStep).toString().padLeft(2, '0'),
          selected: value.minute ~/ minuteStep,
          onSelected: (i) =>
              change((now) => now.replacing(minute: i * minuteStep)),
        );
        return [
          rtl ? minutes : hours,
          const GnWheelText(':'),
          rtl ? hours : minutes,
          if (!use24h)
            GnWheelColumn(
              semanticLabel: context.l10n.coreAmPm,
              count: 2,
              loop: false,
              labelOf: (i) => gnDayPeriod(pm: i == 1),
              selected: value.period == DayPeriod.pm ? 1 : 0,
              onSelected: (i) =>
                  change((now) => _onStep(now, hour: now.hour % 12 + i * 12)),
            ),
        ];
      },
    );
  }

  /// [now] at [hour], its minute floored to the one shown, so the hour never
  /// needs a carry.
  static TimeOfDay _onStep(TimeOfDay now, {required int hour}) =>
      TimeOfDay(hour: hour, minute: now.minute - now.minute % minuteStep);
}
