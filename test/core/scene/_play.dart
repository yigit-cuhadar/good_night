import 'package:flutter_test/flutter_test.dart';

/// Pumps [length] in frames of 16 ms, as a film plays on a phone.
Future<void> play(WidgetTester tester, Duration length) async {
  const frame = Duration(milliseconds: 16);
  var left = length;
  while (left > Duration.zero) {
    final step = left < frame ? left : frame;
    await tester.pump(step);
    left -= step;
  }
}
