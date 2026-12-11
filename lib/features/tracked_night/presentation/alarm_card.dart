import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/gn_tappable.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_plan.dart';
import '../../alarm/domain/alarm_settings.dart';

/// A clock time of [minutes] after midnight, as the phone shows it.
String formatWake(BuildContext context, int minutes) => gnFormatTime(
  TimeOfDay(hour: minutes ~/ 60 % 24, minute: minutes % 60),
  use24h: gnUse24h(context),
);

/// When smart wake may start: [wake] less [window], on the clock.
int smartFrom(int wake, Duration window) =>
    (wake - window.inMinutes) % Duration.minutesPerDay;

/// Night setup's alarm (Studio › Night setup): "Wake up by" and the time,
/// which opens a wheel sheet; the switch that turns it off for tonight
/// and keeps the time; the window chips and the window's line, or why the
/// time cannot ring when it is [tooLate]; with [notificationsOff], a quiet
/// line with Turn on at its bottom (Studio › A9 A). The wheel settles where
/// [settleWake] says.
class AlarmCard extends StatelessWidget {
  const AlarmCard({
    super.key,
    required this.alarm,
    required this.tooLate,
    required this.notificationsOff,
    required this.onTurnOnNotifications,
    required this.onOn,
    required this.onWake,
    required this.settleWake,
    required this.onWindow,
  });

  final AlarmPlan alarm;
  final bool tooLate;
  final bool notificationsOff;

  /// Null while the night is starting.
  final VoidCallback? onTurnOnNotifications;
  final ValueChanged<bool> onOn;

  /// Minutes after midnight.
  final ValueChanged<int> onWake;

  /// The wake the wheel settles on for a picked one, on the wheel's
  /// [GnTimeWheel.minuteStep]-minute clock; both in minutes after midnight.
  final int Function(int wake, int step) settleWake;

  /// Null is Off.
  final ValueChanged<Duration?> onWindow;

  @override
  Widget build(BuildContext context) {
    final c = context.gn;
    final l10n = context.l10n;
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
                      l10n.trackedNightWakeUpBy,
                      style: GnType.bodySm.copyWith(
                        fontWeight: FontWeight.w800,
                        color: c.inkMuted,
                      ),
                    ),
                    if (alarm.on)
                      GnTappable(
                        semanticLabel: l10n.trackedNightWakeUpByTime(wake),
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
                            l10n.trackedNightAlarmOff,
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
                semanticLabel: l10n.trackedNightAlarmTonight,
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
                      option == null
                          ? l10n.trackedNightWindowOff
                          : gnFormatDuration(option),
                      selected: option == window,
                      onTap: () => onWindow(option),
                      wide: true,
                    ),
                  ),
              ],
            ),
            if (tooLate)
              Text(
                l10n.trackedNightAlarmTooLate(longestNight.inHours),
                style: GnType.bodySm.copyWith(color: c.ink),
              )
            else if (window != null)
              Text(
                l10n.trackedNightSmartWindow(
                  formatWake(context, smartFrom(alarm.wake, window)),
                  wake,
                ),
                style: GnType.bodySm.copyWith(color: c.ink),
              ),
            if (notificationsOff)
              GnNotificationsOffLine(
                message: l10n.trackedNightAlarmNotificationsOff,
                onTurnOn: onTurnOnNotifications,
              ),
          ] else
            Text(
              l10n.trackedNightNoAlarmTonight,
              style: GnType.bodySm.copyWith(color: c.inkMuted),
            ),
        ],
      ),
    );
  }

  Future<void> _pickWake(BuildContext context) async {
    TimeOfDay settled(int wake) {
      final minutes = settleWake(wake, GnTimeWheel.minuteStep);
      return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
    }

    var picked = settled(alarm.wake);
    final wake = await presentGnSheet<int>(
      context,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setState) => GnBottomSheet(
          title: context.l10n.trackedNightWakeUpBy,
          message: context.l10n.trackedNightWakeSheetMessage,
          onClose: () => Navigator.pop(sheetContext),
          actionLabel: context.l10n.trackedNightSave,
          onAction: () =>
              Navigator.pop(sheetContext, picked.hour * 60 + picked.minute),
          child: GnTimeWheel(
            value: picked,
            onChanged: (time) =>
                setState(() => picked = settled(time.hour * 60 + time.minute)),
          ),
        ),
      ),
    );
    if (wake != null) onWake(wake);
  }
}
