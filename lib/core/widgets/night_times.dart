import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import '../l10n/l10n.dart';
import 'gn_time_format.dart';

/// Bed and wake times split by a hairline, with an optional line under
/// Wake (the smart window, or the time in bed). A time with a tap callback
/// is tappable (the caller opens its wheel).
class GnNightTimes extends StatelessWidget {
  const GnNightTimes({
    super.key,
    required this.bed,
    required this.wake,
    this.onBedTap,
    this.onWakeTap,
    this.wakeNote,
    this.wakeName,
  });

  final TimeOfDay bed;
  final TimeOfDay wake;
  final VoidCallback? onBedTap;
  final VoidCallback? onWakeTap;

  /// Under Wake, such as "Smart, from 06:30".
  final String? wakeNote;

  /// Over the wake time: "Wake up by" where the plan is set; Wake by
  /// default.
  final String? wakeName;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final use24h = gnUse24h(context);
    return Row(
      children: [
        Expanded(
          child: _Time(
            icon: GnIcons.bed,
            name: context.l10n.coreBed,
            time: gnFormatTime(bed, use24h: use24h),
            onTap: onBedTap,
          ),
        ),
        Container(
          width: 1,
          height: 48,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          color: gn.line,
        ),
        Expanded(
          child: _Time(
            icon: GnIcons.alarm,
            name: wakeName ?? context.l10n.coreWake,
            time: gnFormatTime(wake, use24h: use24h),
            note: wakeNote,
            onTap: onWakeTap,
          ),
        ),
      ],
    );
  }
}

class _Time extends StatelessWidget {
  const _Time({
    required this.icon,
    required this.name,
    required this.time,
    required this.onTap,
    this.note,
  });

  final GnIconData icon;
  final String name;
  final String time;
  final String? note;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Semantics(
      button: onTap != null,
      label: switch (note) {
        null => context.l10n.coreNightTime(name, time),
        final note => context.l10n.coreNightTimeNote(name, time, note),
      },
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Row(
              spacing: 6,
              children: [
                GnIcon(icon, size: 18, color: gn.inkMuted),
                Text(name, style: GnType.bodySm.copyWith(color: gn.inkMuted)),
              ],
            ),
            Text(time, style: GnType.time.copyWith(color: gn.ink)),
            if (note != null)
              Text(
                note!,
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w400,
                  color: gn.inkMuted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
