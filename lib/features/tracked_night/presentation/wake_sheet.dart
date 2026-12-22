import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/widgets.dart';
import '../../alarm/domain/alarm_plan.dart';

/// Night setup's "Wake up by" sheet: a time wheel from [wake], saved with
/// Save. Gives the picked wake, or null when closed; both in minutes after
/// midnight. The wheel turns freely; while the time on it does not ring
/// tonight ([rings]) a line names the latest that does ([latestWake] on the
/// wheel's clock, for its step in minutes) and Save is off.
Future<int?> pickNightWake(
  BuildContext context, {
  required int wake,
  required bool Function(int wake) rings,
  required int Function(int step) latestWake,
}) => presentGnSheet<int>(
  context,
  builder: (_) => _WakeSheet(wake: wake, rings: rings, latestWake: latestWake),
);

class _WakeSheet extends StatefulWidget {
  const _WakeSheet({
    required this.wake,
    required this.rings,
    required this.latestWake,
  });

  final int wake;
  final bool Function(int wake) rings;
  final int Function(int step) latestWake;

  @override
  State<_WakeSheet> createState() => _WakeSheetState();
}

class _WakeSheetState extends State<_WakeSheet> {
  late var _picked = widget.wake;
  late Timer _minute;

  @override
  void initState() {
    super.initState();
    _tickEachMinute();
  }

  /// What rings tonight moves with the clock, on the minute.
  void _tickEachMinute() {
    _minute = Timer(Duration(seconds: 60 - DateTime.now().second), () {
      setState(() {});
      _tickEachMinute();
    });
  }

  @override
  void dispose() {
    _minute.cancel();
    super.dispose();
  }

  /// Judged again, as the time may have gone out of reach since the last
  /// build.
  void _save() {
    if (widget.rings(_picked)) {
      Navigator.pop(context, _picked);
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rings = widget.rings(_picked);
    final latest = widget.latestWake(GnTimeWheel.minuteStep);
    return GnBottomSheet(
      title: l10n.trackedNightWakeUpBy,
      message: l10n.trackedNightWakeSheetMessage,
      onClose: () => Navigator.pop(context),
      actionLabel: l10n.trackedNightSave,
      onAction: rings ? _save : null,
      child: Column(
        spacing: 14,
        children: [
          GnTimeWheel(
            value: TimeOfDay(hour: _picked ~/ 60, minute: _picked % 60),
            onChanged: (time) =>
                setState(() => _picked = time.hour * 60 + time.minute),
          ),
          GnLimitLine(
            l10n.trackedNightWakeTooLate(
              longestNight.inHours,
              gnFormatTime(
                TimeOfDay(hour: latest ~/ 60, minute: latest % 60),
                use24h: gnUse24h(context),
              ),
            ),
            shown: !rings,
          ),
        ],
      ),
    );
  }
}
