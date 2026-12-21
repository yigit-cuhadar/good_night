import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/core/l10n/l10n.dart';
import 'package:good_night/core/widgets/chart_paint.dart';
import 'package:good_night/core/widgets/gn_time_format.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('gnFormatTime', () {
    test('the 24-hour clock pads the hour', () {
      expect(
        gnFormatTime(const TimeOfDay(hour: 23, minute: 5), use24h: true),
        '23:05',
      );
      expect(
        gnFormatTime(const TimeOfDay(hour: 7, minute: 0), use24h: true),
        '07:00',
      );
    });

    test('the 12-hour clock writes AM and PM after a plain space', () {
      expect(
        gnFormatTime(const TimeOfDay(hour: 23, minute: 5), use24h: false),
        '11:05 PM',
      );
      expect(
        gnFormatTime(const TimeOfDay(hour: 0, minute: 30), use24h: false),
        '12:30 AM',
      );
      expect(
        gnFormatTime(const TimeOfDay(hour: 12, minute: 0), use24h: false),
        '12:00 PM',
      );
    });
  });

  test('Arabic times and dates keep Latin digits', () {
    pickedLanguage.value = 'ar';
    addTearDown(() => pickedLanguage.value = null);
    final time = gnFormatTime(
      const TimeOfDay(hour: 7, minute: 30),
      use24h: false,
    );
    expect(time, contains('7:30'));
    expect(gnFormatDay(DateTime(2026, 12, 9)), contains('9'));
  });

  test('a month heading is capitalized where months are lowercase', () {
    pickedLanguage.value = 'pl';
    addTearDown(() => pickedLanguage.value = null);
    expect(gnFormatMonth(2026, 12), 'Grudzień 2026');
  });

  test('gnFormatDuration writes minutes, hours, or both, each number held '
      'to its unit by a no-break space', () {
    expect(gnFormatDuration(const Duration(minutes: 49)), '49\u00A0min');
    expect(gnFormatDuration(Duration.zero), '0\u00A0min');
    expect(gnFormatDuration(const Duration(hours: 7)), '7\u00A0h');
    expect(
      gnFormatDuration(const Duration(hours: 5, minutes: 5)),
      '5\u00A0h 5\u00A0min',
    );
    expect(
      gnFormatDuration(const Duration(minutes: 305, seconds: 59)),
      '5\u00A0h 5\u00A0min',
    );
  });

  test('gnFormatMinutes keeps minutes past an hour, held to their unit', () {
    expect(gnFormatMinutes(7), '7\u00A0min');
    expect(gnFormatMinutes(90), '90\u00A0min');
  });

  test('a duration in a sentence never ends a line between a number and '
      'its unit', () {
    final sentence =
        '${gnFormatDuration(const Duration(minutes: 11))} sous ton objectif '
        'de ${gnFormatDuration(const Duration(hours: 7))}';
    // From the width of the test font's widest unbroken run.
    for (var width = 80.0; width < 500; width += 7) {
      final painter = TextPainter(
        text: TextSpan(text: sentence, style: const TextStyle(fontSize: 13)),
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: width);
      var start = 0;
      while (start < sentence.length) {
        final line = painter.getLineBoundary(TextPosition(offset: start));
        expect(
          sentence.substring(line.start, line.end).trim(),
          isNot(anyOf('h', 'min', startsWith('h '), startsWith('min '))),
          reason: 'at $width',
        );
        if (line.end <= start) break;
        start = line.end;
      }
      painter.dispose();
    }
  });

  group('dates, in English the British way', () {
    test('a day, a month, a date and a short date', () {
      expect(gnFormatDay(DateTime(2026, 12, 12)), 'Sat 12 Dec');
      expect(gnFormatMonth(2026, 12), 'December 2026');
      expect(gnFormatShortMonth(2026, 12), 'Dec');
      expect(gnFormatDate(DateTime(2026, 11, 6)), '6 November');
      expect(gnFormatShortDate(DateTime(2026, 11, 8)), '8 Nov');
      expect(gnFormatShortDateWithYear(DateTime(2027, 11, 8)), '8 Nov 2027');
    });

    test('a UTC day is read by its own fields', () {
      expect(gnFormatDay(DateTime.utc(2026, 12, 12)), 'Sat 12 Dec');
      expect(gnFormatShortDate(DateTime.utc(2027, 1, 1)), '1 Jan');
    });
  });

  test("a week's labels are its days' letters from Monday", () {
    final week = [for (var i = 0; i < 7; i++) DateTime.utc(2026, 12, 7 + i)];
    expect(GnChartPaint.dayLabels(week), ['M', 'T', 'W', 'T', 'F', 'S', 'S']);
    expect(gnWeekdayLetter(DateTime.utc(2026, 12, 13)), 'S');
    expect(gnFormatWeekday(DateTime.utc(2026, 12, 13)), 'Sunday');
  });

  test("a short date's order and its day alone come from the language's "
      'own pattern', () {
    addTearDown(() => pickedLanguage.value = null);
    final day = DateTime.utc(2026, 12, 20);
    const days = {
      'en': (false, '20'),
      'de': (false, '20.'),
      'fi': (false, '20.'),
      'cs': (false, '20.'),
      'he': (false, '20'),
      'pt': (false, '20'),
      'hu': (true, '20.'),
      'ja': (true, '20日'),
      'ko': (true, '20일'),
      'zh-Hans': (true, '20日'),
      'zh-Hant': (true, '20日'),
    };
    for (final MapEntry(key: code, value: (monthFirst, alone))
        in days.entries) {
      pickedLanguage.value = code;
      expect(
        (gnMonthFirst(), gnFormatDayOfMonth(day)),
        (monthFirst, alone),
        reason: code,
      );
    }
  });
}
