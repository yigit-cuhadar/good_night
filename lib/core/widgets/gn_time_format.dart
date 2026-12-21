import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';

// Every formatter here writes in the app's language now
// (`currentLocalizations`), widgets and text made outside them alike.

/// Whether the phone is set to the 24-hour clock. It also makes the caller
/// rebuild when the app's language changes, as its times are written in it.
bool gnUse24h(BuildContext context) {
  Localizations.localeOf(context);
  return MediaQuery.alwaysUse24HourFormatOf(context);
}

/// The app's language now, as intl names it, with every language's date
/// names loaded.
String _locale() {
  _dateNames.ignore();
  return currentLocalizations().localeName;
}

/// Loaded on first use. The names are in the app, so loading only indexes
/// them and is done once the call returns. Digits are Latin in every
/// language, as the app's other numbers are: Arabic's dates would
/// otherwise take Arabic-Indic ones.
final _dateNames = () {
  DateFormat.useNativeDigitsByDefaultFor('ar', false);
  return initializeDateFormatting();
}();

/// Dates in English are written the British way, as the studio draws them
/// ("Sat 12 Dec"); every other language its own way.
String _dateLocale() => switch (_locale()) {
  'en' => 'en_GB',
  final locale => locale,
};

/// "23:05" on the 24-hour clock, "11:05 PM" on the 12-hour one, each in the
/// language's own form.
String gnFormatTime(TimeOfDay time, {required bool use24h}) {
  final locale = _locale();
  final at = DateTime(2000, 1, 1, time.hour, time.minute);
  if (use24h) return DateFormat.Hm(locale).format(at);
  // A language whose own times are 24-hour gets h:mm and its AM and PM.
  final own = DateFormat.jm(locale);
  final twelve = own.pattern!.contains(RegExp('[hK]'))
      ? own
      : DateFormat('h:mm a', locale);
  // intl's English puts a narrow no-break space before AM and PM.
  return twelve.format(at).replaceAll('\u202f', ' ');
}

/// "AM" or, when [pm], "PM", as [gnFormatTime] writes them.
String gnDayPeriod({required bool pm}) =>
    DateFormat('a', _locale()).format(DateTime(2000, 1, 1, pm ? 12 : 0));

/// The time [elapsed] after [start].
TimeOfDay gnTimeAfter(TimeOfDay start, Duration elapsed) {
  final minutes = (start.hour * 60 + start.minute + elapsed.inMinutes) % 1440;
  return TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60);
}

/// A night's time axis from [start] lasting [length]: each label's place
/// along the axis (0 to 1) and its time. The start and the end, and between
/// them the middle to the nearest 10 minutes when that falls strictly inside
/// the night; a night too short for it has no middle label.
List<(double, TimeOfDay)> gnNightAxis(TimeOfDay start, Duration length) {
  final startMinutes = start.hour * 60 + start.minute;
  final middle = gnTimeAfter(start, length ~/ 2);
  final rounded = ((middle.hour * 60 + middle.minute) / 10).round() * 10;
  final offset = (rounded - startMinutes) % Duration.minutesPerDay;
  return [
    (0, start),
    if (offset > 0 && offset < length.inMinutes)
      (.5, TimeOfDay(hour: rounded ~/ 60 % 24, minute: rounded % 60)),
    (1, gnTimeAfter(start, length)),
  ];
}

/// "49 min", "5 h 5 min", "7 h". The space between a number and its unit
/// is a no-break one, so no line ends between them; a line may still
/// break between the hours and the minutes.
String gnFormatDuration(Duration duration) {
  final l10n = currentLocalizations();
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;
  final text = hours == 0
      ? l10n.formatMinutes(minutes)
      : minutes == 0
      ? l10n.formatHours(hours)
      : l10n.formatHoursMinutes(hours, minutes);
  return text.replaceAll(_beforeUnit, '\u00A0');
}

/// "49 min", "75 min": whole minutes that never turn into hours, joined
/// to their unit as [gnFormatDuration] joins them.
String gnFormatMinutes(int minutes) => currentLocalizations()
    .formatMinutes(minutes)
    .replaceAll(_beforeUnit, '\u00A0');

/// The space between a number and the unit after it.
final _beforeUnit = RegExp(r'(?<=\d) (?=\D)');

/// "Sat 12 Dec", from [day]'s own year, month and day fields.
String gnFormatDay(DateTime day) =>
    DateFormat.MMMEd(_dateLocale()).format(_fields(day));

/// "December 2026", capitalized as a heading where the language writes
/// months lowercase ("Grudzień 2026").
String gnFormatMonth(int year, int month) => toBeginningOfSentenceCase(
  DateFormat.yMMMM(_dateLocale()).format(DateTime(year, month)),
  _dateLocale(),
);

/// "Dec": [month]'s short name, standing alone.
String gnFormatShortMonth(int year, int month) =>
    DateFormat.LLL(_dateLocale()).format(DateTime(year, month));

/// "6 November", from [day]'s own month and day fields.
String gnFormatDate(DateTime day) =>
    DateFormat.MMMMd(_dateLocale()).format(_fields(day));

/// "8 Nov", from [day]'s own month and day fields.
String gnFormatShortDate(DateTime day) =>
    DateFormat.MMMd(_dateLocale()).format(_fields(day));

/// Whether the language's short date writes the month before the day
/// ("dec. 8.", "12月8日"), from its own pattern.
bool gnMonthFirst() {
  final pattern = _shortDatePattern().replaceAll(RegExp("'[^']*'"), '');
  return pattern.indexOf(RegExp('[ML]')) < pattern.indexOf('d');
}

/// "8", "8.", "8日": [day]'s day of the month alone, as the language's
/// short date writes it, with the mark joined to the number.
String gnFormatDayOfMonth(DateTime day) => DateFormat(
  RegExp(r"d+[^\sA-Za-z']*").firstMatch(_shortDatePattern())![0],
  _dateLocale(),
).format(_fields(day));

String _shortDatePattern() => DateFormat.MMMd(_dateLocale()).pattern!;

/// "8 Nov 2027", from [day]'s own year, month and day fields.
String gnFormatShortDateWithYear(DateTime day) =>
    DateFormat.yMMMd(_dateLocale()).format(_fields(day));

/// "M" … "S": [day]'s weekday in one letter or sign.
String gnWeekdayLetter(DateTime day) =>
    DateFormat('EEEEE', _dateLocale()).format(_fields(day));

/// "Friday": [day]'s weekday in full.
String gnFormatWeekday(DateTime day) =>
    DateFormat.EEEE(_dateLocale()).format(_fields(day));

/// [day]'s year, month and day as a local date, whether [day] is UTC or not.
DateTime _fields(DateTime day) => DateTime(day.year, day.month, day.day);
