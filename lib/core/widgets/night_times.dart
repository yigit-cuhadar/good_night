import 'package:material_ui/material_ui.dart';

import '../design/design.dart';
import 'gn_time_format.dart';

/// Bed and wake times split by a hairline; under Wake the smart window when
/// it is on. Each time is tappable (the caller opens its wheel).
class GnNightTimes extends StatelessWidget {
  const GnNightTimes({
    super.key,
    required this.bed,
    required this.wake,
    required this.onBedTap,
    required this.onWakeTap,
    this.smartWakeFrom,
  });

  final TimeOfDay bed;
  final TimeOfDay wake;
  final VoidCallback onBedTap;
  final VoidCallback onWakeTap;

  /// The start of the smart wake window; null when it is off.
  final TimeOfDay? smartWakeFrom;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final use24h = gnUse24h(context);
    final smart = smartWakeFrom;
    return Row(
      children: [
        Expanded(
          child: _Time(
            icon: GnIcons.bed,
            name: 'Bed',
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
            name: 'Wake',
            time: gnFormatTime(wake, use24h: use24h),
            note: smart == null
                ? null
                : 'Smart, from ${gnFormatTime(smart, use24h: use24h)}',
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
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return Semantics(
      button: true,
      label: '$name $time${note == null ? '' : ', $note'}',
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
