import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:good_night/features/night/domain/night.dart';
import 'package:good_night/features/tracked_night/presentation/note_formatter.dart';

void main() {
  const formatter = NoteFormatter();
  final longest = 'x' * Night.maxNote;
  final longer = 'y' * (Night.maxNote + 500);

  TextEditingValue value(String text, {TextRange? composing}) =>
      TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
        composing: composing ?? TextRange.empty,
      );
  String typed(String before, String now) =>
      formatter.formatEditUpdate(value(before), value(now)).text;

  test('a note up to the limit is as typed', () {
    expect(typed('', 'Late tea'), 'Late tea');
    expect(typed(longest.substring(1), longest), longest);
  });

  test('typing stops at the limit, counted in UTF-16 units', () {
    expect(typed(longest, '${longest}x'), longest);
    final emoji = '\u{1F634}' * (Night.maxNote ~/ 2);
    expect(typed(emoji, '$emoji\u{1F634}'), emoji);
  });

  test('a longer paste is cut, the caret at its end', () {
    final cut = formatter.formatEditUpdate(value('x'), value('x$longer'));
    expect(cut.text, 'x$longer'.substring(0, Night.maxNote));
    expect(cut.selection.baseOffset, Night.maxNote);
    final split = 'x${'\u{1F634}' * Night.maxNote}';
    expect(typed('', split).length, Night.maxNote - 1);
  });

  test('a note already longer can get shorter', () {
    final shorter = longer.substring(1);
    expect(typed(longer, shorter), shorter);
    expect(typed(longer, '${longer}x'), longer);
  });

  test('a word being composed is not cut', () {
    final composing = value(
      '${longest}xy',
      composing: TextRange(start: longest.length, end: longest.length + 2),
    );
    expect(formatter.formatEditUpdate(value(longest), composing), composing);

    // Once it is, the note is cut and nothing stays half composed.
    for (final after in ['', ' ']) {
      final done = formatter.formatEditUpdate(
        composing,
        value('${composing.text}$after'),
      );
      expect(done.text, longest);
      expect(done.composing.isValid, isFalse);
    }
  });
}
