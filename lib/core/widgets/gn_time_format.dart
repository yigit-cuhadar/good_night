import 'package:material_ui/material_ui.dart';

/// Whether the phone is set to the 24-hour clock.
bool gnUse24h(BuildContext context) =>
    MediaQuery.alwaysUse24HourFormatOf(context);

/// "23:05" on the 24-hour clock, "11:05 PM" on the 12-hour one.
String gnFormatTime(TimeOfDay time, {required bool use24h}) {
  final minute = time.minute.toString().padLeft(2, '0');
  if (use24h) return '${time.hour.toString().padLeft(2, '0')}:$minute';
  final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  return '$hour:$minute ${time.period == DayPeriod.am ? 'AM' : 'PM'}';
}

/// "49 min", "5 h 5 min", "7 h".
String gnFormatDuration(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;
  if (hours == 0) return '$minutes min';
  if (minutes == 0) return '$hours h';
  return '$hours h $minutes min';
}
