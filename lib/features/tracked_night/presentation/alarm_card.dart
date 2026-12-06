import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';

/// A clock time of [minutes] after midnight, as the phone shows it.
String formatWake(BuildContext context, int minutes) => gnFormatTime(
  TimeOfDay(hour: minutes ~/ 60 % 24, minute: minutes % 60),
  use24h: gnUse24h(context),
);

/// [time], or when the alarm would ring after the night started [now]
/// ends itself ([ringsInNight]), the latest time on the wheel that rings.
TimeOfDay _inReach(TimeOfDay time, DateTime now) {
  final plan = AlarmPlan(wake: time.hour * 60 + time.minute);
  if (ringsInNight(plan.at(now), now)) return time;
  final latest = now.add(longestNight);
  return TimeOfDay(
    hour: latest.hour,
    minute: latest.minute - latest.minute % GnTimeWheel.minuteStep,
  );
}

/// When smart wake may start: [wake] less [window], on the clock.
int smartFrom(int wake, Duration window) =>
    (wake - window.inMinutes) % Duration.minutesPerDay;

/// Night setup's alarm (Studio › Night setup): "Wake up by" and the time,
/// which opens a wheel sheet; the switch that turns it off for tonight
/// and keeps the time; the window chips and the window's line, or why the
/// time cannot ring when it is [tooLate]. The wheel settles back to the
/// latest time that rings.
class AlarmCard extends StatelessWidget {
  const AlarmCard({
    super.key,
    required this.alarm,
    required this.tooLate,
    required this.onOn,
    required this.onWake,
    required this.onWindow,
  });

  final AlarmPlan alarm;
  final bool tooLate;
  final ValueChanged<bool> onOn;

  /// Minutes after midnight.
  final ValueChanged<int> onWake;

  /// Null is Off.
  final ValueChanged<Duration?> onWindow;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final window = alarm.window;
    final wake = formatWake(context, alarm.wake);
    return GnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      'Wake up by',
                      style: GnType.bodySm.copyWith(
                        fontWeight: FontWeight.w800,
                        color: c.inkMuted,
                      ),
                    ),
                    if (alarm.on)
                      GnTappable(
                        semanticLabel: 'Wake up by $wake',
                        onTap: () => _pickWake(context),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 8,
                          children: [
                            GnIcon(GnIcons.alarm, size: 22, color: c.accent),
                            Text(
                              wake,
                              style: GnType.time.copyWith(color: c.ink),
                            ),
                            GnIcon(
                              GnIcons.chevron,
                              size: 18,
                              color: c.inkSubtle,
                            ),
                          ],
                        ),
                      )
                    else
                      Row(
                        spacing: 8,
                        children: [
                          GnIcon(
                            GnIcons.alarmOff,
                            size: 22,
                            color: c.inkSubtle,
                          ),
                          Text(
                            'Off',
                            style: GnType.time.copyWith(color: c.inkSubtle),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              GnSwitch(
                value: alarm.on,
                onChanged: onOn,
                semanticLabel: 'Alarm tonight',
              ),
            ],
          ),
          if (alarm.on) ...[
            Row(
              spacing: 6,
              children: [
                for (final option in [null, ...AlarmSettings.windows])
                  Expanded(
                    child: GnChip.tag(
                      option == null ? 'Off' : '${option.inMinutes} min',
                      selected: option == window,
                      onTap: () => onWindow(option),
                      wide: true,
                    ),
                  ),
              ],
            ),
            if (tooLate)
              Text(
                'Can ring at most ${longestNight.inHours} hours after you '
                'start.',
                style: GnType.bodySm.copyWith(color: c.ink),
              )
            else if (window != null)
              Text(
                'Between ${formatWake(context, smartFrom(alarm.wake, window))} '
                'and $wake, at your lightest moment.',
                style: GnType.bodySm.copyWith(color: c.ink),
              ),
          ] else
            Text(
              'No alarm tonight. End the night yourself in the morning.',
              style: GnType.bodySm.copyWith(color: c.inkMuted),
            ),
        ],
      ),
    );
  }

  Future<void> _pickWake(BuildContext context) async {
    var picked = _inReach(
      TimeOfDay(hour: alarm.wake ~/ 60, minute: alarm.wake % 60),
      DateTime.now(),
    );
    final wake = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: 'Wake up by',
          message: 'Smart wake may ring earlier, never later.',
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: 'Save',
          onAction: () =>
              Navigator.pop(sheetContext, picked.hour * 60 + picked.minute),
          child: GnTimeWheel(
            value: picked,
            onChanged: (time) =>
                setState(() => picked = _inReach(time, DateTime.now())),
          ),
        ),
      ),
    );
    if (wake != null) onWake(wake);
  }
}
