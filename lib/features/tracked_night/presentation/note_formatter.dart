import 'package:flutter/services.dart';

import '../../night/domain/night.dart';

/// Stops a check-in note at [Night.maxNote] and cuts a longer paste there,
/// once the keyboard has composed it. A note already longer can only get
/// shorter.
class NoteFormatter extends TextInputFormatter {
  const NoteFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final length = newValue.text.length;
    if (length <= Night.maxNote ||
        length < oldValue.text.length ||
        newValue.composing.isValid && !newValue.composing.isCollapsed) {
      return newValue;
    }
    if (oldValue.text.length >= Night.maxNote && !oldValue.composing.isValid) {
      return oldValue;
    }
    final text = Night.cutNote(newValue.text);
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
